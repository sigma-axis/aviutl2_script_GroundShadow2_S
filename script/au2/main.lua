--information:GroundShadow2_S ${PACKAGE_VERSION} by ${AUTHOR}
---$nolang: script_name
---$script_tips:影を立体的に地面や壁へ落とします．
--label:装飾
--filter
--require:${LEAST_AVIUTL_VERSION}
---$tips:影の射影先の平面の角度，正で上り坂，0 で水平，負で下り坂．
---$track:地面角度, min = -1800, max = 1800, step = 0.01, zero_label = 水平, scale = 0.1
local ground_angle = 0

---$tips:光源の上下方向の角度，正で下手前から上奥，0 で水平，負で上手前から下奥．
---$track:光源角度, min = -1800, max = 1800, step = 0.01, zero_label = 水平, scale = 0.1
local light_angle = -45

---$tips:光源の左右方向の角度，正で左手前から右奥，0 で水平，負で右手前から左奥．
---$track:光源傾斜, min = -1600, max = 1600, step = 0.01, scale = 0.125
local light_slope = 0

---$track:回転, min = -3600, max = 3600, step = 0.01, zero_label = 水平, scale = 0.05
local rotation = 0

--group:配置,true
---$tips:緑のアンカー線
---$track:地面位置X, min = -4000, max = 4000, step = 0.01, scale = 0.25
local ground_pos_x = 0

---$tips:緑のアンカー線
---$track:地面位置Y, min = -4000, max = 4000, step = 0.01, scale = 0.25
local ground_pos_y = 200

---$tips:緑のアンカー線
---$track:地面位置Z, min = -4000, max = 4000, step = 0.01, scale = 0.25
local ground_pos_z = 0

--trackgroup@ground_pos_x,ground_pos_y,ground_pos_z:ground_pos_xyz
---$checksection:地面位置を画面基準
local ground_screen = false

---$tips:青のアンカー線
---$track:カメラ位置X, min = -4000, max = 4000, step = 0.01, scale = 0.25
local camera_pos_x = 0

---$tips:青のアンカー線
---$track:カメラ位置Y, min = -4000, max = 4000, step = 0.01, scale = 0.25
local camera_pos_y = -200

--trackgroup@camera_pos_x,camera_pos_y:camera_pos_xy
---$checksection:カメラ位置を画面基準
local camera_screen = false

---$track:視野幅, min = 0, max = 10000, step = 0.01, zero_label = 直投影, scale = 0.02
local camera_fov = 100

---$track:影位置移動X, min = -4000, max = 4000, step = 0.01, scale = 0.25
local pos_x = 0

---$track:影位置移動Y, min = -4000, max = 4000, step = 0.01, scale = 0.25
local pos_y = 0

--trackgroup@pos_x,pos_y:shadow_pos_xy
--group:色/透明度,false
---$color:影色
local col = 0x000000

---$track:影色強さ, min = 0, max = 100, step = 0.01
local col_alpha = 100

---$track:影の濃さ, min = 0, max = 100, step = 0.01
local alpha = 50

---$track:前景透明度, min = 0, max = 100, step = 0.01
local front_alpha = 0

--group:ぼかし設定,false
---$tips:地面との距離に応じたぼかし，拡散角度の tan 値を % 単位で指定．
---$track:光分散, min = 0, max = 70, step = 0.001
local conic_blur = 5

---$tips:地面との距離に依存しないぼかし，ピクセル数で指定．
---$track:境界ぼかし, min = 0, max = 500, step = 0.01
local edge_blur = 4

---$tips:足元付近の影のみを描画，範囲をピクセル数で指定．
---$track:影の範囲, min = 0, max = 4000, step = 0.1, zero_label = 全体, scale = 0.25
local len = 0

---$tips:「影の範囲」の境界部分のぼかし幅
---$track:先端ぼかし, min = 0, max = 2000, step = 1, scale = 0.25
local tip_blur = 0

--group:描画設定,false
---$checksection:影を別オブジェクトで描画
local draw = false

---$tips:「影を別オブジェクトで描画」時のみ有効．
---$select:合成モード
---元の合成モード = -1
---通常 = 0
---加算 = 1
---減算 = 2
---乗算 = 3
---スクリーン = 4
---オーバーレイ = 5
---比較(明) = 6
---比較(暗) = 7
---輝度 = 8
---色差 = 9
---陰影 = 10
---明暗 = 11
---差分 = 12
local blend = -1

--hide@blend:draw==0
--group:その他,false
---$tips:「光分散」の計算のサンプル数．指定値を超えない最大の奇数の平方が実効値．
---$track:精度, min = 1, max = 9801, step = 1
local quality = 529

---$track:画像最大幅, min = 1024, max = 16384, step = 1, scale = 0.125
local max_w = 2000

---$track:画像最大高さ, min = 1024, max = 16384, step = 1, scale = 0.125
local max_h = 2000

---$nolang: name
---$tips:PI = {
---     :  ground_pos: table? { x, y, z },
---     :  ground_screen: boolean|number|nil,
---     :  ground_angle: number?,
---     :  light_angle: number?,
---     :  light_slope: number?,
---     :  rotation: number?,
---     :  camera_pos: table? { x, y },
---     :  camera_screen: boolean|number|nil,
---     :  camera_fov: number?,
---     :  col: number?,
---     :  col_alpha: number?,
---     :  alpha: number?,
---     :  front_alpha: number?,
---     :  conic_blur: number?,
---     :  edge_blur: number?,
---     :  len: number?,
---     :  tip_blur: number?,
---     :  pos: table? { x, y },
---     :  draw: boolean|number|nil,
---     :  blend: string?,
---     :  quality: number?,
---     :  max_w: number?,
---     :  max_h: number?,
---     :}
---$value:PI
local PI = {}

--group:互換対応(将来削除予定),false
---$value:地面位置
local ground_pos = {}

---$value:カメラ位置
local camera_pos = {}

---$value:影位置移動
local pos = {}

--[[pixelshader@proj_blur:
---$include "proj_blur.hlsl"
]]
const obj, tonumber, type, math, assert = obj, tonumber, type, math, assert;

-- set anchors.
if obj.getoption("gui") then
	obj.setanchor("ground_pos_x,ground_pos_y,ground_pos_z", 0, "arm", "color", 0x40ff00, "xyz",
		unpack(ground_screen ? { "screen" } : {}));
	obj.setanchor("camera_pos_x,camera_pos_y", 0, "arm", "color", 0x4040ff,
		unpack(camera_screen ? { "screen" } : {}));
	obj.setanchor("pos_x,pos_y", 0, "line", "color", 0xff4040);
end

--#region PI / normalize parameters.

-- take parameters.
const function as_bool(t, v)
	return type(t) == "boolean" ? t :
		type(t) == "number" ? t ~= 0 : v;
end
ground_pos_x = ground_pos[1] ?? ground_pos_x;
ground_pos_y = ground_pos[2] ?? ground_pos_y;
ground_pos_z = ground_pos[3] ?? ground_pos_z;
if type(PI.ground_pos) == "table" then
	ground_pos_x = tonumber(PI.ground_pos[1]) ?? ground_pos_x;
	ground_pos_y = tonumber(PI.ground_pos[2]) ?? ground_pos_y;
	ground_pos_z = tonumber(PI.ground_pos[3]) ?? ground_pos_z;
end
ground_screen = as_bool(PI.ground_screen, ground_screen);
ground_angle = tonumber(PI.ground_angle) ?? ground_angle;
light_angle = tonumber(PI.light_angle) ?? light_angle;
light_slope = tonumber(PI.light_slope) ?? light_slope;
rotation = tonumber(PI.rotation) ?? rotation;
camera_pos_x = camera_pos[1] ?? camera_pos_x;
camera_pos_y = camera_pos[2] ?? camera_pos_y;
if type(PI.camera_pos) == "table" then
	camera_pos_x = tonumber(PI.camera_pos[1]) ?? camera_pos_x;
	camera_pos_y = tonumber(PI.camera_pos[2]) ?? camera_pos_y;
end
camera_screen = as_bool(PI.camera_screen, camera_screen);
camera_fov = tonumber(PI.camera_fov) ?? camera_fov;
col = tonumber(PI.col) ?? col;
col_alpha = tonumber(PI.col_alpha) ?? col_alpha;
alpha = tonumber(PI.alpha) ?? alpha;
front_alpha = tonumber(PI.front_alpha) ?? front_alpha;
conic_blur = tonumber(PI.conic_blur) ?? conic_blur;
edge_blur = tonumber(PI.edge_blur) ?? edge_blur;
len = tonumber(PI.len) ?? len;
tip_blur = tonumber(PI.tip_blur) ?? tip_blur;
pos_x = pos[1] ?? pos_x;
pos_y = pos[2] ?? pos_y;
if type(PI.pos) == "table" then
	pos_x = tonumber(PI.pos[1]) ?? pos_x;
	pos_y = tonumber(PI.pos[2]) ?? pos_y;
end
draw = as_bool(PI.draw, draw);
if type(PI.blend) == "string" then
	const name2num = {
		["元の合成モード"] = -1,
		["通常"] = 0, ["加算"] = 1, ["減算"] = 2, ["乗算"] = 3, ["スクリーン"] = 4, ["オーバーレイ"] = 5,
		["比較(明)"] = 6, ["比較(暗)"] = 7, ["輝度"] = 8, ["色差"] = 9,
		["陰影"] = 10, ["明暗"] = 11, ["差分"] = 12,
		["alpha_add"] = 100, ["alpha_max"] = 101, ["alpha_sub"] = 102, ["alpha_add2"] = 103, ["rgba_add"] = 104,
	};
	blend = name2num[PI.blend] ?? blend;
end
quality = tonumber(PI.quality) ?? quality;
max_w = tonumber(PI.max_w) ?? max_w;
max_h = tonumber(PI.max_h) ?? max_h;

-- normalize paramters.
ground_angle = math.pi / 180 * (ground_angle % 360);
light_angle = math.pi / 180 * (light_angle % 360);
light_slope = light_slope / 100;
rotation = math.pi / 180 * (rotation % 360);
camera_fov = math.max(camera_fov / 100, 0);
col = math.floor(0.5 + col) & 0xffffff;
col_alpha = math.min(math.max(col_alpha / 100, 0), 1);
alpha = math.min(math.max(alpha / 100, 0), 1);
front_alpha = math.min(math.max(1 - front_alpha / 100, 0), 1);
conic_blur = math.max(conic_blur / 100, 0);
len = math.max(len, 0);
tip_blur = math.min(math.max(math.floor(0.5 + tip_blur), 0), 2000);
const blend_mode = ({
	[0] = "none", "add", "sub", "mul", "screen", "overlay",
	"light", "dark", "brightness", "chroma", "shadow", "light_dark", "diff",
	[100] = "alpha_add", [101] = "alpha_max", [102] = "alpha_sub", [103] = "alpha_add2", [104] = "rgba_add",
})[blend];
quality = math.floor((math.max(quality, 1) ^ 0.5 - 1) / 2);
if obj.getinfo("filter") then
	max_w = obj.w;
	max_h = obj.h;
else
	const W, H = obj.getinfo("image_max");
	max_w = math.max(math.min(math.floor(max_w), W), obj.w);
	max_h = math.max(math.min(math.floor(max_h), H), obj.h);
end

--#endregion PI / normalize parameters.

-- further calculation of parameters.
if ground_screen or camera_screen then
	-- take group control into account.
	const group_layer = obj.getoption("group_info", 0);
	if group_layer >= obj.effect_layer then
		const groups = {};
		local depth, layer = 1, group_layer;
		repeat
			groups[depth] = layer;
			layer = obj.getoption("group_info", depth);
			depth += 1;
		until layer < obj.effect_layer;

		local camera_pos_z = 0;
		for i = depth - 1, 1, -1 do
			const l = groups[i];
			const X, Y, Z, S =
				tonumber(obj.getvalue(l, "グループ制御", "X")) ?? 0,
				tonumber(obj.getvalue(l, "グループ制御", "Y")) ?? 0,
				tonumber(obj.getvalue(l, "グループ制御", "Z")) ?? 0,
				(tonumber(obj.getvalue(l, "グループ制御", "拡大率")) ?? 100) / 100;
			const rx, ry, rz =
				2 * math.pi * (((tonumber(obj.getvalue(l, "グループ制御", "X軸回転")) ?? 0) / 360) % 1),
				2 * math.pi * (((tonumber(obj.getvalue(l, "グループ制御", "Y軸回転")) ?? 0) / 360) % 1),
				2 * math.pi * (((tonumber(obj.getvalue(l, "グループ制御", "Z軸回転")) ?? 0) / 360) % 1);
			const c_x, s_x, c_y, s_y, c_z, s_z =
				math.cos(rx) / S, math.sin(rx) / S,
				math.cos(ry) / S, math.sin(ry) / S,
				math.cos(rz) / S, math.sin(rz) / S;

			if ground_screen then
				rotation -= rz;
				local x, y, z = ground_pos_x, ground_pos_y, ground_pos_z;
				if S == 0 then x, y, z = 0, 0, 0;
				else
					x -= X; y -= Y; z -= Z;
					y, z = c_x * y + s_x * z, -s_x * y + c_x * z;
					z, x = c_y * z + s_y * x, -s_y * z + c_y * x;
					x, y = c_z * x + s_z * y, -s_z * x + c_z * y;
				end
				ground_pos_x, ground_pos_y, ground_pos_z = x, y, z;
			end
			if camera_screen then
				local x, y, z = camera_pos_x, camera_pos_y, camera_pos_z;
				if S == 0 then x, y, z = 0, 0, 0;
				else
					x -= X; y -= Y; z -= Z;
					y, z = c_x * y + s_x * z, -s_x * y + c_x * z;
					z, x = c_y * z + s_y * x, -s_y * z + c_y * x;
					x, y = c_z * x + s_z * y, -s_z * x + c_z * y;
				end
				camera_pos_x, camera_pos_y, camera_pos_z = x, y, z;
			end
		end
		if camera_screen then
			const r = 1 + camera_pos_z / 1024;
			camera_pos_x /= r; camera_pos_y /= r;
		end
	end

	-- adjust by local coordinate.
	local ox, oy, oz = obj.getvalue("pos");
	ox += obj.ox; oy += obj.oy; oz += obj.oz;
	local cx, cy, cz = obj.getvalue("center");
	cx += obj.cx; cy += obj.cy; cz += obj.cz;
	local sx, sy, sz = obj.getvalue("scale");
	sx *= obj.sx; sy *= obj.sy; sz *= obj.sz;
	local rx, ry, rz = obj.getvalue("angle");
	rx += obj.rx; ry += obj.ry; rz += obj.rz;
	rx, ry, rz = 2 * math.pi * ((rx / 360) % 1), 2 * math.pi * ((ry / 360) % 1), 2 * math.pi * ((rz / 360) % 1);
	const cos_x, sin_x, cos_y, sin_y, cos_z, sin_z =
		math.cos(rx), math.sin(rx), math.cos(ry), math.sin(ry), math.cos(rz), math.sin(rz);

	if ground_screen then
		rotation -= rz;
		local x, y, z = ground_pos_x, ground_pos_y, ground_pos_z;
		if sx == 0 or sy == 0 or sz == 0 then x, y, z = 0, 0, 0;
		else
			if group_layer == 0 and obj.getoption("camera_mode") == 0 then
				const r = 1 + ground_pos_z / 1024;
				ox *= r; oy *= r;
			end
			x -= ox; y -= oy; z -= oz;
			y, z = cos_x * y + sin_x * z, -sin_x * y + cos_x * z;
			z, x = cos_y * z + sin_y * x, -sin_y * z + cos_y * x;
			x, y = cos_z * x + sin_z * y, -sin_z * x + cos_z * y;
			x, y, z = x / sx, y / sy, z / sz;
			x, y, z = x + cx, y + cy, z + cz;
		end
		ground_pos_x, ground_pos_y, ground_pos_z = x, y, z;
	end
	if camera_screen then
		local nx, ny, nz = sin_y + cos_y, 0, cos_y - sin_y;
		ny, nz = cos_x * ny - sin_x * nz, sin_x * ny + cos_x * nz;

		local x, y = camera_pos_x, camera_pos_y;
		if sx == 0 or sy == 0 or sz == 0 or nz == 0 then
			x, y, camera_fov = 0, 0, 0;
		else
			x -= ox; y -= oy; local z = -(nx * x + ny * y) / nz;
			y, z = cos_x * y + sin_x * z, -sin_x * y + cos_x * z;
			z, x = cos_y * z + sin_y * x, -sin_y * z + cos_y * x;
			x, y = cos_z * x + sin_z * y, -sin_z * x + cos_z * y;
			x, y, z = x / sx, y / sy, z / sz;
			x, y, z = x + cx, y + cy, z + cz;
		end
		camera_pos_x, camera_pos_y = x, y;
	end
end
const function normalize(x, y, z)
	const l = (x ^ 2 + y ^ 2 + z ^ 2) ^ 0.5;
	return x / l, y / l, z / l;
end
const function cross_prod(x, y, z, X, Y, Z)
	return y * Z - z * Y, z *X - x * Z, x * Y - y * X;
end
const w, h = obj.w, obj.h;
const cos_rot, sin_rot = math.cos(rotation), math.sin(rotation);
local g_nx, g_ny, g_nz, g_nw = 0, math.cos(ground_angle), math.sin(ground_angle); -- defines the plane of the ground.
local l_dx, l_dy, l_dz, l_ddx0, l_ddy0, l_ddz0 do -- direction of the light and range of the conic blur.
	const cos_lit, sin_lit = math.cos(light_angle), math.sin(light_angle);
	l_dx, l_dy, l_dz = normalize(light_slope, -sin_lit, cos_lit);
	l_ddy0, l_ddz0 = -- multiply conic_blur / sqrt(2) here.
		2 ^ -0.5 * conic_blur * cos_lit, 2 ^ -0.5 * conic_blur * sin_lit;

	-- apply rotation.
	g_nx, g_ny = -sin_rot * g_ny, cos_rot * g_ny;
	g_nw = -(g_nx * ground_pos_x + g_ny * ground_pos_y + g_nz * ground_pos_z);

	l_dx, l_dy =
		cos_rot * l_dx - sin_rot * l_dy,
		sin_rot * l_dx + cos_rot * l_dy;
	l_ddx0, l_ddy0 = -sin_rot * l_ddy0, cos_rot * l_ddy0;
end
local l_ddx1, l_ddy1, l_ddz1 = cross_prod(l_ddx0, l_ddy0, l_ddz0, l_dx, l_dy, l_dz);
-- rotate by pi / 4. note that 1 / sqrt(2) was multiplied beforehand.
l_ddx0, l_ddy0, l_ddz0, l_ddx1, l_ddy1, l_ddz1 =
	l_ddx0 + l_ddx1, l_ddy0 + l_ddy1, l_ddz0 + l_ddz1,
	l_ddx0 - l_ddx1, l_ddy0 - l_ddy1, l_ddz0 - l_ddz1;

---calculates the crossing point of a plane and a line.
---@param nx number defines the plane.
---@param ny number defines the plane.
---@param nz number defines the plane.
---@param nw number defines the plane.
---@param dx number defines the direction of the line.
---@param dy number defines the direction of the line.
---@param dz number defines the direction of the line.
---@param x0 number defines the starting point of the line.
---@param y0 number defines the starting point of the line.
---@param z0 number defines the starting point of the line.
---@return number? side +1, 0, or -1 representing which side is ray is crossing to the plane, or nil if it is parallel to the plane.
---@return number x, number y, number z the crossing point, or nothing when parallel.
const function plane_line_to_pt(nx, ny, nz, nw, dx, dy, dz, x0, y0, z0)
	const v0 = nx * x0 + ny * y0 + nz * z0 + nw;
	const dv = nx * dx + ny * dy + nz * dz;
---@diagnostic disable-next-line: missing-return-value
	if dv == 0 then return nil end
	const t = -v0 / dv;
	return t == 0 ? 0 : t > 0 ? 1 : -1,
		x0 + t * dx, y0 + t * dy, z0 + t * dz;
end
---orthogonally projects a line onto a plane.
---@param nx number defines the plane.
---@param ny number defines the plane.
---@param nz number defines the plane.
---@param nw number defines the plane.
---@param dx number defines the direction of the line.
---@param dy number defines the direction of the line.
---@param dz number defines the direction of the line.
---@param x0 number defines the origin of the line.
---@param y0 number defines the origin of the line.
---@param z0 number defines the origin of the line.
---@return number p_dx, number p_dy, number p_dz the direction of the projected line.
---@return number p_x0, number p_y0, number p_z0 the projected origin.
const function ortho_proj_line(nx, ny, nz, nw, dx, dy, dz, x0, y0, z0)
	const _, x1, y1, z1 = plane_line_to_pt(nx, ny, nz, nw,
		nx, ny, nz, x0, y0, z0);
	const __, x2, y2, z2 = plane_line_to_pt(nx, ny, nz, nw,
		nx, ny, nz, x0 + dx, y0 + dy, z0 + dz);
	return x2 - x1, y2 - y1, z2 - z1, x1, y1, z1;
end
---converts from object-coordinate to camera-coordinate.
---@param x number defines a point in object-coordinate.
---@param y number defines a point in object-coordinate.
---@param z number defines a point in object-coordinate.
---@return number? x, number y the point in camera coordinate. nil if the point is beyond the back side of the camera.
const function to_camera(x, y, z)
	const Z = 1 + camera_fov * z / 1024;
---@diagnostic disable-next-line: missing-return-value
	if Z <= 0 then return nil end
	const p = 1 / Z;
	return p * x + (1 - p) * camera_pos_x, p * y + (1 - p) * camera_pos_y;
end
---determines the direction to extend to contain backward ray.
---@param dx number defines the direction of the line.
---@param dy number defines the direction of the line.
---@param dz number defines the direction of the line.
---@param x number defines the origin of the line.
---@param y number defines the origin of the line.
---@param z number defines the origin of the line.
---@return number x, number y the extension bound.
const function to_back_camera(dx, dy, dz, x, y, z)
	if dz == 0 then return 0, 0 end
	if dz < 0 then dx, dy, dz = -dx, -dy, -dz end

	x, y = x - camera_pos_x, y - camera_pos_y;
	if camera_fov > 0 then
		local t = (z + 1024 / camera_fov) / dz;
		dx *= t; dy *= t;
	else
		if dx ~= 0 then x = 0 end
		if dy ~= 0 then y = 0 end
	end
	x -= dx; y -= dy;
	return
		x == 0 ? 0 : x < 0 ? -max_w : max_w,
		y == 0 ? 0 : y < 0 ? -max_h : max_h;
end
---calculates the vanishing point of a line.
---@param dx number defines the direction of the line.
---@param dy number defines the direction of the line.
---@param dz number defines the direction of the line.
---@return number x, number y one vanishing point, whicn is infinitely far from the camera.
const function vanishing_pts(dx, dy, dz)
	if camera_fov <= 0 or dz == 0 then
		return
			dx == 0 ? 0 : dx < 0 ? -max_w : max_w,
			dy == 0 ? 0 : dy < 0 ? -max_h : max_h;
	else
		const p = 1024 / (camera_fov * dz);
		const px, py = p * dx + camera_pos_x, p * dy + camera_pos_y;
		return
			math.min(math.max(px, -max_w), max_w),
			math.min(math.max(py, -max_h), max_h);
	end
end

-- backup the current image.
const cache_name_obj = "cache:GroundShadow2_S/obj";
if front_alpha > 0 then assert(obj.copybuffer(cache_name_obj, "object")) end

-- apply coloring.
if col_alpha > 0 then
	obj.effect("単色化", "輝度を保持する", 0, "強さ", 100 * col_alpha, "色", col);
end

-- apply `len` and `tip_blur`
if len > 0 then
	const L, rot = math.min(math.floor(0.5 + len), tip_blur), 180 / math.pi * rotation;
	obj.effect("斜めクリッピング",
		"中心X", ground_pos_x - (len - L / 2) * sin_rot,
		"中心Y", ground_pos_y + (len - L / 2) * cos_rot,
		"角度", rot, "ぼかし", L);
	obj.effect("斜めクリッピング",
		"中心X", ground_pos_x + (len - L / 2) * sin_rot,
		"中心Y", ground_pos_y - (len - L / 2) * cos_rot,
		"角度", rot + 180, "ぼかし", L);
end

-- apply blurring
if edge_blur > 0 then
	const i, f = math.modf(edge_blur);
	obj.effect("ぼかし", "範囲", i);
	if f > 0 then
		obj.setoption("drawtarget", "tempbuffer", obj.w, obj.h);
		obj.draw(0, 0, 0, 1, 1 - f);
		const prev_blend = obj.getoption("blend");
		obj.setoption("blend", "rgba_add");
		obj.effect("ぼかし", "範囲", 1);
		obj.draw(0, 0, 0, 1, f);
		obj.setoption("blend", prev_blend);
		assert(obj.copybuffer("object", "tempbuffer"));
	end
end

-- calculate the bounds.
const w1, h1 = obj.w, obj.h;
local w2, h2, x2, y2, ray_range = nil, nil, nil, nil, 0 do
	-- determine corners.
	local corners do
		local L, T, R, B = -w / 2, -h / 2, w / 2, h / 2;
		if len > 0 then
			-- find the minimum rectangle containing area where is not clipped off.
			const lx, ly = -len * sin_rot, len * cos_rot;
			if cos_rot ~= 0 then
				const tan_rot = sin_rot / cos_rot;
				local Y1, Y2, Y3, Y4 =
					(ground_pos_y + ly) - tan_rot * (ground_pos_x + lx - R),
					(ground_pos_y + ly) - tan_rot * (ground_pos_x + lx - L),
					(ground_pos_y - ly) - tan_rot * (ground_pos_x - lx - R),
					(ground_pos_y - ly) - tan_rot * (ground_pos_x - lx - L);
				if Y1 > Y2 then Y1, Y2 = Y2, Y1 end
				if Y3 > Y4 then Y3, Y4 = Y4, Y3 end
				T = math.max(T, math.min(Y1, Y3));
				B = math.min(B, math.max(Y2, Y4));
			end
			if sin_rot ~= 0 then
				const cot_rot = cos_rot / sin_rot;
				local X1, X2, X3, X4 =
					(ground_pos_x + lx) - cot_rot * (ground_pos_y + ly - B),
					(ground_pos_x + lx) - cot_rot * (ground_pos_y + ly - T),
					(ground_pos_x - lx) - cot_rot * (ground_pos_y - ly - B),
					(ground_pos_x - lx) - cot_rot * (ground_pos_y - ly - T);
				if X1 > X2 then X1, X2 = X2, X1 end
				if X3 > X4 then X3, X4 = X4, X3 end
				L = math.max(L, math.min(X1, X3));
				R = math.min(R, math.max(X2, X4));
			end
		end
		if edge_blur > 0 then
			const sz = math.ceil(edge_blur);
			L -= sz; T -= sz; R += sz; B += sz;
		end
		corners = { { L, T }, { R, T }, { R, B }, { L, B } };
	end

	-- collect rays.
	local rays if conic_blur <= 0 then rays = { { l_dx, l_dy, l_dz } };
	else
		-- four rays to test.
		-- rays = {
		-- 	{ l_dx + l_ddx0 + l_ddx1, l_dy + l_ddy0 + l_ddy1, l_dz + l_ddz0 + l_ddz1 },
		-- 	{ l_dx - l_ddx0 + l_ddx1, l_dy - l_ddy0 + l_ddy1, l_dz - l_ddz0 + l_ddz1 },
		-- 	{ l_dx - l_ddx0 - l_ddx1, l_dy - l_ddy0 - l_ddy1, l_dz - l_ddz0 - l_ddz1 },
		-- 	{ l_dx + l_ddx0 - l_ddx1, l_dy + l_ddy0 - l_ddy1, l_dz + l_ddz0 - l_ddz1 },
		-- };

		-- eight rays to test.
		const d = 0.41421356237309505; -- tan(pi/8).
		rays = {
			{ l_dx + l_ddx0 + d * l_ddx1, l_dy + l_ddy0 + d * l_ddy1, l_dz + l_ddz0 + d * l_ddz1 },
			{ l_dx + d * l_ddx0 + l_ddx1, l_dy + d * l_ddy0 + l_ddy1, l_dz + d * l_ddz0 + l_ddz1 },

			{ l_dx - d * l_ddx0 + l_ddx1, l_dy - d * l_ddy0 + l_ddy1, l_dz - d * l_ddz0 + l_ddz1 },
			{ l_dx - l_ddx0 + d * l_ddx1, l_dy - l_ddy0 + d * l_ddy1, l_dz - l_ddz0 + d * l_ddz1 },

			{ l_dx - l_ddx0 - d * l_ddx1, l_dy - l_ddy0 - d * l_ddy1, l_dz - l_ddz0 - d * l_ddz1 },
			{ l_dx - d * l_ddx0 - l_ddx1, l_dy - d * l_ddy0 - l_ddy1, l_dz - d * l_ddz0 - l_ddz1 },

			{ l_dx + d * l_ddx0 - l_ddx1, l_dy + d * l_ddy0 - l_ddy1, l_dz + d * l_ddz0 - l_ddz1 },
			{ l_dx + l_ddx0 - d * l_ddx1, l_dy + l_ddy0 - d * l_ddy1, l_dz + l_ddz0 - d * l_ddz1 },
		};
		-- rays are chosen so they consist of a convex figure containing the cone of the light.
	end

	-- test rays.
	local L, T, R, B = nil, nil, nil, nil;
	for j = 1, 4 do
		const corner = corners[j];
		const pt_tail = { plane_line_to_pt(g_nx, g_ny, g_nz, g_nw,
			rays[#rays][1], rays[#rays][2], rays[#rays][3], corner[1], corner[2], 0) };
		local prev_sgn, l, t, r, b = pt_tail[1], nil, nil, nil, nil;
		for i = 1, #rays do
			const ray = rays[i];
			local X1, Y1, X2, Y2;
			const pt = i == #rays ? pt_tail :
				{ plane_line_to_pt(g_nx, g_ny, g_nz, g_nw,
					ray[1], ray[2], ray[3], corner[1], corner[2], 0) };
			if pt[1] == nil or (prev_sgn ~= nil and pt[1] * prev_sgn < 0) then
				-- overflowing beyond horizon. calcaute the vanishing points.
				const p_dx, p_dy, p_dz, p_x0, p_y0, p_z0 = ortho_proj_line(g_nx, g_ny, g_nz, g_nw,
					ray[1], ray[2], ray[3], corner[1], corner[2], 0);
				X1, Y1 = vanishing_pts(p_dx, p_dy, p_dz);
				X2, Y2 = to_back_camera(p_dx, p_dy, p_dz, p_x0, p_y0, p_z0);
				if X1 > X2 then X1, X2 = X2, X1 end
				if Y1 > Y2 then Y1, Y2 = Y2, Y1 end
				ray_range = max_w + max_h; -- assume indefinite range.
			else
				X1, Y1 = to_camera(pt[2], pt[3], pt[4]);
				if not X1 then
					X1, Y1 = to_back_camera(ortho_proj_line(g_nx, g_ny, g_nz, g_nw,
						ray[1], ray[2], ray[3], corner[1], corner[2], 0));
					ray_range = max_w + max_h; -- assume indefinite range.
				end
				X2, Y2 = X1, Y1;
			end
			l, r = math.min(l ?? X1, X1), math.max(r ?? X2, X2);
			t, b = math.min(t ?? Y1, Y1), math.max(b ?? Y2, Y2);
			prev_sgn = pt[1];
		end
		ray_range = math.max(ray_range, r - l, b - t);
		L, R = math.min(L ?? l, l), math.max(R ?? r, r);
		T, B = math.min(T ?? t, t), math.max(B ?? b, b);
	end

	-- reposition.
	L += pos_x; T += pos_y; R += pos_x; B += pos_y;

	-- convert to the extension length.
	L, R = math.ceil(math.max(-L - w / 2, 0)), math.ceil(math.max(R - w / 2, 0));
	T, B = math.ceil(math.max(-T - h / 2, 0)), math.ceil(math.max(B - h / 2, 0));

	-- cap the bounds to the maximum size.
	if L + w + R > max_w then
		if L + w / 2 <= max_w / 2 then R = max_w - (L + w);
		elseif w / 2 + R <= max_w / 2 then L = max_w - (w + R);
		else R = math.floor((max_w - w) / 2); L = max_w - (w + R) end
	end
	if T + h + B > max_h then
		if T + h / 2 <= max_h / 2 then B = max_h - (T + h);
		elseif h / 2 + B <= max_h / 2 then T = max_h - (h + B);
		else B = math.floor((max_h - h) / 2); T = max_h - (h + B) end
	end

	-- determine the final size and position.
	w2, h2 = L + w + R, T + h + B;
	x2, y2 = (L - R) / 2, (T - B) / 2;
end

-- apply shader.
obj.setoption("drawtarget", "tempbuffer", w2, h2);
if alpha > 0 then
	const ofs_x2, ofs_y2, N = w2 / 2 + x2 + pos_x, h2 / 2 + y2 + pos_y,
		math.min(quality, math.ceil((ray_range - 1) / 2));
	local alpha1 = alpha;
	if N > 0 then
		l_ddx0, l_ddy0, l_ddz0, l_ddx1, l_ddy1, l_ddz1 =
			l_ddx0 / N, l_ddy0 / N, l_ddz0 / N,
			l_ddx1 / N, l_ddy1 / N, l_ddz1 / N;
		local cnt = 0;
		for x = 1, N - 1 do
			cnt = cnt + math.floor((N ^ 2 - x ^ 2) ^ 0.5);
		end
		cnt = 4 * (cnt + N) + 1; -- number of rays to sum up.
		alpha1 = alpha1 / cnt;
	end
	obj.pixelshader("proj_blur", "tempbuffer", "object",
	{
		w1, h1; w1 / 2 - ofs_x2, h1 / 2 - ofs_y2;
		camera_pos_x + ofs_x2, camera_pos_y + ofs_y2, camera_fov > 0 ? -1024 / camera_fov : 0;
		alpha1;
		g_nx, g_ny, g_nz, g_nw - g_nx * ofs_x2 - g_ny * ofs_y2;
		l_dx, l_dy, l_dz; N;
		l_ddx0, l_ddy0, l_ddz0; 0; l_ddx1, l_ddy1, l_ddz1;
	}, "copy", "clip");
end

-- adjust the center.
obj.cx += x2; obj.cy += y2;

if draw then
	-- draw only the shadow.
	assert(obj.copybuffer("object", "tempbuffer"));
	obj.setoption("drawtarget", "framebuffer");
	const prev_blend = obj.getoption("blend");
	if blend_mode ~= nil then
		obj.setoption("blend", blend_mode, "force");
	end
	obj.draw();
	obj.setoption("blend", prev_blend);
	obj.setoption("draw_state", false);

	obj.setoption("drawtarget", "tempbuffer", w, h);
	obj.cx, obj.cy = obj.cx - x2, obj.cy - y2;
	x2, y2 = 0, 0;
end

if front_alpha > 0 then
	-- combine the images.
	assert(obj.copybuffer("object", cache_name_obj));
	const prev_blend = obj.getoption("blend");
	obj.setoption("blend", "none");
	obj.draw(x2, y2, 0, 1, front_alpha);
	obj.setoption("blend", prev_blend);
end
assert(obj.copybuffer("object", "tempbuffer"));
