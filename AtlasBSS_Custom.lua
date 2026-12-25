--[[
Copyright (C) 2026 Chris12089
SPDX-License-Identifier: AGPL-3.0-only
Licensed strictly under GNU AGPL version 3 (no later version).
Provided without warranty; see LICENSE.
]]
local a={cache={}}do do local function b()








































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































const function c(d)
	const e = game:GetService(d)
	return if cloneref then cloneref(e) else e
end

const d = (c"Players")
const e = (c"RunService")

const function f(g, h)	
const i = h or 2
	const j = os.clock() + i

	while g() do
		
		if os.clock() >= j then return false end
		e.Heartbeat:Wait()
	end

	return true
end

return {
	WaitWhile = f,
	Players = d,
	RunService = e,

	LocalPlayer = (d.LocalPlayer ) ,
	ReplicatedStorage = (c"ReplicatedStorage"),
	ReplicatedFirst = (c"ReplicatedFirst"),

	CoreGui = (c"CoreGui"),
	TweenService = (c"TweenService"),
	TextService = (c"TextService"),

	StarterGui = (c"StarterGui"),
	GuiService = (c"GuiService"),

	VirtualUser = (c"VirtualUser"),
	UserInputService = (c"UserInputService"),
	HttpService = (c"HttpService"),
	TeleportService = (c"TeleportService"),
	Lighting = (c"Lighting"),
}
end a.a=function()local c=a.cache.a if not c then c={c=b()}a.cache.a=c end return c.c end end do local function b()

return true
end a.b=function()local c=a.cache.b if not c then c={c=b()}a.cache.b=c end return c.c end end do local function b()




const c = 2
const d= {
	"return function(__renv, __func, ...)",
	"\tsetfenv(0, __renv)",
	`\tlocal function l{c}(...) return __func(...) end`,
}
for e = c - 1, 1, -1 do
	d[#d + 1] = `\tlocal function l{e}(...) return l{e + 1}(...) end`
end
d[#d + 1] = "\treturn l1(...)"
d[#d + 1] = "end"

const e = table.concat(d, "\n")
local f = setmetatable({}, { __mode = "k" })

local function g(h, i)
	local j = h:GetFullName()
	local k, l= pcall(getsenv, h)

	if not k or type(l) ~= "table" then
		l = setmetatable({ script = h }, { __index = i, __newindex = i })
	end

	local m, n = loadstring(e, `={j}`)
	if not m then
		error(`synthetic sentinel build failed: {n}`, 2)
	end

	setfenv(m, l)
	return (m )()
end

return function(h, i, ...)local _=
type(h) == "function", `invalid argument #1 to 'secure_call' (function expected, got {typeof(h)})`local _=		

debug.info(h, "s") ~= "[C]"local _=		



typeof(i) == "Instance" and i:IsA"LuaSourceContainer", 		
`invalid argument #2 to 'secure_call' (LuaSourceContainer expected, got {typeof(i)})`

	
local j= getthreadidentity()
	local k= getrenv()
	local l = f[i]

	if not l then
		l = g(i, k)
		f[i] = l
	end

	local m = l
	local n= debug.getupvalues(h)

	for o = 1, #n do
		local p = n[o]
		if typeof(p) == "Instance" and p:IsA"LuaSourceContainer"then
			debug.setupvalue(h, o, i)
		end
	end

	local o, p = pcall(getfenv, 0)
	setthreadidentity(2)

	local q = table.pack(...)
	local r = table.pack(pcall(m, k, h, table.unpack(q, 1, q.n)))
	setthreadidentity(j)

	if o then
		pcall(setfenv, 0, p)
	end

	for s = 1, #n do
		debug.setupvalue(h, s, n[s])
	end

	if not r[1] then
		error(r[2], 2)
	end
	return table.unpack(r, 2, r.n)
end
end a.c=function()local c=a.cache.c if not c then c={c=b()}a.cache.c=c end return c.c end end do local function b()a.b()

const d = a.a()
const e = a.c()

const f = game:GetService"ReplicatedStorage"
const g = f.Activatables

const h = f.Events
const i = require(h).ClientCall

const j = require(f.ClientStatCache)
const k = require(f.StatTools)

const l = require(f.Gui.TileDisplay.BuffTile)
const m = require(f.ClientMonsterTools)
const n = require(f.LocalPlanters).CheckForNearbyHarvestablePlanters
const o = d.ReplicatedFirst.IsBeesmas.Value

const p = require(f.CameraTools)
const q = require(f.LocalFlyingEntity).new

const r = require(f.Quests)

const s = {
	Hives = require(g.Hives),
	NPCs = require(g.NPCs),
	Shops = require(g.Shops),
	Toys = require(g.Toys),
}

const t= function(t, u, ...)	
const v = if u then "ButtonText" else "ButtonEffect"
	return e(s[t][v], g, ...)
end 

const function u()	
return debug.getupvalue(j.Get, 1)
end

const v= (setmetatable({}, {
	__index = function(v, w)
		return function(x, ...)			
const y = (k )[w]
			return e(y, f.ClientStatCache, x or u(), ...)
		end
	end,
}) )

const w= (setmetatable({}, {
	__index = function(w, x)
		return function(...)			
return e(i, f.ClientStatTools, x, ...)
		end
	end,
}) )

const x = debug.getupvalue(l.GetBuffTile, 1).TilesByTag
const y = debug.getupvalue(l.GetBuffTile, 2).TilesByTag

const function z(A, B)	
if B then
		const C = y[A]
		if C then
			return C.TimerStart, C.Combo
		end
	else
		const C = x[A]
		if C then
			return C.TimerStart, C.Combo
		end
	end
	return nil, nil
end

const function A(B)	
return x[B]
end

const function B()	
return p.PlayerFrozen
end

const function C(D)	
const E = e(
		m.GetSpawnerCooldown,
		f.ClientScripts.Listeners.MonsterListener,
		D
	)

	if not E then
		return false
	end

	const F = u().MonsterTimes[D]
	const G = workspace:GetServerTimeNow()
	return type(F) ~= "number" or G - F > E
end

const function D(
	E,
	F,
	G,
	H
)	
return e(
		r.GetProgression,
		f.Quests,
		r.GetProgression,
		E,
		F,
		G,
		H
	)
end

const function E(
	F,
	G,
	H,
	I
)	
return e(q, f.LocalFlyingEntity, F, G, H, I)
end

return {
	SecureCall = e,
	IsBeesmas = o,
	Events = h,

	Button = t,
	Cache = u,
	StatTools = v,
	Event = w,

	GetBuffInfo = z,
	GetBuffTile = A,

	IsPlayerFrozen = B,
	IsMobReady = C,
	GetMobRemaining = function(F)		
const G = e(m.GetSpawnerCooldown, f.ClientScripts.Listeners.MonsterListener, F)
		if not G then return nil end
		const H = u().MonsterTimes[F]
		if type(H) ~= "number" then return 0 end
		return math.max(0, G - (workspace:GetServerTimeNow() - H))
	end,

	
	LocalAnimation = f.LocalAnimation,
	CreateLocalFlyingEntity = E,
	FlyingEntitiesByID = debug.getupvalue(require(f.LocalFlyingEntity).new, 1),

	
	LocalPlanters = n,

	
	ClickManager = f.ClickManager,
	LocalCollect = require(f.Collectors.LocalCollect),

	
	CameraTools = require(f.CameraTools),

	
	CameraCutScenes = require(f.CameraTools.CameraCutScenes).ZoomDisplay,

	
	MemoryMatchManager = require(f.MemoryMatchManager).SetActiveGame,
	MemoryMatchGameTypes = require(f.MemoryMatchGameTypes),

	
	StickerTypes = (debug.getupvalue(require(f.Stickers.StickerTypes).GetTypes, 1) ),

	
	Collectors = (debug.getupvalue(require(f.Collectors).SyncStats, 1) ),
	NPCData = (debug.getupvalue(require(f.NPCs).Get, 1) ),
	QuestData = (debug.getupvalue(r.Get, 1) ),
	QuestProgress = D,
}
end a.d=function()local c=a.cache.d if not c then c={c=b()}a.cache.d=c end return c.c end end do local function b()
const c= {}

const function d(e, f)
	const g = c[e]
	c[e] = f

	if g then
		pcall(g.Disconnect, g)
	end
end

const function e(f)	
return c[f]
end

const function f(g)
	const h = c[g]
	if h then
		pcall(h.Disconnect, h)
		c[g] = nil
	end
end

const function g()
	for h in c do
		f(h)
	end
end

return {
	Add = d,
	Get = e,
	Disconnect = f,
	DisconnectAll = g,
}
end a.e=function()local c=a.cache.e if not c then c={c=b()}a.cache.e=c end return c.c end end do local function b()a.b()

const d = a.a()
.LocalPlayer
const e = a.e()



















































































































const f = d.Character or (d.CharacterAdded:Wait() )
const g = (f:WaitForChild"Humanoid")
const h = (f:WaitForChild"HumanoidRootPart")

const i= {
	Context = {},
	Active = true,
	Bees = 0,

	Character = f,
	Humanoid = g,
	Root = h,

	ActiveConfig = "default",
	SelectedConfig = "default",
	SelectedProfile = {
		UserId = tostring(d.UserId),
		Username = d.Name,
		Autoload = "default",
	},
}

const function j()
	i.SprinklersField = nil
	i.Context.Cancelled = true
end

const function k(l)
	const m = (l:WaitForChild"Humanoid")	
const n = (l:WaitForChild"HumanoidRootPart")	
e.Add("died", m.Died:Connect(j))

	i.Character = l
	i.Humanoid = m
	i.Root = n
end

e.Add("died", g.Died:Connect(j))
e.Add("character", d.CharacterAdded:Connect(k))
return i
end a.f=function()local c=a.cache.f if not c then c={c=b()}a.cache.f=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = d.Context








const f= {}
const g= {}
const h= {}

const i= {}
local j = 0

const function k(l, m, n, o)	
local p = 1

	while p <= n do
		const q = bit32.rshift(p + n, 1)
		const r = l[q].Priority

		if r < m or (o and r == m) then
			p = q + 1
		else
			n = q - 1
		end
	end

	return p
end

const function l(
	m,
	n,
	o,
	p,
	q
)
	const r = if o then g else f
	const s = q or (j + 2)

	i[m] = s
	j = s

	const t = {
		Name = m,
		SkipConditions = p,
		Priority = s,
		FN = n,
	}

	const u = #r
	if u == 0 or r[u].Priority <= s then
		r[u + 1] = t
		return
	end

	const v = k(r, s, u - 1, true)
	table.insert(r, v, t)
end

const function m(n, o)
	
	const p = i[n]
	if not p then return end
	

	i[n] = nil
	const q= if o then g else f
	const r = k(q, p, #q, false)

	for s = r, #q do
		const t = q[s]
		if t.Priority ~= p then
			break
		end

		if t.Name == n then
			table.remove(q, s)
			break
		end
	end
end

const function n(o, p, q, r, s)
	if s then
		h[o] = p or nil
	end

	if not q or e[r] then
		return
	end

	local t	
if p then
		const u = i[o]
		t = if u then u <= q.Priority else nil
	else
		t = q.Name == o and i[o] == q.Priority
	end

	if t then
		e[r] = true
	end
end

const function o(p)
	const q = d.Task1
	const r = i[p]

	if q and r and r < q.Priority then
		e.Cancelled = true
	end
end

const function p(q)
	const r = d.Task2
	const s = i[q]

	if r and s and not e.Avoid and s < (e.Priority or r.Priority) then
		e.Cancelled2 = true
	end
end

return {
	Queue = f,
	Fallback = g,
	EnabledTasks = h,
	Priorities = i,

	Add = l,
	Remove = m,
	Cancel = n,
	CancelTask1 = o,
	CancelTask2 = p,
}
end a.g=function()local c=a.cache.g if not c then c={c=b()}a.cache.g=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = a.a()
.HttpService









const f= {}
const g= {}
const h= {}

const i= {
	language = true,
	config_select = true,
	profile_select = true,
}
const j= {}
const k= {}
local l= {}
const m= {}

const function n(o, p)	
if o == p then
		return true
	end

	if type(o) ~= "table" or type(p) ~= "table" then
		return false
	end

	for q, r in o do
		if p[q] ~= r then
			return false
		end
	end

	for q in p do
		if o[q] == nil then
			return false
		end
	end
	return true
end

const function o(p)	
return if type(p) == "table" then table.clone(p) else p
end

const function p(q, r, s, t)	
const u = math.clamp(q, r, s)
	const v = if t then math.floor(u / t + 0.5) * t else math.floor(u)
	return math.clamp(v, r, s)
end

const function q(r)
	for s, t in r do
		const u= {}

		for v, w in t.Children do
			if w.Kind == "navbar" then
				for x, y in w.Children do
					table.insert(u, y)
				end
			else
				table.insert(u, w)
			end
		end

		for v, w in u do
			if not w.Children then
				continue
			end

			for x, y in w.Children do
				local z				
local A
				
if y.Kind == "slider" then
					z = y.ID
					j[z] = y

					const B = y.Default or y.Min
					const C = if y.Options then y.Options.Step else nil
					A = p(B, y.Min, y.Max, C)
				elseif y.Kind == "dropdown" then
					z = y.ID
					A = y.Default

					if A == nil and y.Options and (y.Options.Multiple or y.Options.Blacklist) then
						A = {}
					end
				elseif y.Kind == "switch" or y.Kind == "textbox" or y.Kind == "colorpicker" then
					z = y.ID
					A = y.Default
				else
					continue
				end

				const B = y.Options
				const C = i[z] == true or (B ~= nil and B.Clear == true)
				if not C then
local _=h[z] == nil					
h[z] = true
					
					
					
					g[z] = o(A)
				end
				f[z] = o(A)
			end
		end
	end
end

const function r(s)
	l = {}
	for t, u in s do
		if not h[t] then
			l[t] = u
		end
	end
end

const function s()
	const t = table.clone(l)

	for u in h do
		const v = g[u]
		const w = f[u]

		if not n(w, v) then
			t[u] = w
		else
			t[u] = nil
		end
	end

	return e:JSONEncode(t)
end

const function t(u, v)	
const w = `atlas/{u}.json`
	const x = v or s()
	const y, z = pcall(function()
		if type(writefile) ~= "function" or type(readfile) ~= "function" or type(isfile) ~= "function" then
			error"executor file API unavailable (writefile/readfile/isfile)"		
end
		if type(isfolder) == "function" and not isfolder"atlas"then
			if type(makefolder) ~= "function" then
				error"executor file API unavailable (makefolder)"			
end
			makefolder"atlas"		
end
		writefile(w, x)
		
		
		if not isfile(w) or readfile(w) ~= x then
			error(`write verification failed for {w}`)
		end
	end)

	return y, if y then nil else tostring(z)
end

local u
local v = false

const function w(x, y)	
if u then
		task.cancel(u)
		u = nil
	end

	if x then
		
		v = v or y == true
		if not v then return true, nil end

		const z, A = t(d.ActiveConfig)
		if not z then
			warn(`[Config] failed to save profile "{d.ActiveConfig}" (atlas/{d.ActiveConfig}.json): {A}`)
			return false, A
		end
		v = false
		print(`[Config] saved profile "{d.ActiveConfig}" (atlas/{d.ActiveConfig}.json)`)
	else
		v = true
		u = task.delay(0.5, function()
			u = nil
			const z, A = w(true)

			if not z and A then
				const B = d.Notify
				if B then
					B("Failed to save config", A, { Type = "error" })
				else
					warn(`Failed to save config: {A}`)
				end
			end
		end)
	end

	return true, nil
end

const function x(y, z, A)
	
	const B = k[y]
	if not B then return end
	

	const C, D = pcall(B, z, A)

	if not C then
		const E = d.Notify
		if E then
			E(`Action Failed: {y}`, tostring(D), { Type = "error" })
		else
			warn(`Config action failed for {y}: {D}`)
		end
	end
end


const function y(z, A, B)	
const C = f[z]
	if n(C, A) then
		return false
	end

	f[z] = o(A)
	const D = m[z]

	if D then
		
		const E = D.Update
		if E then E(A) end
		

		for F, G in D.Listeners do
			G(A)
		end
	end

	if not B then
		x(z, A, C)

		if h[z] then
			w()
		end
	end
	return true
end

const function z(A)	
const B = m[A]
	return B and B.Update
end

const function A(B)	
local C = m[B]
	if C then
		return C
	else
		const D= { Listeners = {} }
		m[B] = D
		return D
	end
end

const function B(C, D, E)
	const F = A(D)
	F.Update = E

	C.Destroying:Once(function()
		F.Update = nil
	end)
end

const function C(D, E)
	k[D] = E
end

const function D(E, F)
	const G = A(E).Listeners
	table.insert(G, F)

	return function()
		const H = table.find(G, F)
		if H then
			table.remove(G, H)
		end
	end
end

return {
	State = f ,
	Values = f,
	Defaults = g,
	Registered = h,
	Sliders = j,
	Events = m,

	GenerateDefaults = q,
	GetSliderValue = p,
	SaveConfig = w,
	WriteConfig = t,
	Export = s,
	PreserveUnknown = r,

	RunAction = x,
	Set = y,

	GetUpdateEvent = z,
	GetEvents = A,
	BindUpdate = B,
	OnChange = C,
	Subscribe = D,
}
end a.h=function()local c=a.cache.h if not c then c={c=b()}a.cache.h=c end return c.c end end do local function b()
const c = a.f()
const d = a.d()

const e = workspace.FlowerZones 
const f= {}

const g





= {}

const h= {}
const i= {}
const j= {}
const k= {}

const l = Vector3.new(-5, 0, -5)
const m= {
	["Ant Field"] = Vector3.new(1, 0, 9),
	["Bamboo Field"] = Vector3.new(-11, 0, -13),
	["Clover Field"] = Vector3.new(-10, 0, -10),
	["Coconut Field"] = Vector3.new(-10, 0, -10),
	["Dandelion Field"] = Vector3.new(-10, 0, -10),
	["Mountain Top Field"] = Vector3.new(-10, 0, -10),
	["Mushroom Field"] = Vector3.new(-10, 0, -10),
	["Pine Tree Forest"] = Vector3.new(-10, 0, -10),
	["Pineapple Patch"] = Vector3.new(-10, 0, -10),
	["Pumpkin Patch"] = Vector3.new(-10, 0, -10),
	["Rose Field"] = Vector3.new(-10, 0, -10),
	["Spider Field"] = Vector3.new(-10, 0, -10),
	["Strawberry Field"] = Vector3.new(-10, 0, -10),
	["Stump Field"] = Vector3.new(-25, 0, -25),
	["Sunflower Field"] = Vector3.new(-10, 0, -10),
}

const n = Vector3.new(5, 100, 5)
const o= {
	["Clover Field"] = Vector3.new(0, 100, 5),
	["Blue Flower Field"] = Vector3.new(5, 100, 0),
	["Stump Field"] = Vector3.new(-5, 100, -5),
	["Pepper Patch"] = Vector3.new(5, 100, 15),
}

const p= {
	["Clover Field"] = true,
	["Cactus Field"] = true,
	["Mountain Top Field"] = true,
}


const q = {
	{ req = 0, fields = { "Blue Flower Field", "Clover Field", "Dandelion Field", "Sunflower Field", "Mushroom Field" } },
	{ req = 5, fields = { "Bamboo Field", "Spider Field", "Strawberry Field" } },
	{ req = 10, fields = { "Pineapple Patch", "Stump Field" } },
	{ req = 15, fields = { "Pine Tree Forest", "Rose Field", "Cactus Field", "Pumpkin Patch" } },
	{ req = 25, fields = { "Mountain Top Field" } },
	{ req = 35, fields = { "Coconut Field", "Pepper Patch" } },
}

const function r(s, t, u)
	const v = m[s] or l
	const w = e[s]
	const x = w.Size

	c.Field = w
	c.FieldPosition = w.Position
	c.FieldName = s
	c.FieldSize = Vector3.new(x.X + v.X, 0, x.Z + v.Z)

	if t then
		c.FarmingField = w
		c.FarmingFieldName = s
	end
end

const function s(t)	
const u, v, w = t.X, t.Y, t.Z
	for x, y in g do
		const z, A = y.min, y.max
		if u >= z.X and u <= A.X and v >= z.Y and v <= A.Y and w >= z.Z and w <= A.Z then
			return y.name
		end
	end
	return nil
end

const function t()
	table.clear(g)
	table.clear(h)

	table.clear(i)
	table.clear(j)
	table.clear(k)

	const u = d.StatTools.CountBees() or 0
	c.Bees = u

	for v, w in q do
		table.move(w.fields, 1, #w.fields, #h + 1, h)
		const x = w.req

		if u < x then
			break
		end

		for y, z in w.fields do
			f[z] = true

			if not p[z] then
				const A= e[z]:FindFirstChild"ColorGroup"				
const B = if A then A.Value else nil

				if B == "Blue" then
					table.insert(i, z)
				elseif B == "Red" then
					table.insert(j, z)
				else
					table.insert(k, z)
				end
			end
		end
	end

	for v in f do
		const w = e[v]
		const x = w.Size * 0.5 + (o[v] or n)
		const y = w.Position

		
		table.insert(g, {
			name = v,
			min = y - x,
			max = y + x,
		})
	end
end

return {
	FieldSearch = g,
	FieldNames = f,
	AllFields = h,

	Set = r,
	Find = s,
	Load = t,

	
	List = function() return f end,
	ListBlue = function() return i end,
	ListRed = function() return j end,
	ListWhite = function() return k end,
}
end a.i=function()local c=a.cache.i if not c then c={c=b()}a.cache.i=c end return c.c end end do local function b()





return nil
end a.j=function()local c=a.cache.j if not c then c={c=b()}a.cache.j=c end return c.c end end do local function b()a.b()











return function(d)
	d.Balloon = {}
end
end a.k=function()local c=a.cache.k if not c then c={c=b()}a.cache.k=c end return c.c end end do local function b()a.b()
















return function(d)
	d.Bloom = {}
end
end a.l=function()local c=a.cache.l if not c then c={c=b()}a.cache.l=c end return c.c end end do local function b()a.b()











return function(d)
	d.Cloud = {}
end
end a.m=function()local c=a.cache.m if not c then c={c=b()}a.cache.m=c end return c.c end end do local function b()a.b()
































return function(d)
	d.DupedIdMap = {}
	d.DupedTokens = {}
	d.DupedBear = {}
	d.DupedSmiley = {}
end
end a.n=function()local c=a.cache.n if not c then c={c=b()}a.cache.n=c end return c.c end end do local function b()a.b()












return function(d)
	d.Leaves = {}
	d.Sparkles = {}
	d.AntFire = {}
end
end a.o=function()local c=a.cache.o if not c then c={c=b()}a.cache.o=c end return c.c end end do local function b()a.b()






























return function(d)
	d.Mark = {}
	d.PreciseMark = {}
end
end a.p=function()local c=a.cache.p if not c then c={c=b()}a.cache.p=c end return c.c end end do local function b()a.b()














































return function(d)
	d.KillTime = {}
	d.Mob = {}

	d.Aphid = {}
	d.StickBug = {}
	d.Snowbear = {}
	d.WindyMob = {}
	d.Commando = {}
end
end a.q=function()local c=a.cache.q if not c then c={c=b()}a.cache.q=c end return c.c end end do local function b()a.b()



































































































































return function(d)
	d.Avoid = {}

	
	d.Shower = {}
	d.Bubble = {}
	d.CogSaw = {}
	d.Flame = {}

	d.CrabCoconut = {}
	d.ComboCoconut = {}
	d.Coconut = {}

	d.Precise = {}
	d.PreciseGroup = {}
	d.PreciseCollected = {}

	
	d.Guiding = {}
	d.Fuzzbomb = {}
end
end a.r=function()local c=a.cache.r if not c then c={c=b()}a.cache.r=c end return c.c end end do local function b()a.b()




























const function d()	
return (setmetatable({}, { __mode = "v" }) )
end

return function(e)
	e.RbcMobsIdToBucket = d()
	e.GoldCog = d()

	e.Cog = d()
	e.CogTurret = d()
	e.Mech = d()
	e.MegaMech = d()

	e.PartyCog = d()
	e.PartyCogTurret = d()
	e.PartyMech = d()
	e.PartyMegaMech = d()
end
end a.s=function()local c=a.cache.s if not c then c={c=b()}a.cache.s=c end return c.c end end do local function b()a.b()
















return function(d)
	d.Sprout = {}
end
end a.t=function()local c=a.cache.t if not c then c={c=b()}a.cache.t=c end return c.c end end do local function b()a.b()










































const function d()	
return {
		Token = {},
		PriorityToken = {},
		PriorityTokenLoot = {},
		TreatToken = {},
		TokenLink = {},

		BuffToken = {},
		Petal = {},
	}
end

return function(e)
	const f = { None = d() }
	for g, h in workspace.FlowerZones:GetChildren() do
		f[h.Name] = d()
	end

	e.Field = f
	e.TokensIdMap = {}
	e.Rare = {}
end
end a.u=function()local c=a.cache.u if not c then c={c=b()}a.cache.u=c end return c.c end end do local function b()a.b()

const d= (setmetatable({}, { __mode = "k" }) )
















const e= {} 


const f = {
a.j(),
a.k(),
a.l(),
a.m(),
a.n(),
a.o(),
a.p(),
a.q(),
a.r(),
a.s(),
a.t(),
a.u(),
}

for g, h in f do
	h(e)
end

return {
	Items = e,
	List = d,
}
end a.v=function()local c=a.cache.v if not c then c={c=b()}a.cache.v=c end return c.c end end do local function b()a.b()

const d = a.h().State
const e = a.i().FieldNames
const f = a.v().Items

const g = a.c()
const h = a.a()
.ReplicatedStorage

const i = a.d()
const j = i.Cache



























const k= {
	List = {},
	Priority = {},
	Planters = {},
	Puffshrooms = {},
}

const function l(m, n)
	return m == "Black Bear" and not n and d.quest_blackbear
		or m == "Mother Bear" and d.quest_motherbear
		or m == "Panda Bear" and d.quest_pandabear
		or m == "Science Bear" and d.quest_sciencebear
		or m == "Dapper Bear" and d.quest_dapperbear
		or m == "Onett" and d.quest_onett
		or m == "Spirit Bear" and d.quest_spiritbear
		or m == "Black Bear" and n and d.quest_blackbear2
		or m == "Brown Bear" and d.quest_brownbear
		or m == "Bucko Bee" and d.quest_buckobee
		or m == "Riley Bee" and d.quest_rileybee
		or m == "Honey Bee" and d.quest_honeybee
		or m == "Polar Bear" and d.quest_polarbear
		or m == "Stick Bug" and d.quest_stickbug
		or string.find(m, "Gummy Bear", 1, true) and d.quest_gummybear
		or string.find(m, "Bee Bear", 1, true) and d.quest_beebear
end

const function m(n)	
if n.Type == "Collect Pollen" then
		if n.Zone == "Ant Field" then
			return d.quest_ants and "Ant" or nil
		else
			return if d.quest_pollen then "Farm" else nil
		end
	elseif n.Type == "Collect Goo" then
		if n.Zone == "Ant Field" then
			return d.quest_ants and "Ant" or nil
		else
			return if d.quest_goo then "Goo" else nil
		end
	elseif n.Type == "Defeat Monsters" then
		if string.find(n.MonsterType, "Ant", 1, true) then
			return d.quest_ants and "Ant" or nil
		else
			return if d.quest_mobs then "Mob" else nil
		end
	elseif n.Type == "Collect Tokens" then
		if d.quest_duped_tokens and n.Tag == "Duped Ability" then
			return "Duped"
		elseif d.quest_rage_tokens and n.Tag == "Rage" then
			return "Rage"
		elseif d.quest_planters and string.find(n.Tag, "Planter", 1, true) then
			return "Planter Tokens"
		end
	elseif n.Type == "Use Toy" then
		return if d.quest_toys then "Toy" else nil
	elseif n.Type == "Match Pairs" then
		return if d.quest_memory_match then "Match" else nil
	elseif n.Type == "Donate To Wind Shrine" then
		return if d.quest_windshrine then "Donate" else nil
	elseif n.Type == "Craft Ingredients" then
		return if d.quest_craft then "Craft" else nil
	elseif n.Type == "Share Jelly Beans" then
		return if d.quest_share_beans then "Share" else nil
	elseif n.Type == "Defeat Puffshrooms" then
		return if d.quest_puffs then "Puffshrooms" else nil
	elseif n.Type == "Have Total" then
		const o = n.Tag
		if d.quest_near_blooms and type(o) == "table" and o[1] == "Petals" then
			return "Blooms"
		end
	elseif n.Type == "Use Items" then
		if n.Item == "RoyalJelly" then
			return if d.quest_rj then "RJ" else nil
		else
			return if d.quest_items then "Items" else nil
		end
	elseif n.Type == "Have Bees" then
		return if d.quest_level_bees and n.Level then "Level" else nil
	elseif n.Type == "Collect Items" then
		return if d.quest_planters and n.Source == "Planter" then "Planter Items" else nil
	elseif n.Type == "Collect Nectar" then
		return if d.quest_planters and n.NectarType then "Planter Nectar" else nil
	end

	return nil
end

const function n()
	const o = j()
	const p, q = k.List, k.Priority
	const r, s = k.Planters, k.Puffshrooms

	table.clear(p)
	table.clear(q)
	table.clear(r)
	table.clear(s)

	for t, u in o.Quests.Active do
		const v = i.QuestData[u.Name]

		if
			v
			and v.NPC
			and not v.Hidden
			and (d.quest_xmas and v.Theme == "Xmas" or v.Theme ~= "Xmas")
			and l(v.NPC, v.Repeatable)
		then
			local w = v.Tasks
			const x = i.QuestProgress(w, o, u.StartValues, v.Name)

			if type(w) == "function" then
				w = g(w, h.Quests, o)
			end

			if type(w) == "table" then
				for y, z in x do
					if z[1] >= 1 then
						continue
					end

					const A = w[y]
					const B = m(A)

					if not B then
						continue
					end

					local C = A.Description
					if type(C) ~= "string" then
						C = g(C, h.Gui.QuestMenu.QuestMenuData, o)
					end
					if type(C) ~= "string" then
						continue
					end

					local D = v.DisplayName
					if D then
						if type(D) ~= "string" then
							D = g(D, h.Gui.QuestMenu.QuestMenuData, o)
						end
						if type(D) ~= "string" then
							continue
						end
					end

					const E= {
						Type = B,
						Title = D or v.Name,
						Description = C,
						Theme = v.Theme,
					}

					if B == "Farm" or B == "Goo" then
						if d.quest_tools and A.Tag then
							const F = i.Collectors[A.Tag]
							if not F or F.Restricted then
								continue
							end

							E.Type = "Tool"
							E.Tool = A.Tag
							table.insert(q, E)
							continue
						end

						const F = A.Zone and e[A.Zone] ~= nil
						const G = A.Color

						if not F and not G then
							continue
						end

						local H = A.Amount
						if type(H) == "function" then
							H = g(H, h.Quests, o)
						end
						if type(H) ~= "number" then
							continue
						end

						E.Amount = H
						E.NPC = v.NPC

						if F then
							E.Type2 = "Field"
							E.Field = A.Zone
						elseif G then
							E.Type2 = "Color"
							E.Color = G
						end

						table.insert(p, E)
					elseif B == "Duped" then
						const F = f.CorruptedField
						if not F then
							continue
						end

						E.NPC = v.NPC
						E.Field = F
						table.insert(p, E)
					elseif B == "Blooms" then
						const F = if (A.Tag[3] == "InByColor" or A.Tag[3] == "In")
							then A.Tag[4]
							else nil

						const G = if F then A.Tag[5] else A.Tag[3]

						if F and e[F] then
							E.Field = F
							E.NPC = v.NPC
							table.insert(p, E)
						elseif not F and G then
							E.Color = G
							E.NPC = v.NPC
							table.insert(p, E)
						end
					elseif B == "Items" and string.find(E.Description, "Feed", 1, true) then
						E.Type = "Feed"
						E.Progress = z
						table.insert(q, E)
					elseif
						B == "Craft"
						or B == "Share"
						or B == "RJ"
						or B == "Donate"
					then
						E.Progress = z
						table.insert(q, E)
					elseif B == "Puffshrooms" then
						E.Field = A.Zone
						table.insert(s, E)
					elseif B == "Ant" or B == "Rage" or B == "Match" then
						table.insert(q, E)
					elseif B == "Mob" then
						E.MonsterType = A.MonsterType
						table.insert(q, E)
					elseif B == "Toy" then
						E.Toy = A.Toy
						table.insert(q, E)
					elseif B == "Planter Tokens" then
						const F, G = string.gsub(A.Tag, "Planter In ", "")
						if e[F] then
							E.Field = F
						elseif G == 0 then
							E.Planter = A.Tag
						end

						if E.Field or E.Planter then
							table.insert(r, E)
						end
					elseif B == "Planter Items" then
						E.Item = A.Item
						table.insert(r, E)
					elseif B == "Planter Nectar" then
						E.NectarType = A.NectarType
						E.Progress = z
						table.insert(r, E)
					end
				end
			end
		end
	end
end

return {
	State = k,
	Refresh = n,
}
end a.w=function()local c=a.cache.w if not c then c={c=b()}a.cache.w=c end return c.c end end do local function b()a.b()

const d = a.h().Values

const e = a.f()
const f = e.Context

const g = a.a()
const h = g.WaitWhile

const i = a.d()
const j = a.c()
const k = g.ReplicatedStorage.Gui.MemoryMatchGui.MemoryMatchGuiTile

const l = {
	Basic = "Memory Match",
	BadgeGuild = "Mega Memory Match",
	Night = "Night Memory Match",
	["35Zone"] = "Extreme Memory Match",
	Winter = "Winter Memory Match",
}





const function m(n)	
const o = n.Grid.SlotArray
	const p = n.MatchedTiles
	const q = n.RevealedTiles

	for r, s in o do
		if p[r] then
			continue
		end

		const t = q[r]
		if not t then
			continue
		end

		const u = d[`memorymatch_bl_{n.GameType.Name}`]
local _=type(u) == "table"
		
if u[t] then
			continue
		end

		for v, w in o do
			if r == v or p[v] then
				continue
			end

			const x = q[v]
			if not x then
				continue
			end

			if t == x then
				const y = (table.create(2) )
				
if s.Tile.Flipped then
					table.insert(y, s)
				elseif w.Tile.Flipped then
					table.insert(y, w)
				end

				return y
			end
		end
	end

	return nil
end

return function()	
const n = e.Console	
const o = (debug.getupvalue(i.MemoryMatchManager, 2) )	
const p = if o then o.Grid else nil

	if not o or not p then
		n.Error"No active memory match game found"		
return false
	end

	n.Status(true, `Doing {l[o.GameType.Name]}: {o.Chances} chances remaining`)

	h(function()
		return not f.Cancelled and not p.InputActive
	end, 4)

	if f.Cancelled then
		return false
	end

	const q = o.NumTiles
	const r = p.SlotArray

	while not f.Cancelled and o.Chances > 0 and p.Alive do
		n.Status(true, `Doing {l[o.GameType.Name]}: {o.Chances} chances remaining`)
		const s = m(o)

		if s then
			for t, u in s do
				const v = u.Tile.Button

				if not v:IsA"ImageButton"then
					n.Error"Invalid slot button"					
return false
				end

				const w = getconnections(v.Activated)
				for x, y in w do
					const z = y.Function
					if z then
						j(z, k)
					end
				end

				h(function()
					return not f.Cancelled and not p.InputActive and not o.Finished
				end, 4)

				if f.Cancelled then
					return false
				end

				task.wait(0.15)
			end
		else
			const t = o.MatchedTiles
			const u = o.RevealedTiles
			local v = math.random(q)

			while t[v] or u[v] do
				v = math.random(q)
			end

			const w = r[v]
			const x = w.Tile.Button

			if not x:IsA"ImageButton"then
				n.Error"Invalid slot button"				
return false
			end

			const y = getconnections(x.Activated)
			for z, A in y do
				const B = A.Function
				if B then
					j(B, k)
				end
			end

			h(function()
				return not f.Cancelled and not p.InputActive and not o.Finished
			end, 4)

			if f.Cancelled then
				return false
			end

			task.wait(0.15)
		end
	end

	if f.Cancelled then
		return false
	end

	const s = {}
	const t = table.create(#o.MatchedTiles / 2)

	for u in o.MatchedTiles do
		const v = o.RevealedTiles[u]
		s[v] = true
	end

	for u in s do
		table.insert(t, u)
	end

	n.Status(true, `{l[o.GameType.Name]} Rewards: {table.concat(t, ", ")}`)
	return true
end
end a.x=function()local c=a.cache.x if not c then c={c=b()}a.cache.x=c end return c.c end end do local function b()a.b()

const d = a.g()
local _=a.h().State
local _=a.w().State
a.i()

const h = a.f()
const i = h.Context

const j = a.a()
const k = j.RunService
const l = j.LocalPlayer

const m = a.x()
const n = l.PlayerGui.ScreenGui.MinigameLayer

const o = l.PlayerGui.ScreenGui.NPC
const p = o.OptionFrame

const q = a.c()
const r = l.PlayerGui.Camera.Controllers.NPC

const function s()	
	
const t = false 
	local u = not t
	local v = t

	

	







while o.Visible and k.Heartbeat:Wait() do
		if i.Cancelled then
			return false
		end

		if p.Visible then
			local w = p.Option1
			local x = false

			if u then
				for y, z in p:GetChildren() do
					if z:IsA"TextButton"and z.Visible and string.find(z.Text, "Cancel", 1, true) then
						x = true
						w = z
						break
					end
				end
			elseif v and string.find(w.Text, "Present", 1, true) and p.Option2.Visible then
				w = p.Option2
			end

			if not v or not x then
				const y = if p.Option3.Visible
					then p.Option3
					elseif p.Option2.Visible then p.Option2
					else nil

				if y then
					w = y
				end
			end

			const y = getconnections(w.MouseButton1Click)
			for z, A in y do
				const B = A.Function
				if B then
					q(B, r)
				end
			end
		else
			const w = getconnections(o.ButtonOverlay.MouseButton1Click)
			for x, y in w do
				const z = y.Function
				if z then
					q(z, r)
				end
			end
		end
	end

	return true
end

d.Add("menus", function(t)
	

	












if o.Visible then
		
		

		const u = s()
		task.wait(0.25)

		if not u then
			return false
		end
	end

	if n.Visible then
		for u, v in n:GetChildren() do
			if not v:IsA"ImageLabel"then
				continue
			end

			const w = v:FindFirstChild"GuiGrid"			
const x = v:FindFirstChild"ChancesFrame"			
const y = if x then x:FindFirstChild"CountLabel"else nil

			if
				w
				and y
				and v.Position.Y.Scale ~= 1
				and y:IsA"TextLabel"				
and y.Text ~= "0"
			then
				for z, A in ipairs(w:GetChildren()) do
					if A:FindFirstChild"MemoryMatchGuiSlot"then
						m()

						
						return false
					end
				end
			end
		end
	end

	return true
end)
d.EnabledTasks.menus = true

return {
	Dialog = o,
	DoDialog = s,
}
end a.y=function()local c=a.cache.y if not c then c={c=b()}a.cache.y=c end return c.c end end do local function b()
const c = a.d()
const d = a.a()
.StarterGui
const e = a.y().Dialog

return function()	if
		not c.Cache()
		or type(debug.getupvalue(c.LocalPlanters, 1)) ~= "table"
		or not getconnections(e.ButtonOverlay.MouseButton1Click)[1].Function
	then
		d:SetCore("SendNotification", {
			Title = "Warning",
			Text = "Your executor is not supported.",
			Duration = 10,
		})
		return false
	end

	return true
end
end a.z=function()local c=a.cache.z if not c then c={c=b()}a.cache.z=c end return c.c end end do local function b()
const c = a.h().OnChange
const d = a.f()

c("copy_discord", function()
	const e = d.Notify	
e("Discord", "Copied the invite! (discord.gg/KevBAZ3SE9)")
	setclipboard"discord.gg/KevBAZ3SE9"
end)

return nil
end a.A=function()local c=a.cache.A if not c then c={c=b()}a.cache.A=c end return c.c end end do local function b()
const c = a.f()
const d= {}

const function e(f)
	const g = d[f]
	if g then
		pcall(task.cancel, g)
		d[f] = nil
	end
end

const function f(g, h)
	e(g)

	const i = coroutine.create(function()
		const i, j = pcall(function()
			h()
			return nil
		end)

		if d[g] == coroutine.running() then
			d[g] = nil
		end

		if not i then
			const k = c.Notify			
k(`Task Failed`, `{g}: {j}`, { Type = "error" })
		end
	end)

	d[g] = i
	task.spawn(i)
end

const function g(h)	
return d[h]
end

const function h()
	for i in d do
		e(i)
	end
end

return {
	Add = f,
	Get = g,
	Cancel = e,
	CancelAll = h,
}
end a.B=function()local c=a.cache.B if not c then c={c=b()}a.cache.B=c end return c.c end end do local function b()
const c = a.f()
const d = a.h().State
const e = c.Context

const f = a.a()
const g = f.UserInputService
const h = f.RunService.Heartbeat
const i = f.RunService.PreRender

const function j(k, l)	
if l.Jump then
		return true
	end

	const m = l:GetState()
	return m == Enum.HumanoidStateType.Freefall
		or m == Enum.HumanoidStateType.Landed
		or k:FindFirstChild"Glider"~= nil
end

const function k(l, m)	
const n, o = m.X - l.X, m.Z - l.Z
	return n * n + o * o
end

const function l(m)	
return m.Health == 0 or e.Cancelled == true
end

const function m()
	const n= {}
	for o, p in getconnections(g.JumpRequest) do
		table.insert(n, p)
		p:Disable()
	end

	
	c.Humanoid.Jump = true
	for o, p in n do p:Enable() end
end

const function n(o, p)	
const q = os.clock() + 4

	while not l(p) and os.clock() < q do
		if not j(o, p) then
			return true
		end

		h:Wait()
	end

	return false
end

const function o(p, q, r, s)	
const t, u = r.X, r.Z

	while not l(p) do
		const v = q.Position
		const w, x = t - v.X, u - v.Z

		if w * w + x * x < 16 or s <= 0 then
			return true
		end

		p:Move(Vector3.new(w, 0, x).Unit, false)
		s -= i:Wait()
	end

	return false
end

const function p(
	q,
	r,
	s,
	t,
	u,
	v,
	w,
	x
)	
if d.movement_method == "Tween" then
		const y = math.max(tonumber(d.tween_speed) or 50, 1)
		while not l(q) and not (x and e.Cancelled2) do
			const z = r.Position
			const A = Vector3.new(s.X - z.X, if u then s.Y - z.Y else 0, s.Z - z.Z)
			if A.Magnitude < t then
				return true
			end
			const B = i:Wait()
			const C = math.min(y * B, A.Magnitude)
			r.CFrame = CFrame.new(z + A.Unit * C) * (r.CFrame - r.Position)
			r.AssemblyLinearVelocity = Vector3.zero
		end
		return false
	end

	const y = tonumber(d.move_speed)
	if y and y > 0 then
		q.WalkSpeed = y
	end

	const z = t * t
	const A = not w and not x
	const B, C, D = s.X, s.Y, s.Z
	local E, F = 0, 0
	local G = r.Position
	local H = G

	while not l(q) and not (x and e.Cancelled2) do
		const I, J = B - H.X, D - H.Z
		const K = if u then C - H.Y else 0
		const L = I * I + J * J

		if L + K * K < z then
			return true
		end

		if v and w and w > H.Y + 2 then
			if L > k(H, v) then
				return true
			end
		end

		if (A and E >= 6) or F > 0.1 or L == 0 then
			break
		end

		q:Move(Vector3.new(I, 0, J).Unit, false)
		const M = i:Wait()
		E += M

		H = r.Position
		if E > 0.2 and (H - G).Magnitude < 0.1 then
			F += M
			if not A and F > 0.1 then
				break
			end
		else
			G = H
			F = 0
		end
	end

	return false
end

return {
	InAir = j,
	HorizontalDistanceSquared = k,
	Stopped = l,
	Jump = m,
	WaitUntilLanded = n,

	MoveTowardFor = o,
	WalkTo = p,
}
end a.C=function()local c=a.cache.C if not c then c={c=b()}a.cache.C=c end return c.c end end do local function b()
const c = a.f()
const d = a.C().Stopped

const e = a.a()
const f = e.UserInputService
const g = e.RunService.Heartbeat
const h = e.LocalPlayer

const function i()	
return f.MouseBehavior == Enum.MouseBehavior.LockCenter
end

const function j()	
const k = h.PlayerGui
	
	

	for l, m in { "ShiftLockButton", "BottomLeftControl" } do
		const n = k:FindFirstChild(m)

		if n then
			
			const o = n:FindFirstChild"ShiftLockButton"			
if o and o:IsA"GuiButton"then return o end
		end
	end

	return nil
end

const function k(l)	
if l == i() then
		return true
	end

	const m = c.Humanoid
	local n = j()

	if not n then
		UserSettings().GameSettings.ControlMode = Enum.ControlMode.MouseLockSwitch
		const o = os.clock() + 1

		while not n and os.clock() < o and g:Wait() do
			if d(m) then
				return false
			end

			n = j()
		end
	end

	if n then
		firesignal(n.MouseButton1Click)
	end

	return false
end

return {
	ShiftLock = k,
}
end a.D=function()local c=a.cache.D if not c then c={c=b()}a.cache.D=c end return c.c end end do local function b()
const c = a.i().Find

return function(d, e, f, g)	
if e.Field then
		return e.Field
	end

	const h = c(d)

	if not h then

		


f[g] = nil
	end

	e.Field = h
	return h
end
end a.E=function()local c=a.cache.E if not c then c={c=b()}a.cache.E=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = a.h().State

const f = a.B()
const g = a.a()
.RunService

const h = a.D().ShiftLock
const i = a.d()
.GetBuffInfo
const j = a.E()

const k = a.v().Items
const l = k.Bubble
const m = k.Balloon
const n = k.Bloom
const o = k.Flame

const function p()
	while g.Heartbeat:Wait() do
		if d.Status == "farm" then
			const q = d.FieldName
			const r = d.FieldPosition

			if not q or not r then
				continue
			end

			const s = d.Root
			const t = s.Position
			local u, v

			const w = e.face_bubbles
			const x = e.face_gbubbles

			if w or x then
				for y, z in l do
					if not w and not z.Gold then
						continue
					end

					const A = z.Position

					if j(A, z, l, y) ~= q then
						continue
					end

					const B = A.X - t.X
					const C = A.Z - t.Z
					const D = B * B + C * C

					if D > 36 and not (v and D <= v) then
						u = A
						v = D
					end
				end
			end

			const y = e.face_balloons
			const z = e.face_gballoons

			if (y or z) and i"Tidal Surge"then
				for A, B in m do
					if not y and B.Body.BrickColor.Name ~= "Gold" then
						continue
					end

					const C = B.Body.Position

					if j(C, B, m, A) ~= q then
						continue
					end

					const D = C.X - t.X
					const E = C.Z - t.Z
					const F = D * D + E * E

					if F > 25 and not (v and F <= v) then
						u = C
						v = F
					end
				end
			end

			if e.face_blooms then
				for A, B in n do
					const C = B.Position

					if j(C, B, n, A) ~= q then
						continue
					end

					const D = C.X - t.X
					const E = C.Z - t.Z
					const F = D * D + E * E

					if F > 36 and not (v and F <= v) then
						u = C
						v = F
					end
				end
			end

			if e.face_fires then
				if e.face_refresh then
					local A = false
					local B

					for C, D in o do
						if not D.Active or D.Dark or j(C, D, o, C) ~= q then
							continue
						end

						const E = D.End - os.clock()
						const F = C.X - t.X
						const G = C.Z - t.Z
						const H = F * F + G * G

						if E > 3 and H < 900 then
							A = true
						end

						if H > 25 then
							if
								E < 3
								and H < 900								and (not v or not B or H < v)
							then
								B = true
								u = C
								v = H
							elseif not v or not B and H < v then
								B = nil
								u = C
								v = H
							end
						end
					end

					if u and B then
						d.StopDig = nil
					else
						d.StopDig = A
					end
				else
					for A, B in o do
						if not B.Active or B.Dark or j(A, B, o, A) ~= q then
							continue
						end

						const C = A.X - t.X
						const D = A.Z - t.Z
						const E = C * C + D * D

						if E > 25 and not (v and E <= v) then
							u = A
							v = E
						end
					end
				end
			end

			if not u and e.face_center then
				const A = r.X - t.X
				const B = r.Z - t.Z
				const C = A * A + B * B

				if C > 36 then
					u = r
				end
			end

			if e.face_method == "BodyGyro" then
				local A = d.Gyro
				if not A or not A.Parent then
					A = Instance.new"BodyGyro"					d.Gyro = A

					A.D = 0
					A.P = 5000
					A.Parent = s
				end

				
if u then
					A.MaxTorque = Vector3.new(0, math.huge, 0)
					A.CFrame = CFrame.new(t, u)
				else
					A.MaxTorque = Vector3.new(0, 0, 0)
				end
			elseif u then
				h(true)
				const A = workspace.CurrentCamera

				A.CFrame = CFrame.lookAt(
					A.CFrame.Position,
					Vector3.new(u.X, A.CFrame.Position.Y - 30, u.Z)
				)
			end
		else
			const q = d.Gyro

			if q then
				q:Destroy()
				d.Gyro = nil
			else
				d.StopDig = nil
				h(false)
			end
		end
	end
end

return function(q)
	if q and not f.Get"face"then
		f.Add("face", p)
	elseif
		not q
		and not e.face_balloons
		and not e.face_blooms
		and not e.face_bubbles
		and not e.face_center
		and not e.face_fires
		and not e.face_gballoons
		and not e.face_gbubbles
	then
		f.Cancel"face"		
h(false)

		d.StopDig = false
		const r = d.Gyro

		if r then
			r:Destroy()
			d.Gyro = nil
		end
	end
end
end a.F=function()local c=a.cache.F if not c then c={c=b()}a.cache.F=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = a.h().State

const f = a.e()
const g = a.a()
.LocalPlayer.Name

const h = a.v().Items
const i = h.Balloon

const function j(k)
	
	const l = k:WaitForChild("PlayerName", 2)
	if not l or not l:IsA"StringValue"or l.Value ~= g or not d.Active then return end

	const m = k:WaitForChild("BalloonBody", 2)
	if not m or not m:IsA"Part"or not d.Active then return end
	

	i[k] = {
		Body = m,
	}
end

const function k(l)
	i[l] = nil
end

return function(l)
	if l and not f.Get"balloons1"then
		const m = workspace.Balloons:FindFirstChild"FieldBalloons"
		if m then
			f.Add("balloons1", m.ChildAdded:Connect(j))
			f.Add("balloons2", m.ChildRemoved:Connect(k))
		end
	elseif
		not l
		and not e.balloons
		and not e.face_balloons
		and not e.face_gballoons
		and not e.hide_balloons
	then
		f.Disconnect"balloons1"		
f.Disconnect"balloons2"	
end
end
end a.G=function()local c=a.cache.G if not c then c={c=b()}a.cache.G=c end return c.c end end do local function b()a.b()

const d = a.g()
const e = a.h().State

const f = a.v()
const g = f.List
const h = f.Items.Bloom

const i = a.d()
.Events
const j = getconnections(i.PoppablePlant_Spawn.OnClientEvent)[1].Function
const k = getconnections(i.PoppablePlant_Update.OnClientEvent)[1].Function
const l = getconnections(i.PoppablePlant_Remove.OnClientEvent)[1].Function

local m local n
local o

const function p(q, ...)	
const r = e.blooms or e.quest_near_blooms

	if r or e.face_blooms then
		h[q.ID] = {
			Position = q.Position,
		}

		if r then
			d.EnabledTasks.blooms = true
			d.CancelTask2"blooms"		
end
	end

	if not e.hide_blooms then
		return m(q, ...)
	end
end

const function q(...)	
if not e.hide_blooms then
		return n(...)
	end
end

const function r(s, ...)	
h[s] = nil
	return o(s, ...)
end

return function(s)
	if j and k and l then
		const t = isfunctionhooked(j)

		if not s and not e.face_blooms then
			if t then
				for u, v in { j, k, l } do
					restorefunction(v)
					g[v] = nil
				end
			end

			table.clear(h)
		elseif not t then
			m = hookfunction(j, newcclosure(p))
			g[j] = true

			n = hookfunction(k, newcclosure(q))
			g[k] = true

			o = hookfunction(l, newcclosure(r))
			g[l] = true
		end
	end
end
end a.H=function()local c=a.cache.H if not c then c={c=b()}a.cache.H=c end return c.c end end do local function b()a.b()


const d = a.h()
const e = d.OnChange
const f = d.State

const g = a.f()
const h = g.Context

const i = a.g()
const j = i.EnabledTasks

const k = a.F()
const l = a.G()
const m = a.H()

do 
	e("field", function(n)
		const o = g.Task1

		if n and o and o.Name == "setfield" then
			h.Cancelled = true
		end
	end)

	do 
		const n = function(n)
			l(n)
			k(n)
		end

		for o, p in { "face_balloons", "face_gballoons" } do
			e(p, n)
		end

		for o, p in { "face_bubbles", "face_gbubbles", "face_center", "face_fires" } do
			e(p, k)
		end

		e("face_blooms", function(o)
			m(o)
			k(o)
		end)
	end
end

do 
	const n = {
		"fuzzbombs",
		"combo",
		"coconuts",
		"showers",
	}

	for o, p in n do
		e(p, function(q)
			if not q then
				j[p] = nil
			end
		end)
	end

	const o = function(o)
		if not f.bubbles and not f.pop_star then
			j.bubbles = nil
		end
	end

	e("bubbles", o)
	e("pop_star", o)
end

return true
end a.I=function()local c=a.cache.I if not c then c={c=b()}a.cache.I=c end return c.c end end do local function b()
return true
end a.J=function()local c=a.cache.J if not c then c={c=b()}a.cache.J=c end return c.c end end do local function b()
return true
end a.K=function()local c=a.cache.K if not c then c={c=b()}a.cache.K=c end return c.c end end do local function b()
const c = a.h()



const d = {
	Blue = {
		comforting = { true, 1, 24 },
		refreshing = { true, 2, 16 },
		satisfying = { true, 3, 8 },
		motivating = { false, 4, 16 },
		invigorating = { false, 5, 16 },
	},
	Red = {
		motivating = { true, 1, 24 },
		invigorating = { true, 2, 16 },
		refreshing = { true, 3, 8 },
		comforting = { false, 4, 16 },
		satisfying = { false, 5, 16 },
	},
	White = {
		satisfying = { true, 1, 24 },
		refreshing = { true, 2, 16 },
		invigorating = { true, 3, 8 },
		comforting = { false, 4, 16 },
		motivating = { false, 5, 16 },
	},
}

const e = {
	["Plastic Planter"] = true,
	["Candy Planter"] = true,
	["Red Clay Planter"] = true,
	["Blue Clay Planter"] = true,
	["Tacky Planter"] = true,
	["Pesticide Planter"] = true,
	["Petal Planter"] = true,
	["Heat-Treated Planter"] = true,
	["Hydroponic Planter"] = true,
	["The Planter Of Plenty"] = true,
}

const function f(g)
	local h = g and d[g]
	if not h then
		return 
	end

	for i, j in h do
		c.Set(`planters_nectar_{i}`, j[1], true)
		c.Set(`planters_nectar_{i}_p`, j[2], true)
		c.Set(`planters_nectar_{i}_min`, j[3], true)
	end
	c.Set("planters_nectar_allowed_planters", table.clone(e), true)
	c.Set("planters_nectar_fields_bl", {}, true)
	c.SaveConfig()
	print(`[Planters] Applied {g} nectar preset`)
end

c.OnChange("planters_nectar_preset", function(g)
	f(g )
end)



task.delay(2, function()
	f(c.State.planters_nectar_preset)
end)

return true
end a.L=function()local c=a.cache.L if not c then c={c=b()}a.cache.L=c end return c.c end end do local function b()
return true
end a.M=function()local c=a.cache.M if not c then c={c=b()}a.cache.M=c end return c.c end end do local function b()
return true
end a.N=function()local c=a.cache.N if not c then c={c=b()}a.cache.N=c end return c.c end end do local function b()
return true
end a.O=function()local c=a.cache.O if not c then c={c=b()}a.cache.O=c end return c.c end end do local function b()
const c = "https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4731371541"
const d = "rbxassetid://10734950309"
const e = "rbxassetid://10709812485"

local f = Color3.fromRGB(41, 74, 122)
const g = f

const h = Color3.fromRGB(21, 22, 23)
const i = Color3.fromRGB(27, 27, 29)
const j = Color3.fromRGB(30, 30, 30)
const k = Color3.fromRGB(33, 33, 33)
const l = Color3.fromRGB(42, 42, 42)
const m = Color3.fromRGB(52, 53, 56)
const n = Color3.fromRGB(65, 67, 71)

const function o(p, q)
	const r = Instance.new"UICorner"	
r.CornerRadius = UDim.new(0, q)
	r.Parent = p
	return r
end

const function p(q, r)
	const s = Instance.new"UIListLayout"	
s.SortOrder = Enum.SortOrder.LayoutOrder
	s.Padding = UDim.new(0, r)
	s.Parent = q
	return s
end










const function q(r, s)
	const t = Instance.new"UIPadding"	
if s.Top then    t.PaddingTop = UDim.new(0, s.Top) end
	if s.Bottom then t.PaddingBottom = UDim.new(0, s.Bottom) end
	if s.Left then   t.PaddingLeft = UDim.new(0, s.Left) end
	if s.Right then  t.PaddingRight = UDim.new(0, s.Right) end
	t.Parent = r
	return t
end


const function r(s, t)	
return UDim2.fromOffset(
		math.max(8, (s.X - t.X) / 2),
		math.max(8, (s.Y - t.Y) / 2)
	)
end

const s

= setmetatable({}, { __mode = "k" })

const function t(u)
	u.BackgroundColor3 = f
	s[u] = true

	u.Destroying:Once(function()
		s[u] = nil
	end)
end

const function u(v)
	if v ~= f then
		f = v

		for w in s do
			w.BackgroundColor3 = v
		end
	end
end

return {
	Indicator = c,
	SettingsIcon = d,
	IndentIcon = e,

	OriginalColor = g,
	BackgroundColor = h,
	ModalBackgroundColor = i,
	TabsBackColor = j,
	ModalTabsBackColor = k,
	FolderColor = l,
	ObjectColor = m,
	ObjectLightColor = n,

	MainColor = function()
		return f
	end,

	SetMainColor = u,
	BindMainColor = t,

	AddCorner = o,
	AddListLayout = p,
	AddPadding = q,
	CenteredPosition = r,

	Tween08 = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Tween10 = TweenInfo.new(0.10, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Tween12 = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Tween16 = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	LayoutTween = TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
}
end a.P=function()local c=a.cache.P if not c then c={c=b()}a.cache.P=c end return c.c end end do local function b()
const c = a.f()
const d = a.g()
const e = a.h().State
const f = a.i()

const g



= {}

d.Add("follow", function(h)
	if not g.Field or not g.Following then
		const i = workspace:FindFirstChild(e.follow)
		const j = if i then i:FindFirstChild"HumanoidRootPart"else nil
		const k = if j and j:IsA"BasePart"then f.Find(j.Position) else nil

		if k and k ~= g.Field and not e.follow_fields_bl[k] then
			g.Field = k
		end
	end

	const i = g.Field
	if i then
		if not e.follow_sprinkler_only or c.SprinklersField ~= i then
			if i ~= c.FieldName then
				f.Set(i, true)
			end

			const j = c.Console			
j.Status(true, "Following player in", i)

			return "farm"
		elseif e.follow_sprinkler_only then
			h.IgnoreSprinklers = true
		end
	end

	return true
end)

return g
end a.Q=function()local c=a.cache.Q if not c then c={c=b()}a.cache.Q=c end return c.c end end do local function b()
const function c(d, e)	
if d == "rewrite.lua" or d == "hivehub.lua" then
		return `https://raw.githubusercontent.com/Chris12089/atlasbss/main/{d}`
	elseif e == "dashboard" then
		return `https://gumtune.net/{d}`
	elseif e == "dashboard_api" then
		return `https://api.gumtune.net/{d}`
	elseif e == "dashboard_websocket" then
		return `wss://api.gumtune.net/websocket/{d}`
	elseif e == "websocket" then
		return `ws://88.99.190.15:8080/{d}`
	else
		return `https://chris12089.github.io/atlas/{d}`
	end
end

const d = request or http_request
const e = a.f()

const function f(g, h)	
if not e.Active then
		return nil, nil
	end

	const i, j = pcall(d, g)
	if not i or not j then
		const k = e.Console		
k.Error(h, j)
		return nil, nil
	end

	if not j.Success or (j.StatusCode ~= 200 and j.StatusCode ~= 204) then
		const k = e.Console		
k.Error(h, j.StatusCode)

		
		const l= if j.Headers then j.Headers["Content-Type"] else nil

		if not l or not l:find("text/html", 1, true) then
			warn(j.Body or j.StatusMessage)
		end

		return nil, nil
	end

	return j.Body, j.StatusCode
end

return {
	GetUrl = c,
	Req = f,
}
end a.R=function()local c=a.cache.R if not c then c={c=b()}a.cache.R=c end return c.c end end do local function b()
const c = a.h().State
const d = a.Q()

const e = a.B()
const f = a.i().FieldNames

const g = a.R()
const h = g.Req
const i = g.GetUrl

const j = a.f()
const k = j.Context

const l = a.a()
const m = l.Players
const n = l.LocalPlayer
const o = l.HttpService

local p
local q

const function r()
	const s = os.clock()
	const t, u = pcall(WebSocket.connect, i(tostring(n.UserId), "websocket"))

	if not j.Active then
		return false
	end

	const v = j.Console	
if t then
		v.Log("Connected to websocket in", math.floor((os.clock() - s) * 100) / 100, "seconds")
		q = u
	else
		v.Error("Failed to connect to websocket:", u)
		task.wait(15)

		r()
		return false
	end

	q.OnMessage:Connect(function(w)
		
		if not j.Active then return end
		const x = string.sub(w, 1, 1)

		if x == "{" then

			


const y, z = pcall(o.JSONDecode, o, w)
			if not y or not z.type then
				return
			end

			if z.type == "farm_field" then
				d.Following = true

				const A = j.Task1
				if A and A.Name == "setfield" then
					k.Cancelled = true
				end

				if f[z.field] and c.follow_fields_bl[z.field] then
					d.Field = z.field
				end
			elseif z.type == "follow_stop" then
				d.Following = nil
			elseif z.type == "followed" then
				d.Followed = z.value
			elseif z.type == "planter_times" then
				
			end

			if q then
				q:Send(o:JSONEncode{
					_id = z._id,
					type = "ack",
				})
			end
		elseif x == "g" then
			const y = o:JSONEncode{
				username = "Atlas BSS",
				avatar_url = i"icon.png",
				embeds = {
					{
						author = {
							name = `{if string.sub(w, 2, 2) == "t" then "Webhook Test" else "Atlas BSS"} - {identifyexecutor()}`,
							icon_url = i"icon.png",
						},
						image = {
							url = "attachment://image.png",
						},
					},
				},
			}
			
const z = '--boundary\nContent-Disposition: form-data; name="payload_json"\n\n'
				.. y
				.. "\n"
				.. '--boundary\nContent-Disposition: form-data; name="file[0]"; filename="image.png"\n'
				.. "Content-Type: image/png\n\n"
				.. string.sub(w, 3)
				.. "\n--boundary--"

			h({
				Method = "POST",
				Url = c.webhook_graph_url,
				Headers = { ["Content-Type"] = "multipart/form-data; boundary=boundary" },
				Body = z,
			}, "Failed to send graph:")
		end
	end)

	q.OnClose:Connect(function()
		
		q = nil
		if not j.Active then return end
		v.Warn"Connection to websocket closed"		

		
d.Field = nil
		d.Following = nil
		d.Followed = nil

		const w = j.Task1
		if w and w.Name == "setfield" then
			k.Cancelled = true
		end

		if p then
			p = nil
			return
		end

		task.wait(15)
		r()
	end)

	const w = c.follow
	const x = if w ~= "None" then m:FindFirstChild(w) else nil

	const y = o:JSONEncode{
		type = "follow",
		data = if w ~= "None" and x and x:IsA"Player"then x.UserId else nil,
	}
	




q:Send(y)
	return true
end

const function s()
	if q then
		p = true
		q:Close()
		q = nil
	end
end

return function(t)
	if not t then
		e.Cancel"websocket"		
s()
		return
	end

	s()
	e.Cancel"websocket"	
e.Add("websocket", r)
end
end a.S=function()local c=a.cache.S if not c then c={c=b()}a.cache.S=c end return c.c end end do local function b()
const c = a.P()
const d = a.h().OnChange
const e = a.S()

d("enable_websocket", function(f)
	if type(f) == "boolean" then
		e(f)
	end
end)

d("color", function(f)
	if type(f) == "string" then
		c.SetMainColor(Color3.fromHex(f))
	end
end)

d("language", function(f)
	if type(f) == "string" then
		const g, h = pcall(function()
			if type(writefile) ~= "function" or type(readfile) ~= "function" or type(isfile) ~= "function" then
				error"executor file API unavailable (writefile/readfile/isfile)"			
end
			if type(isfolder) == "function" and not isfolder"atlas"then makefolder"atlas"end
			writefile("atlas/_language.txt", f)
			if not isfile"atlas/_language.txt"or readfile"atlas/_language.txt"~= f then
				error"write verification failed for atlas/_language.txt"			
end
		end)
		if g then
			print("[T-Roblox Group Ver1.3] Language set to", f, "- re-execute to apply")
		else
			warn("[Config] failed to save language:", h)
		end
	end
end)

return true
end a.T=function()local c=a.cache.T if not c then c={c=b()}a.cache.T=c end return c.c end end do local function b()
const c = a.f()
const d = a.h()

const e = a.a()
const f = e.LocalPlayer
const g = e.HttpService

const h = "default"
const i = "atlas/_autoload.json"
const j = tostring(f.UserId)

const k = type(isfile) == "function" and type(readfile) == "function" and type(writefile) == "function"
if not k then
	warn"[Config] executor file API unavailable (isfile/readfile/writefile); settings cannot persist"
end


if k and not isfile(`atlas/{h}.json`) then
	const l, m = d.WriteConfig(h, "{}")
	if not l then warn(`Failed to create default config: {m}`) end
end


local l= {}

if k and isfile(i) then
	const m, n = pcall(readfile, i)

	if m then
		const o, p = pcall(g.JSONDecode, g, n)
		if o and type(p) == "table" then
			for q, r in p do
				if type(q) == "string" and q ~= "" and type(r) == "table" then
					const s, t = r[1], r[2]
					if type(s) == "string" and s ~= "" and type(t) == "string" and t ~= "" then
						l[q] = { s, t }
					end
				end
			end
		end
	end
end

const m = l[j]
const n = l[f.Name]

const function o(p)	
const q = g:JSONEncode(p)
	const r, s = pcall(function()
		if not k then error"executor file API unavailable"end
		if type(isfolder) == "function" and not isfolder"atlas"then makefolder"atlas"end
		writefile(i, q)
		if not isfile(i) or readfile(i) ~= q then
			error("write verification failed for " .. i)
		end
	end)

	return r, if r then nil else tostring(s)
end

if not m or m[2] ~= f.Name or n then
	const p = m or n

	l[j] = {
		if p then p[1] else h,
		f.Name,
	}

	if n then
		l[f.Name] = nil
	end

	
	const q, r = o(l)
	if not q then warn(`Failed to save autoload map: {r}`) end
end

const function p()	
const q = {}
	for r, s in l do
		table.insert(q, s[2])
	end
	return q
end

const function q(r)	
const s, t = o(r)
	if s then
		l = r
	end
	return s, t
end

const function r(s, t)	
const u = table.clone(l)
	u[s] = t
	return q(u)
end

const function s(t)	
if t == "" then
		return false, "Username cannot be empty"
	elseif t == f.Name then
		return false, "Cannot add your own username"
	elseif l[t] then
		return false, "Username already added"
	else
		for u, v in l do
			if v[2] == t then
				return false, "Username already added"
			end
		end
	end

	
	const u = c.SelectedConfig
	const v, w = r(t, { u, t })
	if not v then return false, w end
	

	c.SelectedProfile = {
		UserId = nil,
		Username = t,
		Autoload = u,
	}

	return true, nil
end

const function t()	
const u = c.SelectedProfile
	const v = u.UserId or u.Username

	if v == j then
		return false, "Cannot delete your own autoload profile"
	end

	
	const w, x = r(v, nil)
	if not w then return false, x end
	

	const y = l[j]
	c.SelectedProfile = {
		UserId = j,
		Username = f.Name,
		Autoload = if y then y[1] else c.ActiveConfig,
	}

	return true, nil
end

const function u(v)	
for w, x in l do
		if x[2] == v then
			c.SelectedProfile = {
				UserId = w,
				Username = v,
				Autoload = x[1],
			}
			return true, nil
		end
	end

	return false, `Autoload not found for {v}`
end

const function v()	
const w = c.SelectedConfig
	const x = c.SelectedProfile
	const y = x.UserId or x.Username

	
	const z, A = r(y, { w, x.Username })
	if not z then return false, A end
	

	x.Autoload = w
	return true, nil
end

const function w(x)	
const y = l[j]
	if y and y[1] == x and y[2] == f.Name then
		return true, nil
	end
	const z, A = r(j, { x, f.Name })
	if z then
		c.SelectedProfile = { UserId = j, Username = f.Name, Autoload = x }
		print(`[Config] autoload profile set to "{x}"`)
	else
		warn(`[Config] failed to set autoload profile to "{x}": {A}`)
	end
	return z, A
end

const function x(y)
	
	const z = l[j]
	if not z then return end
	

	const A = z[1]
	const B, C = y(A)
	if B then
		c.SelectedProfile.Autoload = A
		c.SelectedConfig = A
		return
	else
		warn(`Failed to load autoload config: {C}`)
	end

	
	const D, E = y(h)
	if not D then warn(`Failed to load default config: {E}`) end
end

const function y(z, A)	
const B = l
	local C
	
for D, E in B do
		if E and E[1] == z then
			const F = C or table.clone(B)
			F[D] = { A, E[2] }
			C = F
		end
	end

	if C then
		if not k or not isfile(`atlas/{A}.json`) then
			return false, "Cannot redirect to a missing config"
		end

		
		const D, E = q(C)
		if not D then return false, E end
	end

	const D = c.SelectedProfile
	const E, F = pcall(delfile, `atlas/{z}.json`)

	if not E and C then
		const G, H = q(B)
		if not G then
			if D.Autoload == z then
				D.Autoload = A
			end

			return false, `{F}\n{H}`
		end
	elseif E and C and D.Autoload == z then
		D.Autoload = A
	end

	return E, if E then nil else `Failed to delete config file: {F}`
end

return {
	GetMap = p,
	Add = s,
	Delete = t,

	Select = u,
	Set = v,
	SetOwn = w,

	LoadPlayerConfig = x,
	Redirect = y,
}
end a.U=function()local c=a.cache.U if not c then c={c=b()}a.cache.U=c end return c.c end end do local function b()
const c = a.f()
const d = a.h()

const e = a.U()
const f = a.i().FieldNames
const g = a.a()
.HttpService

const h = d.Values
const i = d.Defaults
const j = d.Registered
const k = d.Sliders

const l = d.WriteConfig
const m = "default"

const function n()	if not isfolder"atlas"then
		return { m }
	end

	
	const o, p = pcall(listfiles, "atlas")
	if not o or type(p) ~= "table" then return { m } end
	

	const q = {}
	for r, s in p do
		const t = s:match"([^/\\]+)%.json$"		
if t and t:sub(1, 1) ~= "_" then
			table.insert(q, t)
		end
	end

	if #q == 0 then
		table.insert(q, m)
	end

	return q
end

const function o(p)	
if p:sub(1, 1) == "_" then
		return false, "Config name cannot start with an underscore"
	elseif p:match"[/\\]"then
		return false, "Config name cannot contain slashes"
	elseif p:match"%.json$"then
		return false, "Config name cannot end with .json"
	elseif p == "" then
		return false, "Config name cannot be empty"
	end

	return true, nil
end

const function p(q)	
if isfile(`atlas/{q}.json`) then
		return false, "Config already exists"
	end

	
	const r, s = o(q)
	if not r then return false, s end

	const t, u = l(q, "{}")
	if not t then return false, u end

	c.SelectedConfig = q
	return true, nil
end

const function q(r)	
if r == c.ActiveConfig then
		return false, "Cannot delete the active config"
	end

	
	const s = `atlas/{r}.json`
	if not isfile(s) then return false, "Config file not found" end

	const t, u = e.Redirect(r, c.ActiveConfig)
	if not t then return false, u end

	c.SelectedConfig = c.ActiveConfig
	return true, nil
end

const function r(s, t)	
	
const u = `atlas/{s}.json`
	if not isfile(u) then return nil, "Config file not found" end
	

	if t then
		
		const v, w = d.SaveConfig(true)
		if not v then return nil, w end
	end

	
	const v, w = pcall(readfile, u)
	if not v then return nil, `Failed to read config file: {w}` end
	

	return w, nil
end

const function s(t, u)	
const v, w = r(t, t == c.ActiveConfig)

	if v == nil then
		return false, w
	end

	return l(u, v)
end

const function t(u)	
local v = `{u}_copy`
	while isfile(`atlas/{v}.json`) do
		v = `{v}_copy`
	end

	
	const w, x = s(u, v)
	if not w then return false, x end

	c.SelectedConfig = v
	return true, nil
end

const function u(v, w)	
if isfile(`atlas/{w}.json`) then
		return false, "Config already exists"
	end

	
	const x, y = o(w)
	if not x then return false, y end

	const z, A = s(v, w)
	if not z then return false, A end

	const B, C = e.Redirect(v, w)
	if not B then return false, C end

	if c.ActiveConfig == v then
		c.ActiveConfig = w
	end

	c.SelectedConfig = w
	return true, nil
end

const function v(w)	
if not isfile(`atlas/{w}.json`) then
		return false, "Config file not found"
	end

	const x, y = l(w)
	if x then
		
		
		c.ActiveConfig = w
		c.SelectedConfig = w
		e.SetOwn(w)
		print(`[Config] saved profile "{w}" (atlas/{w}.json)`)
	end
	return x, y
end



const function w(x, y)	
	
const z, A = pcall(g.JSONDecode, g, x)
	if not z or type(A) ~= "table" then return false, `Failed to decode JSON: {A}` end
	

	if y then
		c.ActiveConfig = y
	end
	d.PreserveUnknown(A)

	const B





= {}

	for C in j do
		const D = i[C]
		const E = h[C]
		const F= A[C]
		local G = D

		if type(F) == "table" and type(D) == "table" then
			const H= {}

			for I, J in F do
				if type(I) == "string" and J == true then
					H[I] = true
				end
			end

			G = H
		elseif type(F) == "number" and type(D) == "number" and F == F then
			const H = k[C]
			if H then
				const I = if H.Options then H.Options.Step else nil
				G = d.GetSliderValue(F, H.Min, H.Max, I)
			else
				G = F
			end
		elseif type(F) == "string" and type(D) == "string" then
			if C == "field1" or C == "field2" or C == "field3" then
				if f[F] then
					G = F
				end
			elseif C ~= "color" or pcall(Color3.fromHex, F) then
				G = F
			end
		elseif type(F) == "boolean" and type(D) == "boolean" then
			G = F
		elseif D == nil and (type(F) == "boolean" or type(F) == "number" or type(F) == "string") then
			G = F
		elseif D == nil and type(F) == "table" then
			const H= {}
			for I, J in F do
				if type(I) == "string" and J == true then
					H[I] = true
				end
			end
			G = H
		end

		if G == nil and E ~= nil then
			d.Values[C] = nil
			const H = d.GetUpdateEvent(C)
			if H then H("" ) end
			table.insert(B, { Id = C, Value = G , Old = E })
		elseif G ~= nil and d.Set(C, G, true) then
			table.insert(B, {
				Id = C,
				Value = G,
				Old = E,
			})
		end
	end

	for C, D in B do
		task.spawn(d.RunAction, D.Id, D.Value, D.Old)
	end

	if not y then
		return d.SaveConfig(true, true)
	end

	return true, nil
end

const function x(y)	
const z, A = r(y, true)

	if z == nil then
		warn(`[Config] failed to load profile "{y}" (atlas/{y}.json): {A}`)
		return false, A
	end

	const B, C = w(z, y)
	if B then
		e.SetOwn(y)
		print(`[Config] loaded profile "{y}" (atlas/{y}.json)`)
	else
		warn(`[Config] failed to load profile "{y}" (atlas/{y}.json): {C}`)
	end
	return B, C
end

return {
	ListConfigs = n,
	CreateConfig = p,
	DeleteConfig = q,

	DuplicateConfig = t,
	RenameConfig = u,

	SaveToConfig = v,
	ImportJSON = w,
	LoadConfig = x,
}
end a.V=function()local c=a.cache.V if not c then c={c=b()}a.cache.V=c end return c.c end end do local function b()
const c = a.f()
const d = a.h()
const e = d.GetUpdateEvent
const f = d.OnChange

const g = a.U()
const h = a.V()

const function i()
	d.Set("config_select", c.SelectedConfig, true)
	d.Set("profile_select", c.SelectedProfile.Username, true)

	const j = e"config_loaded"	
const k = e"profile_current"
	
if j and k then
		j(`Loaded config: {c.ActiveConfig}`)
		k(`Autoload profile: {c.SelectedProfile.Autoload}`)
	end
end







const function j(k, l, m, n)
	const o = c.Notify	
if not l then
		o("Error", m or "Config action failed", { Type = "error" })
		return
	end

	if n then
		const p = n.CloseDropdown
		if p then
			const q = d.Events[p]
			const r = if q then q.DropdownClose else nil

			if r then
				r()
			end
		end

		const q = n.Message
		if q then
			o(k, if type(q) == "string" then q else q(), {
				Type = "success",
			})
		end
	end

	if not (n and n.SkipRefresh) then
		i()
	end
end

const function k(l, m, n, o)
	f(l, function()
		const p, q = n()
		j(m, p, q, o)
	end)
end

const function l(
	m,
	n,
	o,
	p
)
	f(m, function(q)
		if type(q) == "string" then
			const r, s = o(q)
			j(n, r, s, p)
		end
	end)
end

f("config_select", function(m)
	if type(m) == "string" then
		c.SelectedConfig = m
		i()
	end
end)

k("config_load", "Config Loaded", function()
	return h.LoadConfig(c.SelectedConfig)
end, {
	Message = function()
		return `Loaded config: {c.ActiveConfig}`
	end,
})

k("config_duplicate", "Config Duplicated", function()
	return h.DuplicateConfig(c.SelectedConfig)
end, { CloseDropdown = "config_select" })

k("config_save", "Config Saved", function()
	return h.SaveToConfig(c.SelectedConfig)
end, {
	Message = function()
		return `Saved to config: {c.SelectedConfig}`
	end,
})

k("config_delete", "Config Deleted", function()
	return h.DeleteConfig(c.SelectedConfig)
end, { Message = "Deleted config", CloseDropdown = "config_select" })

l("config_create", "Config Created", h.CreateConfig, { CloseDropdown = "config_select" })

l("config_rename", "Config Renamed", function(m)
	return h.RenameConfig(c.SelectedConfig, m)
end, { CloseDropdown = "config_select" })

k("config_export", "Config Exported", function()
	setclipboard(d.Export())
	return true, nil
end, { Message = "Copied config to clipboard", SkipRefresh = true })

l("config_import", "Config Imported", function(m)
	return h.ImportJSON(m)
end, {
	Message = "Imported config from JSON",
	SkipRefresh = true,
})

l("profile_select", "Profile Selected", g.Select)
l("profile_add", "Profile Added", g.Add, { CloseDropdown = "profile_select" })
k("profile_set", "Profile Set", g.Set, { Message = "Set config for profile" })

k(
	"profile_delete",
	"Profile Deleted",
	g.Delete,
	{ Message = "Deleted autoload profile", CloseDropdown = "profile_select" }
)

return i
end a.W=function()local c=a.cache.W if not c then c={c=b()}a.cache.W=c end return c.c end end do local function b()

const c = a.d()
const d = a.f()
const e = { "Wax","Roof","Nectar","Crawlers","Connoisseur","Bopmaster","38217","BeesBuzz123","FOURtunate","15MMembers","ClubBean","ThreeBeeVee","GumdropsForScience" }
const function f(g)
	local h = c.Cache()
	for i, j in ipairs(h.Codes or {}) do
		if string.lower(tostring(j)) == string.lower(g) then
			if d.Notify then d.Notify("Codes", g .. " đã nhập trước đó") end
			return
		end
	end
	print("[Codes] Redeeming", g)
	c.Event.PromoCodeEvent(g)
	if d.Notify then d.Notify("Codes", "Đã nhập code " .. g) end
end
return { Codes = e, Redeem = f }
end a.X=function()local c=a.cache.X if not c then c={c=b()}a.cache.X=c end return c.c end end do local function b()
const c = a.h().OnChange
const d = a.X()
for e, f in ipairs(d.Codes) do
	c("code_" .. string.lower(f), function() d.Redeem(f) end)
end
return nil
end a.Y=function()local c=a.cache.Y if not c then c={c=b()}a.cache.Y=c end return c.c end end do local function b()
const c = a.P()
const d = c.AddCorner

const e = a.a()
.TweenService
local f







const function g()
	if f then
		return f:Clone()
	end

	const h = (Instance.new"Frame")	
h.Name = "Bar"
	h.Active = true
	h.BorderSizePixel = 0
	h.ClipsDescendants = true
	const i = d(h, 4)
	i.BottomLeftRadius = UDim.new(0, 0)
	i.BottomRightRadius = UDim.new(0, 0)
	h.Size = UDim2.new(1, 0, 0, 25)

	const j = Instance.new"TextLabel"	
j.BackgroundTransparency = 1
	j.Font = Enum.Font.GothamBold
	j.TextColor3 = Color3.new(1, 1, 1)
	j.TextSize = 14
	j.TextXAlignment = Enum.TextXAlignment.Left
	j.Position = UDim2.fromOffset(10, -1.5)
	j.Size = UDim2.new(1, -45, 1, 0)
	j.Parent = h

	const k = Instance.new"ImageButton"	
k.BackgroundTransparency = 1
	k.Image = c.Indicator
	k.Rotation = 90
	k.Position = UDim2.new(1, -25, 0, 2.5)
	k.Size = UDim2.fromOffset(20, 20)
	k.Parent = h

	f = h
	return h:Clone()
end

return function(h, i, j, k)
	const l = g()
	c.BindMainColor(l)

	const m = l.TextLabel
	m.Text = i

	do 
		const n = Instance.new"UIDragDetector"		
n.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		n.Parent = l

		local o, p
		local q
		
const function r()
			o = nil
			p = nil

			if q then
				q:Destroy()
				q = nil
			end
		end

		if k then
			h:GetPropertyChangedSignal"Visible":Connect(function()
				if not h.Visible then
					r()
				end
			end)

			k:GetPropertyChangedSignal"Enabled":Connect(function()
				if not k.Enabled then
					r()
				end
			end)

			l.Destroying:Once(r)
		end

		const function s(t)			
if o and p then
				const u = t - o
				return p + UDim2.fromOffset(u.X, u.Y)
			end
			return nil
		end

		n.DragStart:Connect(function(t)
			r()
			o = t
			p = h.Position

			if k then
				const u = Instance.new"Frame"				
u.BackgroundTransparency = 1
				u.AnchorPoint = h.AnchorPoint
				u.Position = h.Position
				u.Size = h.Size
				d(u, 5)

				const v = Instance.new"UIStroke"				
v.Color = Color3.fromRGB(170, 195, 235)
				v.Thickness = 2
				v.Parent = u

				u.Parent = k
				q = u
			end
		end)

		n.DragContinue:Connect(function(t)
			const u = s(t)
			const v = q or h

			if u and v.Position ~= u then
				v.Position = u
			end
		end)

		n.DragEnd:Connect(function(t)
			const u = s(t)
			r()

			if u then
				h.Position = u
			end
		end)
	end

	local n = false
	const o = l.UICorner
	const p = l.ImageButton

	const function q(r)
		
		if n == r then return end
		n = r
		

		e:Create(p, c.Tween12, {
			Rotation = if n then 180 else 90,
		}):Play()

		o.BottomLeftRadius = UDim.new(0, if n then 4 else 0)
		o.BottomRightRadius = UDim.new(0, if n then 4 else 0)
		j(n)
	end

	p.Activated:Connect(function()
		q(not n)
	end)

	l.Parent = h
	return l, q
end
end a.Z=function()local c=a.cache.Z if not c then c={c=b()}a.cache.Z=c end return c.c end end do local function b()
const c = a.a()
.TweenService
const d = a.Z()
const e = a.P()

const function f(g, h, i)	const j = math.max(120, g.X - 16)
	const k = math.max(120, g.Y - 16)
	const l = math.min(h.X, j)
	const m = math.min(h.Y, k)

	
	return Vector2.new(
		math.clamp(i.X, l, j),
		math.clamp(i.Y, m, k)
	)
end






return function(
	g,
	h,
	i,
	j,
	k,
	l
)
	local m = f(i.AbsoluteSize, k, j)
	local n = false

	const function o()		
return UDim2.fromOffset(m.X, if n then 25 else m.Y)
	end

	const p = if l then l.OnSizeChanged else nil
	g.Size = o()

	const q = Instance.new"Frame"	
q.AnchorPoint = Vector2.new(1, 1)
	q.BackgroundTransparency = 1
	q.Position = UDim2.fromScale(1, 1)
	q.Size = UDim2.fromOffset(20, 20)
	q.Parent = g

	const r, s = d(g, h, function(r)
		n = r
		q.Visible = not n

		const s = c:Create(g, e.Tween10, {
			Size = o(),
		})

		s:Play()
		return s
	end, if l and l.PreviewDrag then i else nil)

	const function t(u, v)		
m = f(i.AbsoluteSize, k, Vector2.new(u, v))
		g.Size = o()

		
		if p then p(m) end
		return m
	end

	const u = Instance.new"UIDragDetector"	
u.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
	u.Parent = q

	local v	
local w
	
u.DragStart:Connect(function(x)
		v = x
		w = g.AbsoluteSize
	end)

	u.DragContinue:Connect(function(x)
		const y = w + (x - v)
		t(y.X, y.Y)
	end)

	const function x()		
return m
	end

	return {
		Bar = r,
		SetCollapsed = s,

		SetSize = t,
		GetExpandedSize = x,
	}
end
end a._=function()local c=a.cache._ if not c then c={c=b()}a.cache._=c end return c.c end end do local function b()
const c = a.P()
local d

return function(e, f, g)
	if not d then
		const h = Instance.new"TextButton"		
d = h

		h.AutoButtonColor = true
		h.BackgroundColor3 = c.ObjectColor
		h.BackgroundTransparency = 0.35
		h.BorderSizePixel = 0
		h.Font = Enum.Font.GothamBold
		h.TextColor3 = Color3.new(1, 1, 1)
		h.TextSize = 12
		h.Size = UDim2.new(0, 60, 0.8, 0)
		c.AddCorner(h, 4)
	end

	const h = d:Clone()
	h.Text = f
	h.Position = g
	h.Parent = e
	return h
end
end a.aa=function()local c=a.cache.aa if not c then c={c=b()}a.cache.aa=c end return c.c end end do local function b()
const c = a.a()
const d = c.GuiService

const e = a.P()
const f = e.AddCorner
const g = e.AddPadding
const h = e.AddListLayout

const i = a._()
const j = a.aa()

const k = 8
local l

const function m()
	if not l then
		const n = Instance.new"Frame"		
n.Name = "Modal"
		n.Active = true
		n.BackgroundColor3 = e.ModalBackgroundColor
		n.BorderSizePixel = 0
		n.ClipsDescendants = true
		f(n, 4)

		const o = Instance.new"ScrollingFrame"		
o.AutomaticCanvasSize = Enum.AutomaticSize.Y
		o.BackgroundTransparency = 1
		o.BorderSizePixel = 0
		o.CanvasSize = UDim2.new()
		o.ScrollBarThickness = 6
		o.ScrollingDirection = Enum.ScrollingDirection.Y
		o.Size = UDim2.fromScale(1, 1)

		const p = h(o, 4)
		p.HorizontalAlignment = Enum.HorizontalAlignment.Center

		g(o, { Left = 10, Right = 10, Top = 35, Bottom = 10 })
		o.Parent = n

		const q = Instance.new"TextBox"		
q.BackgroundColor3 = e.ObjectColor
		q.BorderSizePixel = 0
		q.ClearTextOnFocus = true
		q.Font = Enum.Font.GothamBold
		q.TextColor3 = Color3.new(1, 1, 1)
		q.TextSize = 13
		q.PlaceholderText = "Search"
		q.Text = ""
		q.Size = UDim2.fromOffset(150, 20)
		f(q, 4)
		g(q, { Bottom = 4 })
		q.Parent = o

		l = n
	end

	return (l 






):Clone()
end


return function(n, o, p, q)
	const r = m()
	const s = r.ScrollingFrame

	const t = Vector2.new(300, if o then o.AbsoluteSize.Y else 520)
	const u = i(r, p, n, t, q or Vector2.new(300, 200))
	const v = u.GetExpandedSize().X

	
	const w = n.AbsoluteSize
	local x = if o then o.AbsolutePosition.X + o.AbsoluteSize.X + k else k

	if x + v > w.X then
		x = math.max(8, w.X - v - k)
	end

	const y = if o then o.AbsolutePosition.Y + d:GetGuiInset().Y else k
	r.Position = UDim2.fromOffset(x, y)
	r.Parent = n

	const z = j(u.Bar, "Close", UDim2.new(1, -90, 0, 3.5))
	z.Activated:Once(function()
		r:Destroy()
	end)

	return {
		Instance = r,
		Box = s,
		Bar = u.Bar,
	}
end
end a.ab=function()local c=a.cache.ab if not c then c={c=b()}a.cache.ab=c end return c.c end end do local function b()
return {
	{
		Version = "v1.3.0",
		Changes = {
			"Initial release - basically all features are missing",
		},
	},
}
end a.ac=function()local c=a.cache.ac if not c then c={c=b()}a.cache.ac=c end return c.c end end do local function b()a.b()

const d = a.ab()
const e = a.ac()

const function f(g, h, i)
	const j = Instance.new"TextLabel"	
j.AutomaticSize = Enum.AutomaticSize.Y
	j.BackgroundTransparency = 1
	j.Font = if i then Enum.Font.GothamBold else Enum.Font.GothamMedium
	j.TextColor3 = Color3.new(1, 1, 1)
	j.TextSize = if i then 14 else 13
	j.TextXAlignment = Enum.TextXAlignment.Left
	j.TextWrapped = true
	j.Text = h
	j.Size = UDim2.new(1, 0, 0, if i then 22 else 17)
	j.Parent = g
end

local g

return function(h)
	if g then
		g:Destroy()
		g = nil
		return
	end

	const i = d(h.Screen, h.Main, "Changelogs")
	g = i.Instance

	const j = i.Box
	j.TextBox:Destroy()

	for k, l in e do
		f(j, l.Version, true)

		for m, n in l.Changes do
			f(j, `• {n}`, false)
		end
	end
end
end a.ad=function()local c=a.cache.ad if not c then c={c=b()}a.cache.ad=c end return c.c end end do local function b()a.b()

const d = a.f()



return function(e, f, g)	
local h = 0

	return function(i)		
if (g == "Enable" and i == false) or (g == "Disable" and i == true) then
			h = 0
			return true
		end

		const j = if type(f) == "function" then f() else f
		const k = os.clock()

		if k < h then
			h = 0
			return true
		end

		h = k + 4
		const l = d.Notify		
l(e, j, { Type = "warning" })
		return false
	end
end
end a.ae=function()local c=a.cache.ae if not c then c={c=b()}a.cache.ae=c end return c.c end end do local function b()a.b()

const d = a.h()
const e = a.a()
.TweenService
const f = a.P()








const g= setmetatable({}, { __mode = "k" })

const function h(i, j, k)
	const l = i.Parent
	const m = if l then g[l] else nil

	if m then
		m(i, j, k)
	else
		i.Visible = j
	end
end

const function i(j, k, l)
	if not k then
		return
	end

	const m = k.Id
	const n = if k.Value ~= nil then k.Value else true

	const function o(p, q)
		if l then
			l(p)
		else
			h(j, p, q)
		end
	end

	if type(m) == "boolean" then
		o(m == n, false)
	else
		o(d.Values[m] == n, false)
		j.Destroying:Once(d.Subscribe(m, function(p)
			o(p == n, true)
		end))
	end
end

const function j(k, l)
	const m= {}

	const function n(o)
		const p = o.Animation
		o.Animation = nil

		if p then
			p.Tween:Cancel()
			p.Tween:Destroy()
		end
	end

	const function o(p)
		const q = m[p]
		if not q then
			return
		end

		m[p] = nil
		n(q)

		p.ClipsDescendants = q.Clipped
		p.Size = q.Size
		p.Visible = q.Visible
	end

	g[k] = function(p, q, r)
		const s = m[p]

		if not r then
			if s then
				s.Visible = q
				o(p)
			elseif p.Visible ~= q then
				p.Visible = q
			else
				return
			end
		elseif s then
			if s.Visible == q then
				return
			end

			s.Visible = q
		elseif p.Visible ~= q then
			m[p] = {
				Visible = q,
				Size = p.Size,
				Clipped = p.ClipsDescendants,
			}
		else
			return
		end

		l()
	end

	const function p(q)		
const r = m[q]

		return if r
			then if r.Visible then r.Size.Y.Offset else nil
			else if q.Visible then q.Size.Y.Offset else nil
	end

	const function q(r)
		for s, t in m do
			if not r or s.Parent ~= k then
				o(s)
				continue
			end

			const u = t.Visible
			const v = t.Animation
			const w = if v then v.Visible else s.Visible

			if w == u then
				if not v then
					o(s)
				end
				continue
			end

			n(t)
			const x = UDim2.new(t.Size.X.Scale, t.Size.X.Offset, 0, 0)
			s.ClipsDescendants = true

			if not s.Visible then
				s.Size = x
				s.Visible = true
			end

			const y = e:Create(s, f.LayoutTween, {
				Size = if u then t.Size else x,
			})

			y.Completed:Once(function()
				const z = t.Animation

				if z and z.Tween == y and t.Visible == u then
					t.Animation = nil
					y:Destroy()
					o(s)
				end
			end)

			t.Animation = { Tween = y, Visible = u }
			y:Play()
		end
	end

	k.ChildAdded:Connect(l)
	k.ChildRemoved:Connect(function(r)
		if r:IsA"GuiObject"then
			o(r)
		end

		l()
	end)

	k.Destroying:Once(function()
		g[k] = nil
		q(false)
	end)

	return {
		GetTargetHeight = p,
		ApplyPending = q,
		FinishTransition = o,
	}
end

return {
	Bind = i,
	Track = j,
	SetVisible = h,
}
end a.af=function()local c=a.cache.af if not c then c={c=b()}a.cache.af=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = a.d()
.Cache
const f = a.a()
.TweenService

const g = a.h()const h = g.State

const i = a.ae()
const j = a.af()
const k = a.P()
const l = k.AddCorner

const m = 3982592
local n
const function o()
	if not n then
		const p = Instance.new"Frame"		
n = p

		p.BackgroundTransparency = 1
		p.Size = UDim2.new(1, -20, 0, 20)

		const q = Instance.new"TextButton"		
q.AutoButtonColor = false
		q.BackgroundTransparency = 0.4
		q.BorderSizePixel = 0
		q.Font = Enum.Font.SourceSans
		q.TextColor3 = Color3.new(1, 1, 1)
		q.TextSize = 18
		q.Size = UDim2.fromOffset(20, 20)
		l(q, 4)
		q.Parent = p

		const r = Instance.new"TextLabel"		
r.BackgroundTransparency = 1
		r.Font = Enum.Font.GothamMedium
		r.TextColor3 = Color3.fromRGB(200, 200, 200)
		r.TextSize = 13
		r.TextXAlignment = Enum.TextXAlignment.Left
		r.Position = UDim2.fromOffset(25, 0)
		r.Size = UDim2.fromOffset(0, 20)
		r.Parent = q
	end

	return (n 




):Clone()
end

return function(
	p,
	q,
	r,
	s,
	t,
	u
)
	const v = o()
	local w = s == true

	const x = if u then u.Confirm else nil
	const y = if u then u.ConfirmOn else nil
	const z = if x then i(q, x, y) else nil

	const A = v.TextButton
	k.BindMainColor(A)

	const B = A.TextLabel
	B.Text = q

	const C = if u then u.Indent else nil
	const D = if u then u.Tooltip else nil
	const E = if u then u.Settings else nil

	if C then
		const F = Instance.new"ImageLabel"		
F.BackgroundTransparency = 1
		F.Image = k.IndentIcon
		F.Position = UDim2.fromOffset(5, 4)
		F.Size = UDim2.fromOffset(12, 12)
		F.Parent = v
		A.Position = UDim2.fromOffset(22, 0)
	end

	if D then
		const F = Instance.new"ImageButton"		
F.AutoButtonColor = false
		F.BackgroundTransparency = 1
		F.Image = "rbxassetid://10723415903"
		F.ImageTransparency = 0.5
		F.Position = UDim2.new(1, if E then -39 else -15, 0, 2.5)
		F.Size = UDim2.fromOffset(15, 15)
		F.Parent = v

		F.Activated:Connect(function()
			const G = d.Notify			
G(q, D)
		end)
	end

	if E then
		const F = if C then 47 else 25
		const G = if D then 43 else 24
		B.Position = UDim2.fromOffset(F, 0)
		B.Size = UDim2.new(1, -F - G, 0, 20)
		B.Parent = v

		const H = Instance.new"TextButton"		
H.AutoButtonColor = false
		H.BackgroundColor3 = k.ObjectColor
		H.BackgroundTransparency = 0.35
		H.BorderSizePixel = 0
		H.Text = ""
		H.Position = UDim2.new(1, -13, 0, 0)
		H.Size = UDim2.fromOffset(20, 20)
		l(H, 4)
		H.Parent = v

		const I = Instance.new"ImageLabel"		
I.BackgroundTransparency = 1
		I.Image = k.SettingsIcon
		I.ImageColor3 = Color3.fromRGB(200, 200, 200)
		I.Position = UDim2.fromOffset(3, 3)
		I.Size = UDim2.fromOffset(14, 14)
		I.Parent = H

		H.Activated:Connect(function()
			g.RunAction(E)
		end)

		H.MouseEnter:Connect(function()
			f:Create(H, k.Tween16, {
				BackgroundColor3 = k.ObjectLightColor,
				BackgroundTransparency = 0,
			}):Play()
		end)

		H.MouseLeave:Connect(function()
			f:Create(H, k.Tween16, {
				BackgroundColor3 = k.ObjectColor,
				BackgroundTransparency = 0.35,
			}):Play()
		end)
	end

	
	const function F() A.Text = if w then utf8.char(10003) else "" end
	F()

	const function G()		
if not u then
			return true
		end

		local H
		
if u.Cannon and not h.cannon then
			H = "You must enable the red cannon"
		elseif u.Bee then
			
			
		


elseif u.Group then
			local I

			for J, K in e().Groups do
				if K == m then
					I = true
					break
				end
			end

			if not I then
				H = "You must join the bss group"
			end
		end

		if H then
			const I = d.Notify			
I(q, H, { Type = "warning" })
			return false
		end

		return true
	end

	const function H(I, J)
		if w == I or I and J and not G() then
			return
		end

		w = I
		F()

		if J and t then
			t(r, w)
		end
	end

	A.Activated:Connect(function()
		const I = not w
		if not z or z(I) then
			H(I, true)
		end
	end)

	g.BindUpdate(v, r, function(I)
		if type(I) == "boolean" then
			H(I)
		end
	end)

	j.Bind(v, u and u.ShowIf)
	v.Parent = p
	return v
end
end a.ag=function()local c=a.cache.ag if not c then c={c=b()}a.cache.ag=c end return c.c end end do local function b()
const c= {
	
	{ Name = "Inspire", Icon = "2000457501" },
	{ Name = "Scratch", Icon = "1104415222" },
	{ Name = "Festive Mark", Icon = "6077288982" },

	
	{ Name = "Blue Boost", Icon = "1442863423" },
	{ Name = "Red Boost", Icon = "1442859163" },
	{ Name = "Haste", Icon = "65867881" },
	{ Name = "Focus", Icon = "1629649299" },
	{ Name = "Melody", Icon = "253828517" },
	{ Name = "Baby Love", Icon = "1472256444" },
	{ Name = "Inflate Balloon", Icon = "8083436978" },
	{ Name = "Surprise Party", Icon = "8083943936" },
	{ Name = "Fuzz Bombs", Icon = "4889322534" },
	{ Name = "Pollen Haze", Icon = "4889470194" },
	{ Name = "Target Practice", Icon = "8173559749" },
	{ Name = "Flame Fuel", Icon = "4528208186" },
	{ Name = "Summon Frog", Icon = "4528414666" },
	{ Name = "Pollen Mark", Icon = "2499540966" },
	{ Name = "Honey Mark", Icon = "2499514197" },
	{ Name = "Mark Surge", Icon = "4528379338" },
	{ Name = "Festive Gift", Icon = "1874564120" },
	{ Name = "Inferno", Icon = "4519549299" },
	{ Name = "Triangulate", Icon = "4519523935" },
	{ Name = "Tornado", Icon = "3582519526" },
}

return c
end a.ah=function()local c=a.cache.ah if not c then c={c=b()}a.cache.ah=c end return c.c end end do local function b()a.b()

const d = a.h()
const e = a.ab()
const f = a.ag()

const g = a.ah()
local h

return function(i)
	if h then
		h:Destroy()
		h = nil
		return
	end

	const j = d.State.duped_tokens_wl
	const k = e(i.Screen, i.Main, "Allowed Duped Tokens")
	h = k.Instance

	const l = k.Box
	const m = l.TextBox

	const n= {}
	const o= {}

	for p, q in g do
		const r = q.Name
		const s = `duped_tokens_wl_{r}`
		const t = type(j) == "table" and j[r] == true

		const u = f(l, r, s, t, function(u, v)
			const w = table.clone(d.State.duped_tokens_wl)
			w[r] = if v then true else nil
			d.Set("duped_tokens_wl", w)
		end)

		o[r] = d.GetUpdateEvent(s)
		n[u] = string.lower(r)
	end

	m:GetPropertyChangedSignal"Text":Connect(function()
		const p = string.lower(m.Text)

		for q, r in n do
			q.Visible = string.find(r, p, 1, true) ~= nil
		end
	end)

	const p = d.Subscribe("duped_tokens_wl", function(p)
		if type(p) == "table" then
			for q, r in o do
				r(p[q] == true)
			end
		end
	end)

	k.Instance.Destroying:Once(function()
		h = nil
		p()
	end)
end
end a.ai=function()local c=a.cache.ai if not c then c={c=b()}a.cache.ai=c end return c.c end end do local function b()a.b()

const d = a.f()

const e = a.a()
const f = e.TweenService

const g = a.af()
const h = a.P()
const i = h.AddCorner
const j = h.AddPadding
const k = h.AddListLayout

local l
const function m()
	if not l then
		const n = Instance.new"Frame"		
l = n

		n.BackgroundColor3 = h.TabsBackColor
		n.BackgroundTransparency = 1
		n.BorderSizePixel = 0
		n.ClipsDescendants = true
		n.Size = UDim2.new(1, 0, 0, 23)
		i(n, 4)

		const o = Instance.new"TextButton"		
o.AutoButtonColor = false
		o.BackgroundColor3 = h.FolderColor
		o.BorderSizePixel = 0
		o.ClipsDescendants = true
		o.Size = UDim2.new(1, 0, 0, 23)
		i(o, 4)
		o.Parent = n

		const p = Instance.new"TextLabel"		
p.BackgroundTransparency = 1
		p.Font = Enum.Font.GothamBold
		p.TextColor3 = Color3.fromRGB(200, 200, 200)
		p.TextSize = 13
		p.TextXAlignment = Enum.TextXAlignment.Left
		p.Position = UDim2.fromOffset(9, 0)
		p.Size = UDim2.new(1, -38, 1, 0)
		p.Parent = o

		const q = Instance.new"ImageLabel"		
q.BackgroundTransparency = 1
		q.Image = h.Indicator
		q.Rotation = 180
		q.Position = UDim2.new(1, -25, 0, 1)
		q.Size = UDim2.fromOffset(20, 20)
		q.Parent = o

		const r = Instance.new"Frame"		
r.Name = "Box"
		r.BackgroundTransparency = 1
		r.ClipsDescendants = true
		r.Position = UDim2.fromOffset(0, 21)
		r.Size = UDim2.new(1, 0, 1, -21)
		r.Visible = false
		i(r, 4)
		k(r, 4)
		j(r, { Top = 12, Left = 12 })
		r.Parent = n
	end

	return (l 











):Clone()
end

return function(
	n,
	o,
	p,
	q,
	r
)
	const s = m()
	const t = s.Box
	const u = t.UIPadding
	const v = t.UIListLayout

	const w = s.TextButton
	const x = w.UICorner
	const y = w.ImageLabel

	const z = if r then r.Right else nil
	const A = if r then r.Enabled else nil
	const B = if r then r.Enabled_D else nil

	w.TextLabel.Text = o
	s.Parent = if d.Desktop and z then q else p

	local C = false
	const D= {}
	setmetatable(D, { __mode = "k" })

	const function E(F, G)
		const H = f:Create(s, h.LayoutTween, {
			Size = UDim2.new(1, 0, 0, F),
			BackgroundTransparency = if G then 1 else 0,
		})

		if G then
			H.Completed:Once(function(I)
				if I == Enum.PlaybackState.Completed and not C then
					t.Visible = false
					x.BottomLeftRadius = UDim.new(0, 4)
					x.BottomRightRadius = UDim.new(0, 4)
				end
			end)
		end

		H:Play()
	end

	local F
	
const G = g.Track(t, function()
		F()
	end)

	const function H()		
local I = 31+ u.PaddingTop.Offset + u.PaddingBottom.Offset
		local J = 0

		for K, L in t:GetChildren() do
			if L:IsA"GuiObject"then
				const M = G.GetTargetHeight(L)
				if M ~= nil then
					I += D[L] or M
					J += 1
				end
			end
		end

		if J > 1 then
			I += (J - 1) * v.Padding.Offset
		end

		return I
	end

	
	local I = false

	F = function()
		
		if I then return end
		I = true

		task.defer(function()
			I = false

			if C and s.Parent then
				const J = H()
				G.ApplyPending(true)
				E(J)
			else
				G.ApplyPending(false)
			end
		end)
	end

	const function J(K, L)
		G.FinishTransition(K)
		D[K] = L
		F()
	end

	const function K(L)
		s.Parent = if d.Desktop and z then q else p
	end

	const function L(M)
		
		if C == M then return end
		C = M

		if M then
			t.Visible = true
			x.BottomLeftRadius = UDim.new(0, 0)
			x.BottomRightRadius = UDim.new(0, 0)
		end

		E(if M then H() else 23, not M)

		f:Create(y, h.Tween08, {
			Rotation = if M then 90 else 180,
		}):Play()
	end

	w.Activated:Connect(function()
		L(not C)
	end)

	if A or B and d.Desktop then
		L(true)
	end

	local M = false
	local N = false
	local O
	
const function P(Q)
		O = Q
	end

	const function Q()		
return M
	end

	const function R(S)
		N = S
		s.Visible = not M and not N
	end

	g.Bind(s, r and r.ShowIf, function(S)
		const T = M == S
		M = not S
		s.Visible = not M and not N

		if T and O then
			O()
		end
	end)

	










const S= {
		Instance = s,
		Box = t,
		IsHidden = Q,
		OnAvailabilityChanged = P,
		SetFiltered = R,
		SetLayout = K,
		SetOpen = L,
		SetChildHeight = J,
	}

	if n then
		table.insert(n.Folders, S)
	end
	return S
end
end a.aj=function()local c=a.cache.aj if not c then c={c=b()}a.cache.aj=c end return c.c end end do local function b()a.b()

const d = a.h()
const e = a.a()
.ReplicatedStorage.EggTypes

const f = a.d()
const g = f.MemoryMatchGameTypes
const h = f.StickerTypes

const i = a.af()
const j = a.P()
const k = a.ab()
const l = a.aj()
const m = a.ag()

const n = {
	Basic = "Memory Match",
	BadgeGuild = "Mega Memory Match",
	Night = "Night Memory Match",
	["35Zone"] = "Extreme Memory Match",
	Winter = "Winter Memory Match",
}

const o = {
	"Basic",
	"BadgeGuild",
	"Night",
	"35Zone",
	"Winter",
}

local p
return function(q)
	if p then
		p:Destroy()
		p = nil
		return
	end

	const r = k(q.Screen, q.Main, "Memory Match Items Blacklist")
	p = r.Instance

	const s = r.Box
	const t = s.TextBox

	const u= {}
	const v= {}
	const w= {}

	for x, y in g do
		const z = n[x]
		if not z then
			continue
		end

		
		const A = l(
			nil,
			z,
			s,
			nil,
			if x == "Basic"
				then {
					Enabled = true,
				}
				else nil
		)

		const B = A.Box
		A.Instance.BackgroundColor3 = j.ModalTabsBackColor
		A.Instance.LayoutOrder = table.find(o, x) or 10

		const C = `memorymatch_bl_{x}`
		const D = d.Values[C]

		for E, F in y.Pool do
			const G = F.Name
			const H = `memorymatch_bl_{x}_{G}`
			const I = type(D) == "table" and D[G] == true

			const J = m(B, G, H, I, function(J, K)
				const L = d.Values[C]
local _=type(L) == "table"
				
const M = table.clone(L)
				M[G] = if K then true else nil
				d.Set(C, M)
			end)

			const K = F.Prize.Category
			const L = if K == "Sticker" then h[F.Prize.Type ] else nil
			const M = if K == "Eggs" then e:FindFirstChild(F.Prize.Type .. "Icon") else nil

			const N = if L
				then L.Image
				elseif M and M:IsA"Decal"then M.Texture
				else nil

			if N then
				const O = Instance.new"ImageLabel"				
O.BackgroundTransparency = 1
				O.Image = N
				O.Position = UDim2.fromOffset(25, 0)
				O.Size = UDim2.fromOffset(20, 20)
				O.Parent = J

				const P = J.TextButton.TextLabel
				P.Position = UDim2.fromOffset(50, 0)
			end

			u[J] = string.lower(F.Prize.Type) .. string.lower(x)
			v[G] = d.GetUpdateEvent(H)
		end

		const E = d.Subscribe(C, function(E)
			if type(E) == "table" then
				for F, G in v do
					G(E[F] == true)
				end
			end
		end)

		table.insert(w, E)
	end

	t:GetPropertyChangedSignal"Text":Connect(function()
		const x = string.lower(t.Text)

		for y, z in u do
			i.SetVisible(y, string.find(z, x, 1, true) ~= nil, false)
		end
	end)

	r.Instance.Destroying:Once(function()
		p = nil
		for x, y in w do
			y()
		end
	end)
end
end a.ak=function()local c=a.cache.ak if not c then c={c=b()}a.cache.ak=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = a.h().Values

const f = a.d()
const g = f.GetBuffInfo






















const h= {
	{ Name = "Gumdrops", DefaultInterval = 2, Seconds = 2 },
	{ Name = "Stinger", DefaultInterval = 30, Seconds = 10 },
	{ Name = "Enzymes", DefaultInterval = 10 },
	{ Name = "Glue", DefaultInterval = 10 },
	{ Name = "Oil", DefaultInterval = 10 },
	{ Name = "Snowflake", DefaultInterval = 3, Seconds = 3 },
	{ Name = "Blue Extract", DefaultInterval = 10 },
	{ Name = "Red Extract", DefaultInterval = 10 },
	{ Name = "Jelly Beans", DefaultInterval = 1 },
	{ Name = "Cloud Vial", DefaultInterval = 3 },
	{ Name = "Tropical Drink", DefaultInterval = 10 },
	{ Name = "Purple Potion", DefaultInterval = 15 },
	{ Name = "Super Smoothie", DefaultInterval = 20 },
}

const function i(j)	
return (string.gsub(j, " ", ""))
end

const function j(k)	
return "materials_" .. string.lower(i(k))
end

const k = {}
for l, m in h do
	const n = j(m.Name)

	k[l] = {
		Name = m.Name,
		EggType = i(m.Name),
		Seconds = if m.Seconds then 1 else 60,
		DefaultInterval = m.DefaultInterval,

		Enabled = n,
		Interval = n .. "_interval",
		UseAfterInterval = n .. "_after_interval",

		StarSaw = n .. "_star_saw",
		Pop = n .. "_pop",
		Scorch = n .. "_scorch",
		Gummy = n .. "_gummy",
	}
end

const function l(m)	
if m == "Cloud Vial" then
		return g"Cloud Boost"~= nil or g"Cloud Boost+"~= nil
	elseif m == "Snowflake" then
		return g"Cool Breeze"~= nil
	end

	return g(m) ~= nil
end










const function m(
	n,
	o,
	p,
	q
)	
const r = p or f.Cache()
	const s = r.PlayerActiveTimes

	const t = e.materials and not (o and o.Skip)
	const u = r.Abilities and r.Abilities["Star Saw"] ~= nil

	const v = workspace:GetServerTimeNow()
	local w, x, y
	
for z, A in k do
		if (r.Eggs[A.EggType] or 0) <= 0 then
			continue
		end

		const B = A.Name
		const C = s[B]

		const D = if C then v - C else math.huge
		local E = false

		if B == "Gumdrops" and D > 2.5 then
			E = (o and o.Gumdrops) or g"Unlimited Gumdrops"~= nil
		elseif B == "Stinger" and o then
			E = (o.Stingers and D > 29) or (o.StarSaw and u and D > 10)
		elseif B == "Enzymes" and o then
			E = o.Enzymes and D > 600
		elseif B == "Oil" and o then
			E = o.Oil and D > 600
		end

		if not E and t and e[A.Enabled] then
			const F = e[A.Interval]
			const G = if type(F) == "number" then F else A.DefaultInterval

			const H = G * A.Seconds
			E = if e[A.UseAfterInterval] then D >= H else nil

			
			const I = B == "Stinger" and u
				and e[A.StarSaw] == true

			const J = e[A.Pop] == true
			const K = e[A.Scorch] == true
			const L = e[A.Gummy] == true

			if
				not E
				and D >= (if I then 10 else H)
				and (I or J or K or L)
			then
				if w == nil then
					w = g"Pop Star Aura"~= nil
					x = g"Scorching Star Aura"~= nil
					y = g"Gummy Star Aura"~= nil
				end

				if I then
					E = w or x or y
				elseif (J and w) or (K and x) or (L and y) then
					E = not l(B)
				end
			end
		end

		if E then
			const F = d.Console			
F.Log("Using material:", B)

			f.Event.PlayerActivesCommand{ Name = B }			
s[B] = v
		end
	end

	return true
end

return {
	List = h,
	EggType = i,
	ConfigPrefix = j,
	Run = m,
}
end a.al=function()local c=a.cache.al if not c then c={c=b()}a.cache.al=c end return c.c end end do local function b()a.b()



const d= {
	Home = "Trang chủ", Farming = "Farm", Combat = "Chiến đấu", Quests = "Nhiệm vụ",
	Planters = "Chậu cây", Toys = "Đồ chơi", Settings = "Cài đặt", Config = "Cấu hình",
	Codes = "Codes", Movement = "Di chuyển", Bosses = "Boss", Monsters = "Quái",
	["Quest Settings"] = "Cài đặt nhiệm vụ", ["Feed Settings"] = "Cài đặt cho ăn",
	["Main Quest Toggles"] = "Nhiệm vụ chính", ["Repeatable Quest Toggles"] = "Nhiệm vụ lặp lại",
	["Upgrade Settings"] = "Cài đặt nâng cấp", ["Equipment Settings"] = "Cài đặt trang bị",
	["Amulet Settings"] = "Cài đặt amulet", ["Farm Settings"] = "Cài đặt farm",
	["Face Settings"] = "Cài đặt hướng mặt", ["Convert Settings"] = "Cài đặt convert",
	["Auto Robo Bear Repair"] = "Tự sửa Robo Bear",
	["Smart Upgrade (Blue/Red Preset)"] = "Nâng cấp thông minh (preset Blue/Red)",
	Autofarm = "Tự farm", ["Auto RBC"] = "Tự RBC", ["Auto Complete Quests"] = "Tự làm nhiệm vụ",
}
local e = "English"
pcall(function()
	if isfile"atlas/_language.txt"then
		const f = string.gsub(readfile"atlas/_language.txt", "^%s*(.-)%s*$", "%1")
		if f == "English" or f == "Tiếng Việt" then
			e = f
		end
	end
end)
const function f(g)	
if e == "Tiếng Việt" then
		return d[g] or g
	end
	return g
end


const function g(
	h,
	i,
	j
)	
return {
		Kind = "tab",
		Title = f(h),
		Icon = i,
		Children = j,
	}
end

const function h(i, j)	
return {
		Kind = "navbar",
		Title = f(i),
		Children = j,
	}
end



const function i(
	j,
	k,
	l
)	
return {
		Kind = "folder",
		Title = f(j),
		Children = k,
		Options = l,
	}
end

const function j(k)	
return {
		Kind = "space",
		Height = k,
	}
end


const function k(l, m, n)	
return {
		Kind = "label",
		Text = l,
		ID = m,
		Options = n,
	}
end



const function l(m, n, o)	
return {
		Kind = "button",
		Title = f(m),
		ID = n,
		Options = o,
	}
end




const function m(n, o, p, q)	
return {
		Kind = "switch",
		Title = f(n),
		ID = o,
		Default = p,
		Options = q,
	}
end




const function n(
	o,
	p,
	q,
	r,
	s
)	
return {
		Kind = "dropdown",
		Title = f(o),
		ID = p,
		Values = q,
		Default = r,
		Options = s,
	}
end



const function o(
	p,
	q,
	r,
	s,
	t,
	u
)	
return {
		Kind = "slider",
		Title = f(p),
		ID = q,
		Min = r,
		Max = s,
		Default = t,
		Options = u,
	}
end


const function p(
	q,
	r,
	s,
	t
)	
return {
		Kind = "textbox",
		Title = f(q),
		ID = r,
		Default = s,
		Options = t,
	}
end


const function q(
	r,
	s,
	t,
	u
)	
return {
		Kind = "colorpicker",
		Title = f(r),
		ID = s,
		Default = t,
		Options = u,
	}
end

return {
	CurrentLanguage = e,
	Tab = g,
	NavBar = h,
	Folder = i,
	Space = j,
	Label = k,
	Button = l,
	Switch = m,
	Dropdown = n,
	Slider = o,
	TextBox = p,
	ColorPicker = q,
}
end a.am=function()local c=a.cache.am if not c then c={c=b()}a.cache.am=c end return c.c end end do local function b()a.b()

const d = a.am()
const e = a.al()

const f = {
	{ Suffix = "pop", Name = "Pop Star" },
	{ Suffix = "scorch", Name = "Scorching Star" },
	{ Suffix = "gummy", Name = "Gummy Star" },
}

const g= {}

for h, i in e.List do
	const j = i.Name
	const k = e.ConfigPrefix(j)
	const l = if i.Seconds then "secs" else "mins"

	const m= {
		d.Switch(j, k, false),
		d.Slider(`Interval ({l})`, k .. "_interval", i.Seconds or 1, 60, i.DefaultInterval, {
			Scale = true,
		}),
		d.Switch("Use After Interval", k .. "_after_interval", false),
	}

	if j == "Stinger" then
		
		table.insert(m, d.Switch("Auto Star Saw", k .. "_star_saw", false, {
			Tooltip = "Uses stingers when you have Star Saw and another SSA passive active.",
		}))
	else
		for n, o in f do
			table.insert(m, d.Switch("Use When " .. o.Name, `{k}_{o.Suffix}`, false))
		end
	end

	table.insert(g, d.Folder(j, m))
end

return d.Tab("Materials", "", g)
end a.an=function()local c=a.cache.an if not c then c={c=b()}a.cache.an=c end return c.c end end do local function b()a.b()

const d = a.h()
const e = d.GetSliderValue

const f = a.af()
const g = a.P()
const h = g.AddCorner

const i = 56
local j

const function k()
	if not j then
		const l = Instance.new"Frame"		
j = l

		l.BackgroundColor3 = g.ObjectColor
		l.BorderSizePixel = 0
		l.Size = UDim2.new(1, -15, 0, 20)
		h(l, 4)

		const m = Instance.new"Frame"		
m.BackgroundColor3 = g.ObjectLightColor
		m.BorderSizePixel = 0
		m.Size = UDim2.fromOffset(0, 20)
		h(m, 4)
		m.Parent = l

		const n = Instance.new"TextLabel"		
n.Name = "Title"
		n.BackgroundTransparency = 1
		n.Font = Enum.Font.GothamBold
		n.TextColor3 = Color3.fromRGB(200, 200, 200)
		n.TextSize = 13
		n.TextXAlignment = Enum.TextXAlignment.Left
		n.Position = UDim2.new(0, 0, 0.5, -10)
		n.Size = UDim2.fromOffset(0, 20)
		n.Parent = l

		const o = n:Clone()
		o.Name = "Value"
		o.TextXAlignment = Enum.TextXAlignment.Right
		o.Text = "0"
		o.Position = UDim2.new(1, -50, 0.5, -10)
		o.Size = UDim2.fromOffset(45, 20)
		o.Parent = l

		const p = Instance.new"Frame"		
p.Name = "Drag"
		p.BackgroundTransparency = 1
		p.Size = UDim2.fromScale(1, 1)
		p.Parent = l

		const q = Instance.new"UIDragDetector"		
q.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		q.DragStyle = Enum.UIDragDetectorDragStyle.TranslateLine
		q.Parent = p

		const r = Instance.new"TextBox"		
r.BackgroundColor3 = g.ObjectLightColor
		r.BorderSizePixel = 0
		r.ClearTextOnFocus = false
		r.Font = n.Font
		r.TextColor3 = n.TextColor3
		r.TextSize = n.TextSize
		r.Size = UDim2.fromOffset(i - 4, 16)
		r.Position = UDim2.new(1, -i + 2, 0, 2)
		h(r, 4)
		r.Parent = l
	end

	return (j 










):Clone()
end

return function(
	l,
	m,
	n,
	o,
	p,
	q,
	r,
	s
)
	const t = k()
	const u = t.Frame
	const v = t.Value

	const w = t.Drag
	const x = t.TextBox

	const y = t.Title
	y.Text = `   {m}`

	const z = if s then s.Indent else nil
	const A = if s then s.Scale else nil
	const B = if s then s.Step else nil

	local C	
local D = 0

	const function E()
		if A then
			u.Size = UDim2.new(D, w.Size.X.Offset * D, 0, 20)
		else
			u.Size = UDim2.fromOffset(D * w.AbsoluteSize.X, 20)
		end
	end

	const function F(G, H)
		
		const I = e(G, o, p, B)
		if I == C then return end
		

		C = I
		v.Text = tostring(I)
		x.Text = v.Text

		const J = if I == p then 1 else math.clamp((I - o) / (p - o), 0, 1)
		D = J
		E()

		if H and r then
			r(n, I)
		end
	end

	const G = w.UIDragDetector
	local H, I

	G.DragStart:Connect(function()
		H = w.AbsolutePosition.X
		I = w.AbsoluteSize.X
	end)

	G.DragContinue:Connect(function(J)
		if H and I and I > 0 then
			const K = math.clamp((J.X - H) / I, 0, 1)
			F(o + K * (p - o), true)
		end
	end)

	x.FocusLost:Connect(function()
		const J = tonumber(x.Text)
		if J and math.abs(J) < math.huge then
			F(J, true)
		end
		x.Text = v.Text
	end)

	if not A then
		w:GetPropertyChangedSignal"AbsoluteSize":Connect(E)
	end
	F(q)

	if not (s and s.NoTextBox) then
		const function J(K)
			const L = K == true
			w.Size = UDim2.new(1, if L then -i - 2 else 0, 1, 0)

			v.Visible = not L
			x.Visible = L
			E()
		end

		J(d.State.slider_text_boxes)
		t.Destroying:Once(d.Subscribe("slider_text_boxes", J))
	end

	d.BindUpdate(t, n, function(J)
		if type(J) == "number" then
			F(J)
		end
	end)

	local J= t
	if z then
		J = Instance.new"Frame"		
J.BackgroundTransparency = 1
		J.Size = t.Size

		const K = Instance.new"ImageLabel"		
K.BackgroundTransparency = 1
		K.Image = g.IndentIcon
		K.Position = UDim2.fromOffset(5, 4)
		K.Size = UDim2.fromOffset(12, 12)
		K.Parent = J

		t.Position = UDim2.fromOffset(22, 0)
		t.Size = UDim2.new(1, -22, 1, 0)
		t.Parent = J
	end

	f.Bind(J, s and s.ShowIf)
	J.Parent = l
	return J
end
end a.ao=function()local c=a.cache.ao if not c then c={c=b()}a.cache.ao=c end return c.c end end do local function b()a.b()

const d = a.h()
const e = a.al()
const f = a.an().Children
const g = a.a()
.ReplicatedStorage.EggTypes

const h = a.ab()
const i = a.ao()
const j = a.ag()

const k = a.P()
const l = k.AddListLayout

const m = 4
local n
const function o(p, q, r)
	d.Set(p, q, r)
end

return function(p)
	if n then
		n:Destroy()
		n = nil
		return
	end

	const q = h(p.Screen, p.Main, "Materials")
	n = q.Instance

	const r = q.Box
	const s = r.TextBox

	const t = {}

	for u, v in f do
		const w = e.List[u]
		const x = v.Children

		if not x or #x == 0 then
			continue
		end

		const y = Instance.new"Frame"		
y.BackgroundColor3 = k.ObjectColor
		y.BorderSizePixel = 0
		y.Size = UDim2.new(1, -20, 0, 2)
		y.Visible = u ~= 1
		y.Parent = r

		const z = Instance.new"Frame"		
z.BackgroundTransparency = 1
		z.Size = UDim2.new(1, -20, 0, #x * (20 + m) - m)
		l(z, m)
		z.Parent = r

		table.insert(t, {
			Name = string.lower(v.Title),
			Divider = y,
			Frame = z,
		})

		for A, B in x do
			const C = B.Kind

			if C == "switch" or C == "slider" then
				const D = B.ID
				const E = d.Values[D]
				local F
				
if C == "switch" then
					const G = j(z, B.Title, D, E == true, o, B.Options)
					F = G

					if A == 1 then
						const H = e.EggType(w.Name)
						const I = g:FindFirstChild(H .. "Icon")

						if I and I:IsA"Decal"then
							const J = Instance.new"ImageLabel"							
J.BackgroundTransparency = 1
							J.Image = I.Texture
							J.Position = UDim2.fromOffset(25, 0)
							J.Size = UDim2.fromOffset(20, 20)
							J.Parent = G

							const K = G.TextButton.TextLabel
							K.Position = UDim2.fromOffset(50, 0)
						end
					end
				elseif C == "slider" then
					const G = if type(E) == "number" then E else B.Default or B.Min
					F = i(z, B.Title, D, B.Min, B.Max, G, o, B.Options)
				end

				F.Size = UDim2.new(1, 0, 0, 20)
			end
		end
	end

	s:GetPropertyChangedSignal"Text":Connect(function()
		const u = string.lower(s.Text)
		local v = true

		for w, x in t do
			const y = string.find(x.Name, u, 1, true) ~= nil
			x.Frame.Visible = y
			x.Divider.Visible = y and not v

			if y then
				v = false
			end
		end
	end)

	q.Instance.Destroying:Once(function()
		n = nil
	end)
end
end a.ap=function()local c=a.cache.ap if not c then c={c=b()}a.cache.ap=c end return c.c end end do local function b()a.b()

const d = a.h()

const e = a.a()
const f = e.TweenService

const g = a.af()
const h = a.P()
const i = h.AddCorner
const j = h.AddPadding
const k = h.AddListLayout

local l
local m

const n = `  {utf8.char(10003)}  `


const o = {
	["Dandelion Field"] = "rbxassetid://2908769047",
	["Sunflower Field"] = "rbxassetid://2908769405",
	["Mushroom Field"] = "rbxassetid://2908769124",
	["Clover Field"] = "rbxassetid://2908768973",
	["Blue Flower Field"] = "rbxassetid://2908768899",
	["Bamboo Field"] = "rbxassetid://2908768829",
	["Spider Field"] = "rbxassetid://2908769301",
	["Strawberry Field"] = "rbxassetid://2908769330",
	["Pineapple Patch"] = "rbxassetid://2908769153",
	["Stump Field"] = "rbxassetid://2908769372",
	["Cactus Field"] = "rbxassetid://2908768937",
	["Pumpkin Patch"] = "rbxassetid://2908769220",
	["Pine Tree Forest"] = "rbxassetid://2908769190",
	["Rose Field"] = "rbxassetid://2908818982",
	["Mountain Top Field"] = "rbxassetid://2908769086",
	["Coconut Field"] = "rbxassetid://2908769010",
	["Pepper Patch"] = "http://www.roblox.com/asset/?id=3835712489",
	None = "rbxassetid://10747384394",
}

const p = {
	["Paper Planter"] = "rbxassetid://8310368347",
	["Ticket Planter"] = "rbxassetid://8346910600",
	["Sticker Planter"] = "rbxassetid://15742519363",
	["Festive Planter"] = "rbxassetid://8310370747",
	["Plastic Planter"] = "rbxassetid://8284642158",
	["Candy Planter"] = "rbxassetid://8284643507",
	["Red Clay Planter"] = "rbxassetid://8284644329",
	["Blue Clay Planter"] = "rbxassetid://8284645953",
	["Tacky Planter"] = "rbxassetid://8284648621",
	["Pesticide Planter"] = "rbxassetid://8284650236",
	["Petal Planter"] = "rbxassetid://8284657454",
	["Heat-Treated Planter"] = "rbxassetid://8284652694",
	["Hydroponic Planter"] = "rbxassetid://8284655951",
	["The Planter Of Plenty"] = "rbxassetid://8310373847",
	None = "rbxassetid://10747384394",
}

const q = {
	Blue = "rbxassetid://11782096305",
	Red = "rbxassetid://11782094454",
	White = "rbxassetid://11782092199",
	Glitched = "rbxassetid://11782097887",
}

const function r()
	if not l then
		const s = Instance.new"Frame"		
l = s

		s.BackgroundTransparency = 1
		s.ClipsDescendants = false
		s.Size = UDim2.fromOffset(200, 20)

		const t = Instance.new"TextButton"		
t.AutoButtonColor = false
		t.BackgroundColor3 = h.ObjectColor
		t.BorderSizePixel = 0
		t.Font = Enum.Font.GothamBold
		t.TextColor3 = Color3.fromRGB(200, 200, 200)
		t.TextSize = 13
		t.TextXAlignment = Enum.TextXAlignment.Left
		t.Size = UDim2.new(1, 0, 0, 20)
		i(t, 4)
		t.Parent = s

		const u = Instance.new"ImageLabel"		
u.BackgroundTransparency = 1
		u.Image = h.Indicator
		u.Rotation = 180
		u.Position = UDim2.new(1, -20, 0, 3)
		u.Size = UDim2.fromOffset(15, 15)
		u.Parent = t

		const v = Instance.new"Frame"		
v.AnchorPoint = Vector2.new(1, 0.5)
		v.AutomaticSize = Enum.AutomaticSize.X
		v.BackgroundColor3 = h.ObjectLightColor
		v.BorderSizePixel = 0
		v.Position = UDim2.new(1, -25, 0.5, 0)
		v.Size = UDim2.fromOffset(0, 14)
		v.Visible = false
		i(v, 4)
		j(v, { Left = 5, Right = 5 })
		v.Parent = t

		const w = Instance.new"TextLabel"		
w.AutomaticSize = Enum.AutomaticSize.X
		w.BackgroundTransparency = 1
		w.Font = Enum.Font.GothamBold
		w.TextColor3 = Color3.fromRGB(200, 200, 200)
		w.TextSize = 11
		w.Text = "0/0"
		w.Size = UDim2.new(1, 0, 1, 0)
		w.Parent = v

		const x = Instance.new"Frame"		
x.BackgroundColor3 = h.ObjectColor
		x.BorderSizePixel = 0
		x.Position = UDim2.fromOffset(0, 24)
		x.Size = UDim2.new(1, 0, 1, -20)
		i(x, 4)
		x.Parent = s

		const y = Instance.new"TextBox"		
y.BackgroundColor3 = h.ObjectLightColor
		y.BorderSizePixel = 0
		y.Font = Enum.Font.GothamMedium
		y.PlaceholderColor3 = Color3.fromRGB(165, 165, 165)
		y.PlaceholderText = "Search..."
		y.TextColor3 = Color3.fromRGB(200, 200, 200)
		y.TextSize = 13
		y.TextXAlignment = Enum.TextXAlignment.Left
		y.Text = ""
		y.Position = UDim2.fromOffset(4, 4)
		y.Size = UDim2.new(1, -8, 0, 20)
		y.Visible = false
		i(y, 4)
		j(y, { Left = 7 })
		y.Parent = x

		const z = Instance.new"ScrollingFrame"		
z.BackgroundTransparency = 1
		z.BorderSizePixel = 0
		z.CanvasSize = UDim2.new()
		z.ScrollBarThickness = 6
		z.ScrollingDirection = Enum.ScrollingDirection.Y
		z.ScrollingEnabled = false
		z.Size = UDim2.fromScale(1, 1)
		z.Visible = false
		i(z, 4)
		k(z, 0)
		z.Parent = x
	end

	return (l 

















):Clone()
end

const function s()
	if m then
		return m:Clone()
	end

	const t = Instance.new"TextButton"	
t.AutoButtonColor = false
	t.BackgroundTransparency = 1
	t.BorderSizePixel = 0
	t.Font = Enum.Font.GothamBold
	t.TextColor3 = Color3.fromRGB(200, 200, 200)
	t.TextSize = 14
	t.TextXAlignment = Enum.TextXAlignment.Left
	t.Size = UDim2.new(1, 0, 0, 20)
	i(t, 4)

	m = t
	return t:Clone()
end

const function t(u, v)	
const w= {}
	const x = {}

	if type(u) == "table" then
		const y = #u > 0

		for z, A in u do
			const B = if y then A else z
			if type(B) == "string" and not w[B] then
				w[B] = true
				table.insert(x, B)
			end
		end

		if not y then
			table.sort(x)
		end
	end

	if v and not w[v] then
		table.insert(x, 1, v)
	end

	return x
end

return function(
	u,
	v,
	w,
	x,
	y,
	z,
	A,
	B
)
	const C= A or {}
	local D = t(x, C.Start)

	if #D == (C.Start and 1 or 0) and C.Values then
		D = t(C.Values(), C.Start)
	end

	const E = C.Indent == true
	const F = C.Multiple == true or C.Blacklist == true
	const G = C.Blacklist == true
	const H = C.Clear == true

	const I = r()
	g.Bind(I, C.ShowIf)

	const J = I.TextButton
	const K = J.ImageLabel
	const L = J.Frame
	const M = L.TextLabel

	const N = I.Frame
	const O = N.ScrollingFrame

	const P = N.TextBox

	if C.Full then
		I.Size = UDim2.new(1, -20, 0, 20)
	elseif C.Width then
		I.Size = UDim2.fromOffset(C.Width, 20)
	end

	if E then
		const Q = Instance.new"ImageLabel"		
Q.BackgroundTransparency = 1
		Q.Image = h.IndentIcon
		Q.Position = UDim2.fromOffset(5, 4)
		Q.Size = UDim2.fromOffset(12, 12)
		Q.Parent = I

		N.Position = UDim2.fromOffset(22, 24)
		J.Position = UDim2.fromOffset(22, 0)
	end

	local Q = false
	local R = ""
	local S = if H then nil else y

	const T= {}
	const U= {}

	const function V(W)		
if F then
			const X = type(S) == "table" and S[W] == true
			return if G then not X else X
		end

		return S == W
	end

	const function W()
		if F then
			local X = 0
			for Y, Z in D do
				if V(Z) then
					X += 1
				end
			end

			L.Visible = true
			M.Text = `{X}/{#D}`
			J.Text = `   {v}`
		else
			const X = if type(S) == "string" then S else nil
			J.Text = if X then `   {v}: {X}` else `   {v}`
		end

		for X, Y in T do
			const Z = Y.Name
			const _ = V(Z)
			const aa = Y:FindFirstChildOfClass"ImageLabel"
			
const ab = if _ then n else "      "
			const ac = if aa and _ then "     " else ""
			Y.Text = ab .. ac .. Z

			if aa then
				aa.Position = UDim2.new(0, if _ then 20 else 5, 0.5, -7.5)
			end
		end
	end

	local aa = 0
	const function ab()
		aa = 0

		for ac, X in T do
			const Y = R == "" or string.find(U[ac], R, 1, true) ~= nil
			X.Visible = Y

			if Y then
				aa += 1
			end
		end
	end

	const function ac(X, Y)
		const Z = math.max(0, X - Y)
		O.CanvasSize = UDim2.fromOffset(0, X)
		O.ScrollingEnabled = Z > 0
		O.CanvasPosition = Vector2.new(0, math.clamp(O.CanvasPosition.Y, 0, Z))
	end

	const function X(Y)
		
		if Q == Y then return end
		Q = Y

		if not Y then
			R = ""
			P.Text = ""

			if P:IsFocused() then
				P:ReleaseFocus()
			end
		end

		f:Create(K, h.Tween08, {
			Rotation = if Y then 90 else 180,
		}):Play()

		const Z = #D > 8
		const _ = if Y then aa * 20 else 0
		const ad = math.min(_, 160)
		O.Size = UDim2.new(1, 0, 0, ad)
		ac(_, ad)

		O.Position = UDim2.fromOffset(0, if Z then 28 else 0)
		P.Visible = Y and Z
		O.Visible = Y

		const ae = (if Z then 28 else 0) + ad
		N.Size = UDim2.new(1, 0, 0, if Y then ae else 0)

		
		const af = if Y then 24 + ae else 20
		if B then B(af) end
		

		const ag = f:Create(I, h.LayoutTween, {
			Size = UDim2.new(I.Size.X.Scale, I.Size.X.Offset, 0, af),
		})
		ag:Play()
	end

	const function ad(ae, af)
		if S ~= ae then
			S = ae
			W()
		end

		if af and z then
			z(w, ae)
		end
	end

	const function ae(af)
		const ag = V(af)

		if F then
			const Y = if type(S) == "table" then table.clone(S) else {}
			Y[af] = if G == ag then true else nil
			ad(Y, true)
		else
			X(false)

			if H then
				if z then
					z(w, af)
				end
			elseif not ag then
				ad(af, true)
			end
		end
	end

	if C.Values or #D > 8 then
		P:GetPropertyChangedSignal"Text":Connect(function()
			if Q then
				R = string.lower(P.Text)
				ab()
				ac(aa * 20, O.Size.Y.Offset)
			end
		end)

		P.FocusLost:Connect(function(af)
			if af and Q and not F then
				for ag, Y in T do
					if Y.Visible then
						ae(D[ag])
						break
					end
				end
			end
		end)
	end

	W()
	local af = true

	J.Activated:Connect(function()
		if Q then
			X(false)
			return
		end

		if C.Values then
			const ag = C.Values()
			const Y = t(ag, C.Start)

			local Z = #Y ~= #D
			if not Z then
				for _, ah in Y do
					if D[_] ~= ah then
						Z = true
						break
					end
				end
			end

			if Z then
				D = Y
				af = true
			end
		end

		if af then
			const ag = #D > 8
			const ah= {}

			for Y, Z in T do
				ah[Z.Name] = Z
			end

			table.clear(T)
			table.clear(U)

			for Y, Z in D do
				if ag then
					U[Y] = string.lower(Z)
				end

				const _ = ah[Z]
				if _ then
					_.LayoutOrder = Y
					T[Y] = _
					ah[Z] = nil
				else
					const ai = s()
					T[Y] = ai

					ai.Name = Z
					h.BindMainColor(ai)
					ai.LayoutOrder = Y
					ai.Parent = O

					if C.Field or C.Planter or C.Drives then
						
						const aj = if C.Field then o[Z]
							elseif C.Planter then p[Z]
							else q[Z]

						if aj then
							const ak = Instance.new"ImageLabel"							
ak.BackgroundTransparency = 1
							ak.Image = aj
							ak.Position = UDim2.new(0, if V(Z) then 20 else 5, 0.5, -7.5)
							ak.Size = UDim2.fromOffset(15, 15)
							ak.ZIndex = 2
							ak.Parent = ai
						end
					end

					
					ai.MouseEnter:Connect(function() ai.BackgroundTransparency = 0 end)
					ai.MouseLeave:Connect(function() ai.BackgroundTransparency = 1 end)
					

					ai.Activated:Connect(function()
						ae(Z)
					end)
				end
			end

			
			for ai, aj in ah do aj:Destroy() end
			af = false
			W()
		end

		if #D > 0 then
			ab()
			X(true)
		end
	end)

	const ag = d.GetEvents(w)

	ag.Update = function(ah)
		if not H then
			ad(ah)
		end
	end
	ag.DropdownClose = function()
		X(false)
	end

	I.Parent = u
	return I
end
end a.aq=function()local aa=a.cache.aq if not aa then aa={c=b()}a.cache.aq=aa end return aa.c end end do local function aa()a.b()

const ac = a.h()
const ad = a.d()
.StickerTypes

const ae = a.P()
const af = a.ab()
const ag = a.aq()

const ah = a.a()
const ai = ah.TextService
const aj = ah.TweenService
const ak = ah.GuiService

const b = 4
const c = UDim2.fromScale(1, 1)
const d = UDim2.fromScale(1.3, 1.3)
local e = 0










return function(f, g)	
const h = g == "stacker"
	const i = if h then "stacker_stickers" else "discard_stickers"

	const j = f.Screen
	const k = af(j, f.Main, if h then "Stacker Stickers" else "Discard Stickers")

	const l = k.Box
	const m = l.TextBox

	const n= {}
	for o, p in ad do
		if
			p.CosmeticType == "Sticker"
			and not (p.Test or p.System or p.HiddenFromIndex)
			and not string.find(o, "Star Sign", 1, true)
			and (not h or p.StackBuffDesc)
		then
			table.insert(n, o)
		end
	end

	table.sort(n, function(o, p)
		const q = ad[o].SortID or math.huge
		const r = ad[p].SortID or math.huge
		return if q == r then o < p else q < r
	end)

	const o = Instance.new"Frame"	
o.AutomaticSize = Enum.AutomaticSize.XY
	o.BackgroundTransparency = 1
	o.LayoutOrder = 2
	o.Parent = l

	const p = Instance.new"UIGridLayout"	
p.CellSize = UDim2.fromOffset(52, 52)
	p.CellPadding = UDim2.fromOffset(4, 4)
	p.FillDirectionMaxCells = 20
	p.HorizontalAlignment = Enum.HorizontalAlignment.Center
	p.SortOrder = Enum.SortOrder.LayoutOrder
	p.Parent = o

	const q = Instance.new"TextLabel"	
q.BackgroundColor3 = Color3.fromRGB(1, 1, 1)
	q.BackgroundTransparency = 0.3
	q.BorderSizePixel = 0
	q.Font = Enum.Font.Highway
	q.TextColor3 = Color3.new(1, 1, 1)
	q.TextSize = 20
	q.TextWrapped = true
	q.Visible = false
	q.ZIndex = 10
	ae.AddCorner(q, 4)
	ae.AddPadding(q, { Left = 5, Right = 5, Top = 3, Bottom = 3 })
	q.Parent = j

	const function r(s)
		aj:Create(s.Icon, ae.Tween10, { Size = c }):Play()
		q.Visible = false
	end

	const function s(t)
		aj:Create(t.Icon, ae.Tween16, {
			Size = d,
		}):Play()

		const u = if t.Buff then `{t.Name}\n{t.Buff}` else t.Name
		const v = ai:GetTextSize(u, q.TextSize, q.Font, Vector2.new(500, 200))
		q.Size = UDim2.fromOffset(v.X + 10, v.Y + 6)

		const w = t.Button
		const x = ak:GetGuiInset()
		const y = w.AbsolutePosition + x

		q.Position = UDim2.fromOffset(
			y.X + w.AbsoluteSize.X / 2 - q.Size.X.Offset / 2,
			y.Y - q.Size.Y.Offset - b
		)

		q.Text = u
		q.Visible = true
	end

	const t= {}
	local u = "All"

	const function v()
		const w = ac.Values[i]
local _=type(w) == "table"
		
const x = string.lower(m.Text)

		for y, z in t do
			const A = w[z.Name] == true
			const B = string.find(z.SearchName, x, 1, true) ~= nil

			const C = B
				and (u == "All" or u == "Enabled" and A or u == "Disabled" and not A)

			z.Check.Visible = A
			z.Button.Visible = C
		end
	end

	e += 1
	const w = `sticker_modal_filter_{e}`

	ag(l, "Filter", w, { "All", "Enabled", "Disabled" }, u, function(x, y)
		if type(y) == "string" then
			u = y
			l.CanvasPosition = Vector2.zero
			v()
		end
	end, { Width = 150 })

	for x, y in ad do
		if
			y.CosmeticType ~= "Sticker"
			or y.Test
			or y.System
			or y.HiddenFromIndex
			or string.find(x, "Star Sign", 1, true)
		then
			continue
		end

		const z = Instance.new"ImageButton"		
z.BackgroundTransparency = 1
		z.LayoutOrder = y.SortID

		const A = Instance.new"ImageLabel"		
A.AnchorPoint = Vector2.new(0.5, 0.5)
		A.BackgroundTransparency = 1
		A.Image = y.Image
		A.Position = UDim2.fromScale(0.5, 0.5)
		A.Size = c
		A.Parent = z

		const B = Instance.new"TextLabel"		
B.AnchorPoint = Vector2.new(1, 1)
		B.BackgroundTransparency = 1
		B.TextScaled = true
		B.Text = "✅"
		B.Position = UDim2.fromScale(1, 1)
		B.Size = UDim2.fromScale(0.3, 0.3)
		B.Parent = z
		B.ZIndex = 2

		const C= {
			Button = z,
			Icon = A,
			Check = B,

			Name = x,
			SearchName = string.lower(x),
			Buff = y.StackBuffDesc,
		}

		t[x] = C
		z.Parent = o

		z.MouseEnter:Connect(function()
			s(C)
		end)

		z.MouseLeave:Connect(function()
			r(C)
		end)

		z.Activated:Connect(function()
			const D = ac.Values[i]
local _=type(D) == "table"
			
const E = table.clone(D)
			E[x] = not E[x] or nil
			ac.Set(i, E)
		end)
	end

	m:GetPropertyChangedSignal"Text":Connect(function()
		l.CanvasPosition = Vector2.zero
		v()
	end)

	const x = ac.Subscribe(i, v)
	v()

	k.Instance.Destroying:Once(function()
		x()
		q:Destroy()
	end)

	return k.Instance
end
end a.ar=function()local ab=a.cache.ar if not ab then ab={c=aa()}a.cache.ar=ab end return ab.c end end do local function aa()





const ab= {
	{ title = "Bear morph", value = "morph" },
	{ title = "Baby love", value = "love" },
	{ title = "Scorching star aura", value = "scorching" },
	{ title = "Inspire", value = "inspire" },
	{ title = "Focus", value = "focus" },
	{ title = "Red boost", value = "red" },
	{ title = "Blue boost", value = "blue" },
	{ title = "Duped tokens in field", value = "duped" },
	{ title = "Marks in field", value = "marks" },
}

return ab
end a.as=function()local ab=a.cache.as if not ab then ab={c=aa()}a.cache.as=ab end return ab.c end end do local function aa()a.b()

const ac = a.am()
const ad = a.as()

const ae= {}
const af = "smiley_"

for ag, ah in ad do
	const ai = ah.title
	const aj = ah.value

	const ak= {
		ac.Switch(ai, af .. aj, false),
	}

	if aj ~= "love" and aj ~= "morph" then
		const b = if aj == "scorching" then 1 else 0
		const c = if aj == "scorching" then 250 else 10
		const d = if aj == "scorching" then 100 else 2

		
		table.insert(ak, ac.Slider("Minimum", af .. aj .. "_min", b, c, d, {
			Scale = true,
			Indent = true,
			ShowIf = { Id = af .. aj }
		}))
	end

	table.insert(ae, ac.Folder(ai, ak))
end

return ac.Tab("Smiley Conditions", "", ae)
end a.at=function()local ab=a.cache.at if not ab then ab={c=aa()}a.cache.at=ab end return ab.c end end do local function aa()a.b()

const ac = a.h()
const ad = a.af()
const ae = a.P()

local af

return function(ag, ah, ai, aj)
	if not af then
		const ak = Instance.new"TextLabel"		
af = ak

		ak.BackgroundTransparency = 1
		ak.Font = Enum.Font.GothamMedium
		ak.TextColor3 = Color3.new(1, 1, 1)
		ak.TextSize = 13
		ak.TextXAlignment = Enum.TextXAlignment.Left
		ak.Size = UDim2.new(1, 0, 0, 17)
	end

	const ak = af:Clone()
	ak.Text = ah

	if ai then
		ac.GetEvents(ai).Update = function(b)
			if type(b) == "string" then
				ak.Text = b
			end
		end
	end

	local b = ak
	if aj and aj.Indent then
		b = Instance.new"Frame"		
b.BackgroundTransparency = 1
		b.Size = ak.Size

		const c = Instance.new"ImageLabel"		
c.BackgroundTransparency = 1
		c.Image = ae.IndentIcon
		c.Position = UDim2.fromOffset(5, 2.5)
		c.Size = UDim2.fromOffset(12, 12)
		c.Parent = b

		ak.Position = UDim2.fromOffset(22, 0)
		ak.Size = UDim2.new(1, -22, 1, 0)
		ak.Parent = b
	end

	ad.Bind(b, aj and aj.ShowIf)
	b.Parent = ag
	return ak
end
end a.au=function()local ab=a.cache.au if not ab then ab={c=aa()}a.cache.au=ab end return ab.c end end do local function aa()a.b()

const ac = a.h()
const ad = a.at().Children

const ae = a.ab()
const af = a.ao()
const ag = a.ag()
const ah = a.au()

const ai = a.af()
const aj = a.P()
const ak = aj.AddListLayout

const b = 4
local c

const function d(e, f, g)
	ac.Set(e, f, g)
end

return function(e)
	if c then
		c:Destroy()
		c = nil
		return
	end

	const f = ae(e.Screen, e.Main, "Smiley Conditions")
	c = f.Instance

	const g = f.Box
	g.TextBox:Destroy()

	for h, i in ad do
		const j = i.Children

		if not j or #j == 0 then
			continue
		end

		const k = Instance.new"Frame"		
k.AutomaticSize = Enum.AutomaticSize.Y
		k.BackgroundTransparency = 1
		k.Size = UDim2.new(1, -20, 0, 0)
		ak(k, b)
		k.Parent = g

		if h == 1 then
			const l = ah(k, "Will always collect if smiley expires in less than 6 seconds")
			l.AutomaticSize = Enum.AutomaticSize.Y
			l.TextWrapped = true
		end

		for l, m in j do
			const n = m.Kind

			if n == "switch" or n == "slider" then
				const o = m.ID
				const p = ac.Values[o]
				local q
				
if n == "switch" then
					q = ag(k, m.Title, o, p == true, d, m.Options)
					
				elseif n == "slider" then
					
					const r = if type(p) == "number" then p else m.Default or m.Min
					q = af(k, m.Title, o, m.Min, m.Max, r, d, m.Options)
				end

				q.Size = UDim2.new(1, 0, 0, 20)
			end
		end

		local l		
local m = false

		const function n()
			if m then
				return
			end

			m = true
			task.defer(function()
				m = false

				if k.Parent then
					l(true)
				end
			end)
		end

		l = ai.Track(k, n).ApplyPending
	end

	f.Instance.Destroying:Once(function()
		c = nil
	end)
end
end a.av=function()local ab=a.cache.av if not ab then ab={c=aa()}a.cache.av=ab end return ab.c end end do local function aa()
const ab = a.am()
const ac = a.ah()

const ad= {}
for ae, af in ac do
	table.insert(ad, af.Name)
end

return ab.Tab("Duped Tokens", "", {
	ab.Folder("Duped Tokens", {
		ab.Dropdown("Allowed Duped Tokens", "duped_tokens_wl", ad, {
			Inspire = true,
			Scratch = true,
			["Festive Mark"] = true,
		}, {
			Multiple = true,
		}),
	}),
})
end a.aw=function()local ab=a.cache.aw if not ab then ab={c=aa()}a.cache.aw=ab end return ab.c end end do local function aa()a.b()

const ac = a.am()
const ad = a.d()
.MemoryMatchGameTypes

const ae= {}

for af, ag in ad do
	const ah = ac.Folder(af, {
		ac.Dropdown("Blacklisted Items", `memorymatch_bl_{af}`, {}, nil, {
			Multiple = true,
			Width = 250,
		}),
	})

	table.insert(ae, ah)
end

return ac.Tab("Memory Match Items Blacklist", "", ae)
end a.ax=function()local ab=a.cache.ax if not ab then ab={c=aa()}a.cache.ax=ab end return ab.c end end do local function aa()const ab = a.am()

return ab.Tab("Stickers", "", {
	ab.Folder("Stickers", {
		ab.Dropdown("Stacker Stickers", "stacker_stickers", {}, nil, { Multiple = true }),
		ab.Dropdown("Discard Stickers", "discard_stickers", {}, nil, { Multiple = true }),
	}),
})end a.ay=function()local ab=a.cache.ay if not ab then ab={c=aa()}a.cache.ay=ab end return ab.c end end do local function aa()
return {
	
	Changelogs = a.ad(),

	DupedTokens = a.ai(),
	MemoryMatch = a.ak(),
	Materials = a.ap(),
	Stickers = a.ar(),
	Smiley = a.av(),

	Schemas = {
a.aw(),
a.ax(),
a.an(),
a.ay(),
a.at(),
	},
}
end a.az=function()local ab=a.cache.az if not ab then ab={c=aa()}a.cache.az=ab end return ab.c end end do local function aa()a.b()

const ac = a.az()

const ad = a.h()
const ae = ad.State
const af = ad.OnChange

return function(ag)
	const function ah(ai)
		ag.SetTitle(if type(ai) == "string" then ai else nil)
	end

	af("window_title", ah)
	ah(ae.window_title)

	af("duped_tokens_open", function()
		ac.DupedTokens(ag)
	end)

	af("duped_tokens_open", function()
		ac.DupedTokens(ag)
	end)

	af("smiley_open", function()
		ac.Smiley(ag)
	end)

	af("memorymatch_bl_open", function()
		ac.MemoryMatch(ag)
	end)

	af("materials_open", function()
		ac.Materials(ag)
	end)

	af("sticker_stacker_open", function()
		ac.Stickers(ag, "stacker")
	end)

	af("sticker_discard_open", function()
		ac.Stickers(ag, "discard")
	end)

	af("changelogs_open", function()
		ac.Changelogs(ag)
	end)
end
end a.aA=function()local ab=a.cache.aA if not ab then ab={c=aa()}a.cache.aA=ab end return ab.c end end do local function aa()a.A()
a.I()
a.J()
a.K()
a.L()
a.M()
a.N()
a.O()
a.T()
a.W()
a.Y()




return a.aA()
end a.aB=function()local ab=a.cache.aB if not ab then ab={c=aa()}a.cache.aB=ab end return ab.c end end do local function aa()const ab = a.am()

return ab.Tab("Home", "rbxassetid://10723415903", {
	ab.Folder("Language", {
		ab.Dropdown("Language", "language", { "English", "Tiếng Việt" }, ab.CurrentLanguage),
	}, { Enabled = true }),

	ab.Folder("Home", {
		ab.Label("Uptime: 00:00:00", "uptime"),
		ab.Label("Server Uptime: 00:00:00", "server_uptime"),
		ab.Label("Session Honey: 0?", "session_honey"),
		ab.Label("Honey Per Hour: 0?", "honey_per_hour"),
		ab.Button("Reset stats", "reset_stats"),
	}, { Enabled = true }),

})
end a.aC=function()local ab=a.cache.aC if not ab then ab={c=aa()}a.cache.aC=ab end return ab.c end end do local function aa()const ab = a.am()
const ac = a.i()const ad = a.d()
.IsBeesmas

return ab.Tab("Farming", "rbxassetid://10723407389", {
	ab.NavBar("Features", {
		ab.Folder("Farming", {
			ab.Dropdown("Field", "field", nil, "Dandelion Field", {
				Field = true,
				Values = ac.List,
			}),
			ab.Switch("Autofarm", "autofarm", false),
			ab.Switch("Auto Dig", "auto_dig", false),
			ab.Switch("Auto Sprinklers", "auto_sprinklers", false),
		}, { Enabled = true }),

		ab.Folder("Face Settings", {
			ab.Switch("Face Balloons During Tidal Surge", "face_balloons", false),
			ab.Switch("Face Golden Balloons During Tidal Surge", "face_gballoons", false),
			ab.Switch("Face Bubbles", "face_bubbles", false),
			ab.Switch("Face Golden Bubbles", "face_gbubbles", false),
			ab.Switch("Face Blooms", "face_blooms", false),
			ab.Switch("Face Center", "face_center", false),
			ab.Switch("Face Fires", "face_fires", false),
			ab.Switch("Refresh Flames", "face_refresh", false, { Indent = true }),
			ab.Dropdown("Face Method", "face_method", { "Shift Lock", "BodyGyro" }, "Shift Lock"),
		}, { Right = true, Enabled_D = true }),

		ab.Folder("Guiding Star Settings", {
			ab.Switch("Farm Guiding Star", "guiding", false),
			ab.Dropdown(
				"Allowed Fields",
				"guidingfieldsbl",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true, Width = 250 }
			),
		}, { Enabled_D = true }),

		ab.Folder("Follow Player", {
			ab.Label"This will not work if both are true:", 
			ab.Label"- Hide other players is enabled",
			ab.Label"- Websocket is disabled",

			ab.Dropdown("Follow Player", "follow", nil, "None", { Start = "None" }),
			ab.Dropdown(
				"Allowed Fields",
				"follow_fields_bl",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			ab.Switch("Place Sprinkler Only", "follow_sprinkler_only", false),
		}),

		ab.Folder("Badges", {
			ab.Switch("Farm Badges", "badges", false),
			ab.Dropdown(
				"Allowed Badges",
				"badges_bl",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			ab.Dropdown("Priority", "badges_prio", {
				"Highest Level",
				"Lowest Level",
				"Lowest Pollen Needed",
			}, "Lowest Pollen Needed"),
			ab.Switch("Auto Claim Badges", "badges_claim", false),
		}),
	}),
	ab.NavBar("Tokens", {
		ab.Folder("Tokens", {
			ab.Switch("Farm Digital Smiley", "smiley", true, { Settings = "smiley_open" }),
			ab.Switch("Farm Digital Duped Tokens", "duped_tokens", false, { Settings = "duped_tokens_open" }),

			ab.Switch("Farm Honey Tokens", "honey_tokens", false),
			ab.Button("Configure Token Priority", "priority_tokens_open"),
		}, { Enabled = true }),

		ab.Folder("Farm Settings", {
			ab.Switch("Auto Gummy Star", "gummy_star", true),

			ab.Switch("Farm Blooms", "blooms", false),
			ab.Switch("Farm Petals", "petals", true),

			ab.Switch("Farm Fuzz Bombs", "fuzzbombs", false),
			ab.Switch("Farm Leaves", "leaves", false),
			ab.Switch("Farm Marks", "marks", false),

			ab.Switch("Farm Under Clouds", "clouds", true),
			ab.Switch("Farm Under Balloons", "balloons", false),
		}, { Right = true, Enabled_D = true }),

		ab.Folder("Red", {
			ab.Switch("Auto Scorching Star (0 = no limit)", "scorching", true),
			ab.Slider("Maximum Scorching Score", "scorching_score", 0, 250, 250, {
				Indent = true,
				ShowIf = { Id = "scorching" },
			}),

			ab.Switch("Auto Line Up X-Flame (When >= 18)", "xflame", false),
			ab.Slider("Minimum Scorching Tokens To Line Up", "xflame_tokens", 0, 29, 25, {
				Indent = true,
				ShowIf = { Id = "xflame" },
			}),

			ab.Switch("Farm Fires", "flames", false),
			ab.Switch("Farm Precise", "precise", true),

			ab.Switch("Farm Precise Mark", "precise_mark", true, {
				Indent = true,
				ShowIf = { Id = "precise" },
			}),
			ab.Switch("Stand In Mark To Build Scorching Boost Tokens", "precise_mark_stand", false, {
				Indent = true,
				ShowIf = { Id = "precise" },
			}),
		}, { Enabled_D = true }),

		ab.Folder("Blue", {
			ab.Switch("Auto Pop Star", "pop_star", true),
			ab.Switch("Farm Bubbles", "bubbles", false),
		}, { Enabled_D = true }),

		ab.Folder("Coconuts & Showers", {
			ab.Switch("Farm Combo Coconuts", "combo", true),
			ab.Switch("Change Field (Alt)", "combo_field", false, { Indent = true }),
			ab.Slider("Maximum Combo Amount", "combo_amount", 1, 100, 100),
			ab.Label"Set this to 100 to always farm",

			ab.Switch("Farm Coconuts", "coconuts", true),
			ab.Switch("Farm Showers", "showers", true),
		}, { Right = true, Enabled_D = true }),
	}),

	ab.NavBar("Convert", {
		ab.Folder("Convert Settings", {
			ab.Switch("Convert Honey", "convert_honey", true),
			ab.Slider("Convert Honey At", "convert_honey_at", 1, 100, 100, {
				Indent = true,
				ShowIf = { Id = "convert_honey" },
			}),

			ab.Switch("Wait Before Converting", "convert_wait", false),
			ab.Slider("Time To Wait (seconds)", "convert_wait_time", 1, 60, 15, {
				Indent = true,
				ShowIf = { Id = "convert_wait" },
			}),

			ab.Switch("Stand In Precise Crosshair", "convert_precise_stand", true),
			ab.Slider("Stand In Precise Crosshair At", "convert_precise_stand_at", 1, 100, 75, {
				Indent = true,
				ShowIf = { Id = "convert_precise_stand" },
			}),

			ab.Switch("Stand In Coconut To Convert", "convert_coconut_stand", false),
			ab.Slider("Stand In Coconut At", "convert_coconut_stand_at", 1, 100, 85, {
				Indent = true,
				ShowIf = { Id = "convert_coconut_stand" },
			}),
			ab.Switch("Use Coconuts", "convert_coconut_use", false, {
				Indent = true,
				ShowIf = { Id = "convert_coconut_stand" },
			}),
			ab.Slider("Use Coconut At", "convert_coconut_use_at", 1, 100, 85, {
				Indent = true,
				ShowIf = { Id = "convert_coconut_stand" },
			}),

			ab.Switch("Instant Convert", "convert_instant", false),
			ab.Dropdown("Instant Convert Type", "convert_allowed_instants", {
				"Honey Wreath",
				"Micro Converter",
				"Ticket Converters",
				"Whirligig",
			}, nil, { Multiple = true, Width = 250, ShowIf = { Id = "convert_instant" } }),

			ab.Switch("Collect Festive Blessing", "convert_festive_gift", false),
			ab.Switch("Convert Only When In Field", "convert_field", false),
			ab.Switch("Reset When Converting", "convert_reset", false),
		}, { Enabled = true }),

		ab.Folder("Balloon Settings", {
			ab.Switch("Convert Hive Balloon", "convert_balloon", false),
			ab.Slider("Convert Balloon At (blessing minutes)", "convert_balloon_at", 5, 55, 30),
			ab.Switch("Use Enzymes For Converting Balloon", "convert_enzymes", false),

			ab.Switch("Convert Balloon When Bag Full", "convert_balloon_bag", false),
			ab.Switch("Require Max Bubble Bloat", "convert_balloon_bloat", false, {
				Indent = true,
				ShowIf = { Id = "convert_balloon_bag" },
			}),

			ab.Switch("Auto Honey Mask For Balloon", "convert_honey_mask", false),
			ab.Switch("Auto Honey Mask For Honey Wreath", "convert_honey_mask_wreath", false, {
				ShowIf = { Id = ad },
			}),

			
			
			ab.Dropdown("Default Mask", "convert_default_mask", {
				"Demon Mask",
				"Diamond Mask",
				"Gummy Mask",
				"Bubble Mask",
				"Fire Mask",
			}, "Diamond Mask", { Width = 250 }),
		}, { Right = true, Enabled_D = true }),

		ab.Folder("Beesmas Settings", {
			ab.Switch("Maintain Cool Breeze When Converting", "convert_cool_breeze", false),
			ab.Switch("Use Snowflake To Convert", "convert_snowflake", false),
			ab.Slider("Use Snowflake At", "convert_snowflake_at", 1, 100, 95, {
				Indent = true,
				ShowIf = { Id = "convert_snowflake" },
			}),
		}, { Right = true, Enabled_D = true, ShowIf = { Id = ad } }),
	}),

	ab.NavBar("Sprouts & Puffs", {
		ab.Folder("Sprout Settings", {
			ab.Switch("Farm Sprouts", "sprouts_enabled", false),
			ab.Dropdown(
				"Allowed Fields",
				"sprouts_fields_bl",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			ab.Dropdown("Sprout Rarity", "sprouts_rarity_bl", {
				"Basic",
				"Rare",
				"Moon",
				"Gummy",
				"Epic+",
			}, nil, { Multiple = true, Blacklist = true }),

			ab.Switch("Auto Plant Sprouts", "sprouts_plant", false),
			ab.Switch("Day Only", "sprouts_plant_day", false, { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
			ab.Switch("Night Only", "sprouts_plant_night", false, { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
			ab.Switch("Collect Tokens", "sprouts_collect", true, { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
			ab.TextBox("Amount To Plant", "sprouts_amount", nil, {
				Number = true,
				Width = 178,
				Indent = true,
				ShowIf = { Id = "sprouts_plant" },
			}),
			ab.Label("Amount Left: 0?", "sprouts_left", { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
		}, { Enabled = true }),

		ab.Folder("Puffshrooms", {
			ab.Switch("Farm Puffshrooms", "puffs_enabled", false),
			ab.Switch("High Level Priority", "puffs_high_lvl_priority", false),
			ab.Switch("Maintain 100x Blessing", "puffs_maintain", false),
			ab.Slider("Minimum Level", "puffs_min_lvl", 1, 30, 1),
			ab.Slider("Maximum Level", "puffs_max_lvl", 1, 30, 15),
			ab.Slider("Minimum Time (seconds)", "puffs_min_time", 1, 60, 30),

			ab.Dropdown("Minimum Rarity", "puffs_min_rarity", {
				"Common",
				"Rare",
				"Epic",
			}, "Common"),

			ab.Dropdown(
				"Allowed Fields",
				"puffs_fields_bl",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			ab.Dropdown(
				"Priority Fields",
				"puffs_priority_fields",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true }
			),
		}, { Right = true, Enabled_D = true }),
	}),
})
end a.aD=function()local ab=a.cache.aD if not ab then ab={c=aa()}a.cache.aD=ab end return ab.c end end do local function aa()const ab = a.am()
const ac = a.d()
.IsBeesmas

return ab.Tab("Combat", "rbxassetid://10734975692", {
	ab.Folder("Combat", {
		
		

		ab.Switch("Auto Stingers", "stingers", false),
		ab.Dropdown("Stingers Whitelist", "stingers_wl", {
			"Ant Challenge",
			"Coconut Crab",
			"Commando Chick",
			"King Beetle",
			"Mondo Chick",
			"Robo Party",
			"Snowbear",
			"Stick Bug",
			"Stump Snail",
			"Tunnel Bear",
		}, nil, { Multiple = true, Indent = true, ShowIf = { Id = "stingers" } }),

		ab.Switch("Auto Star Saw", "starsaw", false),
		ab.Dropdown("Star Saw Whitelist", "starsaw_wl", {
			"Ant Challenge",
			"Commando Chick",
			"Mondo Chick",
			"Robo Party",
			"Snowbear",
			"Stick Bug",
			"Stump Snail",
		}, nil, { Multiple = true, Indent = true, ShowIf = { Id = "starsaw" } }),
	}, { Enabled = true }),

	ab.Folder("Boss Timers", {
		ab.Label("Commando Chick: 0?", "boss_commando"),
		ab.Label("Coconut Crab: 0?", "boss_crab"),
		ab.Label("Tunnel Bear: 0?", "boss_tunnel"),
		ab.Label("King Beetle: 0?", "boss_king"),
		ab.Label("Stump Snail: 0?", "boss_snail"),
	}, { Right = true, Enabled_D = true }),

	ab.Folder("Bosses", {
		ab.Switch("Wait For Baby Love", "baby_love", false),
		ab.Switch("Farm Baby Love", "baby_love_farm", false, { Indent = true }),
		ab.Switch("Auto Kill Tunnel Bear", "tunnel_bear", false),
		ab.Switch("Auto Kill King Beetle", "king_beetle", false),
		ab.Switch("Auto King Beetle Amulet", "amulet_kb", false),
		ab.Switch("Auto Keep Old", "amulet_kb_old", false),
		ab.Button("Configure Amulet", "amulet_kb_open"),
	}),

	ab.Folder("Monsters", {
		ab.Switch("Auto Avoid Mobs", "avoid_mobs", true),
		ab.Switch("Auto Kill Aphid", "aphid", true),
		ab.Switch("Auto Kill Ladybug", "ladybug", false),
		ab.Switch("Auto Kill Rhino Beetle", "beetle", false),
		ab.Switch("Auto Kill Spider", "spider", false),
		ab.Switch("Auto Kill Mantis", "mantis", false),
		ab.Switch("Auto Kill Scorpion", "scorpion", false),
		ab.Switch("Auto Kill Werewolf", "werewolf", false),
	}),

	ab.Folder("Vicious Bee", {
		ab.Switch("Auto Kill Vicious Bee", "vicious", false),
		ab.Switch("Daily Reward Only", "vicious_daily", false, { Indent = true }),
		ab.Switch("Gifted Vicious Only", "vicious_gifted", false, { Indent = true }),
		ab.Switch("Ignore Daily If Gifted", "vicious_ignore", false, { Indent = true }),
		ab.Slider("Min Level", "vicious_min", 1, 12, 1),
		ab.Slider("Max Level", "vicious_max", 1, 12, 12),
	}),

	ab.Folder("Windy Bee", {
		ab.Switch("Auto Kill Windy Bee", "windy", false),
		ab.Slider("Min Level", "windy_min", 1, 25, 1),
		ab.Slider("Max Level", "windy_max", 1, 25, 25),
		ab.Switch("Stop Farming Degraded Loot", "windy_degrade", false),
		ab.Slider("Max Daily Kills", "windy_max_kills", 1, 20, 5),
		ab.Switch("Auto Donate Cloud Vials", "vials_donate", false, { Tooltip = "Donates all Cloud Vials at the Wind Shrine once the minimum is reached" }),
		ab.Slider("Min Amount To Donate", "vials_min", 1, 10, 5),
	}, { Right = true }),

	ab.Folder("Coconut Crab", {
		ab.Switch("Auto Kill Coconut Crab", "crab", false),
		ab.Switch("Auto Oil", "crab_oil", false),
	}),

	
	

	


ab.Folder("Mondo Chick", {
		ab.Switch("Auto Kill Mondo Chick", "mondo", false),
		ab.Switch("Collect Mondo Chick Loot", "mondo_loot", false),
		ab.Slider("Time To Kill Mondo Chick At (minutes)", "mondo_time", 1, 15, 15),
		ab.Switch("Prepare To Kill Mondo Chick", "mondo_prep", false),
		ab.Slider("Time Before Spawning (seconds)", "mondo_prep_time", 1, 60, 20),
	}),

	ab.Folder("Stump Snail", {
		ab.Switch("Train Stump Snail", "snail", false),
		ab.Switch("Auto Shell Amulet", "amulet_snail", false),
		ab.Switch("Auto Keep Old", "amulet_snail_old", false),
		ab.Button("Configure Amulet", "amulet_snail_open"),
	}, { Right = true }),

	ab.Folder("Stick Bug", {
		ab.Switch("Auto Stick Bug", "quest_stickbug", false),
	}, { Right = true }),

	ab.Folder("Ant Challenge", {
		ab.Switch("Auto Ant Challenge", "ant", false),
		ab.Switch("Auto Buy Ant Pass", "ant_buy_pass", false),
		ab.Switch("Auto Ant Amulet", "amulet_ant", false),
		ab.Switch("Auto Keep Old", "amulet_ant_old", false),
		ab.Button("Configure Amulet", "amulet_ant_open"),
	}, { Right = true }),

	ab.Folder("Beesmas", {
		ab.Switch("Auto Snowbear", "snowbear", false),
		ab.Switch("Auto Robo Party", "roboparty", false),
		ab.Switch("Auto Spawn Robo Party", "roboparty_spawn", false),
		ab.Dropdown("Mobs To Kill", "roboparty_mobs_bl", {
			"Party Cogmower",
			"Party Cogturret",
			"Party Mechsquito",
			"Party Mega Mechsquito",
		}, nil, { Multiple = true, Blacklist = true }),
	}, { Right = true, ShowIf = { Id = ac } }),
})
end a.aE=function()local ab=a.cache.aE if not ab then ab={c=aa()}a.cache.aE=ab end return ab.c end end do local function aa()
const ab = a.am()
const ac = a.i()
const ad = a.d()
.IsBeesmas

return ab.Tab("Quests", "rbxassetid://10709781824", {
	ab.Folder("Quests", {
		ab.Switch("Auto Complete Quests", "quest_enabled", false),
		ab.Dropdown("Auto Claim Quests", "quest_claim", {
			"Bee Bear",
			"Black Bear",
			"Brown Bear",
			"Bucko Bee",
			"Dapper Bear",
			"Honey Bee",
			"Mother Bear",
			"Onett",
			"Panda Bear",
			"Polar Bear",
			"Riley Bee",
			"Science Bear",
			"Spirit Bear",
		}, nil, { Multiple = true }),
	}, { Enabled = true }),

	ab.Folder("Robo Bear Repair", {
		ab.Switch("Auto Robo Bear Repair", "robo_repair", false),
		ab.Label"Chuỗi 4 Drive: White, Red, Blue, Glitched. Bật là chiếm ưu tiên.",
	}, { Enabled = true }),

	ab.Folder("Quest Settings", {
		ab.Dropdown(
			"Best Blue Field",
			"quest_best_blue_field",
			nil,
			"Auto",
			{ Field = true, Start = "Auto", Width = 250, Values = ac.ListBlue }
		),
		ab.Dropdown(
			"Best Red Field",
			"quest_best_red_field",
			nil,
			"Auto",
			{ Field = true, Start = "Auto", Width = 250, Values = ac.ListRed }
		),
		ab.Dropdown(
			"Best White Field",
			"quest_best_white_field",
			nil,
			"Auto",
			{ Field = true, Start = "Auto", Width = 250, Values = ac.ListWhite }
		),

		ab.Dropdown("Goo Method", "quest_goo_method", {
			"Passive",
			"Gumdrops",
		}, "Gumdrops"),

		ab.Switch("Do Xmas Quests", "quest_xmas", false, { ShowIf = { Id = ad } }),
		ab.Switch("Prioritise Xmas Quests", "quest_xmas_prio", false, {
			ShowIf = { Id = ad },
			Tooltip = "Xmas quests and Bee Bear claim go first",
		}),
		ab.Switch("Farm Pollen", "quest_pollen", true),
		ab.Switch("Farm Goo", "quest_goo", true),
		ab.Switch("Farm Mobs", "quest_mobs", true),
		ab.Switch("Farm Ants", "quest_ants", false, { Tooltip = "This uses the settings in Combat > Ant Challenge" }),
		ab.Switch("Farm Rage Tokens", "quest_rage_tokens", true),
		ab.Switch("Farm Puffshrooms", "quest_puffs", true),
		ab.Switch("Farm Petals", "quest_petals", false),
		ab.Switch("Farm Near Blooms", "quest_near_blooms", false, { Indent = true }),
		ab.Switch("Do Duped Tokens", "quest_duped_tokens", false),
		ab.Switch("Do Wind Shrine", "quest_windshrine", false),
		ab.Switch("Do Memory Match", "quest_memory_match", true),
		ab.Switch("Share Jelly Beans", "quest_share_beans", false),
		ab.Switch("Craft Items", "quest_craft", false),
		ab.Switch("Use Items", "quest_items", false),
		ab.Switch("Use Toys", "quest_toys", false),
		ab.Switch("Use Tools", "quest_tools", false),

		ab.Switch("Plant Planters", "quest_planters", false),
		ab.Dropdown("Allowed Planters", "quest_allowed_planters", {
			"Paper Planter",
			"Plastic Planter",
			"Candy Planter",
			"Red Clay Planter",
			"Blue Clay Planter",
			"Tacky Planter",
			"Pesticide Planter",
			"Petal Planter",
			"Heat-Treated Planter",
			"Hydroponic Planter",
			"The Planter Of Plenty",
		}, nil, { Planter = true, Multiple = true, Width = 250 }),

		ab.Switch("Prioritise Bears", "quest_bear_priority", false, {
			Tooltip = "Order claim/feed/planter work by bear preset",
		}),
		ab.Button("Configure Bear Priority", "quest_bear_priority_open"),
	}, { Right = true, Enabled_D = true }),

	ab.Folder("Main Quest Toggles", {
		ab.Switch("Auto Bee Bear", "quest_beebear", false, { ShowIf = { Id = ad } }),
		ab.Switch("Auto Gummy Bear", "quest_gummybear", false),
		ab.Switch("Auto Black Bear", "quest_blackbear", false),
		ab.Switch("Auto Mother Bear", "quest_motherbear", false),
		ab.Switch("Auto Panda Bear", "quest_pandabear", false),
		ab.Switch("Auto Science Bear", "quest_sciencebear", false),
		ab.Switch("Auto Dapper Bear", "quest_dapperbear", false),
		ab.Switch("Auto Onett", "quest_onett", false),
		ab.Switch("Auto Spirit Bear", "quest_spiritbear", false),
	}),

	ab.Folder("Repeatable Quest Toggles", {
		ab.Switch("Auto Black Bear", "quest_blackbear2", false),
		ab.Switch("Auto Brown Bear", "quest_brownbear", false),
		ab.Switch("Auto Bucko Bee", "quest_buckobee", false),
		ab.Switch("Auto Riley Bee", "quest_rileybee", false),
		ab.Switch("Auto Honey Bee", "quest_honeybee", false),
		ab.Switch("Auto Polar Bear", "quest_polarbear", false),
	}),

	ab.Folder("Feed Settings", {
		ab.Switch("Feed Bees", "quest_feed_bees", false, {
			Tooltip = "Needs Auto Complete Quests + the bear toggle on",
		}),
		ab.Switch("Level Up Bees", "quest_level_bees", false),
		ab.Switch("Purchase Treats To Level Up", "quest_treats", false, {
			Tooltip = "Buy the Treat deficit for Level Up Bees quests",
		}),
		ab.Switch("Use Royal Jelly", "quest_rj", false),

		ab.Dropdown("Allowed Bees To RJ", "quest_rj_bee_bl", {
			"BasicBee",
			"BomberBee",
			"BraveBee",
			"BumbleBee",
			"CoolBee",
			"HastyBee",
			"LookerBee",
			"RadBee",
			"RascalBee",
			"StubbornBee",
		}, nil, { Multiple = true, Blacklist = true }),
	}, { Right = true }),
})
end a.aF=function()local ab=a.cache.aF if not ab then ab={c=aa()}a.cache.aF=ab end return ab.c end end do local function aa()a.b()
const ac = a.am()
const ad = a.i()

const ae = {
	"Paper Planter",
	"Ticket Planter",
	"Sticker Planter",
	"Festive Planter",
	"Plastic Planter",
	"Candy Planter",
	"Red Clay Planter",
	"Blue Clay Planter",
	"Tacky Planter",
	"Pesticide Planter",
	"Petal Planter",
	"Heat-Treated Planter",
	"Hydroponic Planter",
	"The Planter Of Plenty",
}

const af = {
	"Plastic Planter",
	"Candy Planter",
	"Red Clay Planter",
	"Blue Clay Planter",
	"Tacky Planter",
	"Pesticide Planter",
	"Heat-Treated Planter",
	"Hydroponic Planter",
	"Petal Planter",
}


const ag = { "None" }
for ah, ai in ae do
	table.insert(ag, ai)
end

const function ah(ai, aj, ak)
	if ak then
		return ac.Dropdown(ai, aj, nil, "Dandelion Field", { Field = true, Width = 250, Values = ad.List })
	end

	return ac.Dropdown(ai, aj, nil, "None", { Field = true, Start = "None", Width = 250, Values = ad.List })
end

const function ai(aj)
	local ak = `planters_manual_planter{aj}_`
	local b= {
		ac.Switch("Auto Harvest", ak .. "harvest", false),
		ac.Switch("Auto Plant", ak .. "plant", false),
	}

	if aj == 1 then
		table.insert(b, ac.Switch("Farm In Field", "planters_manual_farm_field", false))
	end

	table.insert(b, ac.Switch("Don't Harvest Smoking", ak .. "ignore_smoking", false))
	table.insert(
		b,
		ac.Dropdown("Planter", ak .. "planter", ae, "Plastic Planter", { Planter = true, Width = 250 })
	)

	for c = 1, 4 do
		table.insert(
			b,
			ah(`Field {c}`, ak .. "field" .. c, c == 1)
		)
	end

	table.insert(b, ac.Switch("Harvest At Percentage", ak .. "harvest_at_percentage", true))
	table.insert(b, ac.Slider("Harvest At", ak .. "harvest_at", 1, 100, 100))
	table.insert(b, ac.Switch("Harvest After Time", ak .. "harvest_after_time", false))
	table.insert(b, ac.Slider("Time To Harvest (hours)", ak .. "time_to_harvest", 1, 16, 4))

	return ac.Folder(`Planter {aj}`, b, {
		ShowIf = { Id = "planters_method", Value = "Manual" },
	})
end

const function aj(ak)
	local b = `planters_cycles_cycle{ak}_`
	local c= {
		ac.Switch("Harvest At Percentage", b .. "harvest_at_percentage", true),
		ac.Slider("Harvest At", b .. "harvest_at", 1, 100, 100),
		ac.Switch("Harvest After Time", b .. "harvest_after_time", false),
		ac.Slider("Time To Harvest (hours)", b .. "time_to_harvest", 1, 6, 2),
		ac.Switch("Don't Harvest Smoking", b .. "ignore_smoking", false),
	}

	for d = 1, 3 do
		table.insert(c, ac.Space(5))
		table.insert(c, ac.Label(`Planter {d}`))
		table.insert(
			c,
			ac.Dropdown("Planter", b .. "planter" .. d, ag, "None", {
				Planter = true,
				Width = 250,
			})
		)
		table.insert(c, ah("Field", b .. "field" .. d, true))
	end

	return ac.Folder(`Cycle {ak}`, c, {
		ShowIf = { Id = "planters_method", Value = "Cycles" },
	})
end

const ak = {
	"Comforting",
	"Motivating",
	"Satisfying",
	"Refreshing",
	"Invigorating",
}

return ac.Tab("Planters", "rbxassetid://10747362748", {
	ac.Folder("Planters", {
		ac.Switch("Auto Planters", "planters_enabled", false),
		ac.Dropdown("Method", "planters_method", { "Manual", "Nectar", "Cycles" }, "Manual", { Width = 250 }),
	}, { Enabled = true }),

	ac.Folder("Planter Timers", {
		ac.Label("Planter 1: Empty", "planter_timer_1"),
		ac.Label("Planter 2: Empty", "planter_timer_2"),
		ac.Label("Planter 3: Empty", "planter_timer_3"),
	}, { Right = true, Enabled_D = true }),

	ac.Folder(
		"Nectar",
		(function()
			local b= {
				ac.Switch("Farm In Field", "planters_nectar_farm_field", false),
				ac.Switch("Don't Harvest Smoking", "planters_nectar_ignore_smoking", false),
				ac.Switch("Ignore Field Degradation", "planters_nectar_ignore_field_degradation", true),
				ac.Dropdown("Preset", "planters_nectar_preset", { "Blue", "Red", "White", "Custom" }, "Red", {
					Width = 250,
				}),
				ac.Dropdown("Allowed Planters", "planters_nectar_allowed_planters", ae, nil, {
					Multiple = true,
					Width = 250,
				}),
				ac.Dropdown("Allowed Fields", "planters_nectar_fields_bl", ad.AllFields, nil, {
					Field = true,
					Multiple = true,
					Blacklist = true,
					Width = 250,
				}),
				ac.Switch("Harvest At Percentage", "planters_nectar_harvest_atpercentage", false),
				ac.Slider("Harvest At", "planters_nectar_harvest_at", 1, 100, 100),
				ac.Switch("Harvest After Time", "planters_nectar_harvest_after_time", true),
				ac.Slider("Time To Harvest (hours)", "planters_nectar_time_to_harvest", 1, 6, 2),
			}

			for c, d in ak do
				local e = string.lower(d)
				table.insert(b, ac.Switch(`Farm {d} Nectar`, `planters_nectar_{e}`, false))
				table.insert(b, ac.Slider("Priority", `planters_nectar_{e}_p`, 1, 5, c))
				table.insert(b, ac.Slider("Minimum (hours)", `planters_nectar_{e}_min`, 1, 24, 16))
			end

			table.insert(b, ac.Label"Priority 1 is more important")
			return b
		end)(),
		{
			ShowIf = { Id = "planters_method", Value = "Nectar" },
			Enabled_D = true,
		}
	),

	ac.Folder("Monthly Rewards", {
		ac.Label"Warning: deleting atlas/atlasplanters-<player>.json resets monthly timers",
		ac.Switch("Auto Monthly Rewards", "planters_rewards_enabled", false),
		ac.Switch("Farm Swirled Wax", "planters_rewards_swirled", false),
		ac.Dropdown("Swirled Wax Planters", "planters_rewards_swirled_p", af, nil, {
			Planter = true,
			Multiple = true,
		}),
		ac.Switch("Farm Caustic Wax", "planters_rewards_caustic", false),
		ac.Dropdown("Caustic Wax Planters", "planters_rewards_caustic_p", af, nil, {
			Planter = true,
			Multiple = true,
		}),
		ac.Button("Configure Rewards (not done yet)", "planters_rewards_open"),
		ac.Button("Print Timers", "planters_rewards_print_timers"),
	}, { Right = true, Enabled_D = true }),

	ai(1),
	ai(2),
	ai(3),
	aj(1),
	aj(2),
	aj(3),
	aj(4),
	aj(5),
})
end a.aG=function()local ab=a.cache.aG if not ab then ab={c=aa()}a.cache.aG=ab end return ab.c end end do local function aa()
const ab = a.am()
const ac = a.i()
const ad = a.d()
.IsBeesmas



const function ae()	const af= {}
	const ag, ah = pcall(function()
		const ag = game:GetService"ReplicatedStorage":WaitForChild"BeeTypes"		
return require(ag).GetTypes()
	end)
	if ag and type(ah) == "table" then
		for ai in pairs(ah) do
			af[ai] = true
		end
	end
	return af
end

return ab.Tab("Toys", "rbxassetid://10747361919", {
	ab.Folder("Toys", {
		ab.Switch("Auto Toys", "toys_enabled", false),
		ab.Switch(
			"Allow Gather Interrupt",
			"toys_interrupt",
			true,
			{ Tooltip = "If to stop farming when planters or other things are ready" }
		),
		ab.Dropdown("Gather Interrupt Whitelist", "toys_int_wl", {
			"Combat",
			"Planters",
			"Quests",
			"Toys",
		}, nil, { Multiple = true, Width = 250 }),
	}, { Enabled = true }),

	ab.Folder("Miscellaneous", {
		ab.Switch("Auto Honeystorm", "honeystorm", false),
		ab.Switch("Auto Wealth Clock", "wealth_clock", false),
		ab.Switch("Auto Sprout Summoner", "sprout_summoner", false),
		ab.Switch("Auto Meteor Shower", "meteor", false, { Cannon = true }),
	}, { Right = true, Enabled_D = true }),

	ab.Folder("Boosters", {
		ab.Switch("Auto Boosters", "boosters_enabled", false),
		ab.Switch(
			"Require Field Booster",
			"boosters_required",
			false,
			{ Tooltip = "Requires a field booster before using any other boosters" }
		),
		ab.Dropdown(
			"Allowed Fields",
			"boosters_fields_bl",
			nil,
			{},
			{ Field = true, Multiple = true, Blacklist = true, Values = ac.List }
		),
		ab.Dropdown("Allowed Boosters", "boosters_allowed", {
			"Field Booster",
			"Blue Field Booster",
			"Red Field Booster",
			"Loaded Dice",
			"Smooth Dice",
			"Field Dice",
			"Glitter",
		}, nil, { Multiple = true }),

		ab.Slider("Minimum Field Boost To Farm", "boosters_min", 1, 4, 1),
		ab.Slider("Wanted Field Boost", "boosters_wanted", 1, 4, 1),
		ab.Slider("Min Time Left To Roll Dice", "boosters_dice_time", 0, 120, 90),
	}),

	ab.Folder("Beesmas", {
		ab.Switch("Auto Beesmas Feast", "beesmas_feast", false, { ShowIf = { Id = ad } }),
		ab.Switch("Auto Candles", "candles", false),
		ab.Switch("Auto Gingerbread House", "gingerbread_house", false),
		ab.Switch("Auto Onett's Lid Art", "onett_lid_art", false),
		ab.Switch("Auto Samovar", "samovar", false),
		ab.Switch("Auto Stockings", "stockings", false),
		ab.Switch("Auto Snow Machine", "snow_machine", false),
		ab.Button("Check Gingerbread House", "check_gingerbread_house"),
	}, { Right = true }),

	ab.Folder("Gummy Beacon", {
		ab.Switch("Auto Gummy Beacon", "gummy_beacon", false),
		ab.Switch("Auto Activate", "gummy_beacon_activate", false),
		ab.Dropdown(
			"Allowed Fields",
			"gummy_beacon_fields_bl",
			nil,
			{},
			{ Field = true, Multiple = true, Blacklist = true, Values = ac.List }
		),
	}, { Right = true }),

	ab.Folder("Dispensers", {
		ab.Switch("Auto Blueberry Dispenser", "dispenser_blueberry", false, { Group = true }),
		ab.Switch("Auto Honey Dispenser", "dispenser_honey", false, { Group = true }),
		ab.Switch("Auto Strawberry Dispenser", "dispenser_strawberry", false, { Group = true }),
		ab.Switch("Auto Treat Dispenser", "dispenser_treat", false, { Group = true }),
		ab.Switch("Auto Coconut Dispenser", "dispenser_coconut", false),
		ab.Switch("Auto Ant Pass Dispenser", "dispenser_antpass", false),
		ab.Switch("Auto Robo Pass Dispenser", "dispenser_robopass", false),
		ab.Switch("Auto Royal Jelly Dispenser", "dispenser_royaljelly", false, { Cannon = true }),
		ab.Switch("Auto Glue Dispenser", "dispenser_glue", false),
	}),

	ab.Folder("Memory Match", {
		ab.Switch("Auto Memory Match", "memorymatch_basic", false),
		ab.Switch("Auto Mega Memory Match", "memorymatch_mega", false),
		ab.Switch("Auto Night Memory Match", "memorymatch_night", false),
		ab.Switch("Auto Extreme Memory Match", "memorymatch_extreme", false),
		ab.Switch("Auto Winter Memory Match", "memorymatch_winter", false, { ShowIf = { Id = ad } }),
		ab.Button("Configure Item Blacklist", "memorymatch_bl_open"),
	}),

	ab.Folder("Wind Shrine", {
		ab.Switch("Auto Wind Shrine", "windshrine", false),
		ab.Switch("Farm Winds", "winds_farm", false),
		ab.Dropdown(
			"Allowed Fields",
			"winds_fields_bl",
			nil,
			{},
			{ Field = true, Multiple = true, Blacklist = true, Values = ac.List }
		),
		ab.TextBox("Item Name", "windshrine_item", "Gumdrops", { Width = 200 }),
		ab.TextBox("Amount", "windshrine_amount", 1, { Width = 200, Number = true }),
		ab.Button("Check Favour", "windshrine_check_favour"),
	}),

	ab.Folder("Materials", {
		ab.Switch("Auto Materials", "materials", false),
		ab.Button("Configure Materials", "materials_open"),
	}),

	ab.Folder("Stickers", {
		ab.Switch("Auto Sticker Stacker", "stacker", false),
		ab.Switch("Use Tickets If No Sticker", "stacker_tickets", true),
		ab.Button("Configure Stickers", "sticker_stacker_open"),

		ab.Switch("Auto Discard Stickers", "stacker_discard", false, {
			Confirm = "Permanently discard unplaced stickers selected in Configure Stickers (Discard)?",
		}),
		ab.Button("Configure Stickers", "sticker_discard_open"),

		ab.Switch("Auto Sticker Printer", "printer", false),
		ab.Dropdown("Egg Types", "printer_eggs", {
			"Basic Egg",
			"Silver Egg",
			"Gold Egg",
			"Diamond Egg",
			"Mythic Egg",
			"Star Egg",
			"Gifted Silver Egg",
			"Gifted Gold Egg",
			"Gifted Diamond Egg",
			"Gifted Mythic Egg",
		}, nil, { Multiple = true }),
	}),

	ab.Folder("Progression", {
		ab.Label"Documentation and hive features are not done yet",
		ab.Label"Default route is blue.",

		ab.Switch("Auto Progression (not done yet)", "prog", false),
		ab.TextBox("Import Route (not done yet)", "prog_import", nil, { Clear = true, Width = 200 }),
		ab.Button("Export Route (not done yet)", "prog_export"),
		ab.Button("Reset Route (not done yet)", "prog_reset"),
		ab.Space(10),

		ab.Label("Next hive slot: 0? (not done yet)", "prog_next_slot"),
		ab.Label("Next item: ? (not done yet)", "prog_next_item"),
		ab.Label("Requirements: ? (not done yet)", "prog_reqs"),
	}),

	ab.Folder("Dapper Bear Shop", {
		ab.Switch("Auto Buy Beequips (not done yet)", "dapper", false),
		ab.Slider("Allowed Slots (not done yet)", "dapper_slots", 1, 5, 5),
		ab.Button("Beequips To Buy (not done yet)", "bqs_buy_open"),

		ab.Switch("Auto Delete Beequips (not done yet)", "bq_del", false),
		ab.Button("Configure Delete (not done yet)", "bqs_del_open"),

		ab.Switch("Show Real Potential", "bq_real_pot", false),
		ab.Switch("Show Wax Predictor (not done yet)", "bq_wax_predictor", false),
	}, { Right = true }),

	ab.Folder("Nectar Condenser", {
		ab.Switch("Auto Nectar Condenser", "condenser", false),
		ab.Dropdown("Nectars", "condenser_nectars", {
			"Comforting",
			"Motivating",
			"Satisfying",
			"Refreshing",
			"Invigorating",
		}, nil, { Multiple = true }),
	}, { Right = true }),

	
	

	




ab.Folder("Auto Star Amulet", {
		ab.Switch(
			"Auto Star Amulet",
			"star_amulet",
			false,
			{ Cannon = true, Tooltip = "This will stop after finding an amulet to replace" }
		),
		ab.Switch("Roll Double Passive", "star_amulet_double", false),
		ab.Button("Configure Amulet (Star) (not done yet)", "star_amulet_open"),
		ab.Space(5),

		ab.Label("Available Rolls: ?", "star_amulet_rolls"),
		ab.Button("Refresh Available Rolls", "star_amulet_refresh"),
	}, { Right = true }),

	ab.Folder("Hive", {
		ab.Button("Select Position (Bee)", "hive_bee_open"),
		ab.Switch("Auto Gifted Basic Bee", "hive_gifted_basic", false, { Bee = true }),
		ab.Switch("Purchase Basic Eggs", "hive_buy_eggs", true),
		ab.Slider("Amount To Purchase (Eggs)", "hive_eggs_amount", 5, 100, 10, { Step = 5 }),
		ab.Switch("Purchase Royal Jelly", "hive_buy_rj", true),
		ab.Slider("Amount To Purchase (RJ)", "hive_rj_amount", 10, 100, 100, { Step = 10 }),
		ab.Switch("Buy All At Once", "hive_buy_all", false),

		
		ab.Label"Warning: Buying all at once using custom amounts that are not possible in the game (basic eggs >1) could be detected, use at your own risk",
		ab.Space(10),

		ab.Switch("Auto Royal Jelly", "hive_rj", false, { Bee = true }),
		ab.Switch("Stop On Any Gifted", "hive_rj_stop_gifted", false),
		ab.Dropdown("Bee Types (RJ)", "hive_rj_bee_types", nil, nil, { Multiple = true, Values = ae }),
		ab.Dropdown("Stop On Bee Rarity", "hive_rj_rarity", {
			"Any Common",
			"Any Rare",
			"Any Epic",
			"Any Legendary",
			"Any Mythic",
		}, nil, { Multiple = true }),
		ab.Space(10),

		ab.Switch("Auto Mutations (not done yet)", "hive_mutations", false, { Bee = true }),
		ab.Switch("Use Neonberry (not done yet)", "hive_neonberry", true),
		ab.Dropdown("Feed Type (not done yet)", "hive_feed_type", { "Bitterberry", "Royal Jelly" }, "Bitterberry"),
		ab.Slider("Feed Amount (not done yet)", "hive_feed_amount", 1, 200, 50),
		ab.Dropdown("Bee Types (not done yet)", "hive_mutations_bee_types", nil, nil, { Multiple = true }),
		ab.Button("Configure Mutations (not done yet)", "hive_mutations_open"),
		ab.Space(10),

		ab.Switch("Auto Level Up Hive", "hive_lvl_up", false),
		ab.Switch("Auto Buy Treats", "hive_buy_treats", false),
		ab.Switch("Buy All At Once (Level)", "hive_lvl_up_buy_all", false),
		ab.Slider("Target Level", "hive_target_lvl", 2, 25, 10),

		ab.Label("Honey Needed: ?", "hive_honey_needed"),
		ab.Button("Refresh Honey", "hive_refresh_honey"),
	}, { Right = true }),
})
end a.aH=function()local ab=a.cache.aH if not ab then ab={c=aa()}a.cache.aH=ab end return ab.c end end do local function aa()
const ab = a.am()
const ac = a.i()

return ab.Tab("RBC", "rbxassetid://113324128574355", {
	ab.Folder("Robo Bear Challenge", {
		ab.Switch("Auto RBC (not done yet)", "rbc_enabled", false),
		ab.Dropdown("Preset", "rbc_preset", {
			"Blue",
			"Red",
			"White",
		}, "Red"),
		ab.Dropdown("Drives To Buy (not done yet)", "rbc_buy_drives", {
			"Blue",
			"Red",
			"White",
			"Glitched",
		}, nil, { Drives = true, Multiple = true }),
		ab.Switch("Quit When Reached Round (not done yet)", "rbc_quit_at_round", false),
		ab.Switch(
			"Disable RBC When Reached Round",
			"rbc_disable_at_round",
			false,
			{ Tooltip = "This is useful for when you want to do the next round manually" }
		),
		ab.Slider("Minimum Round (not done yet)", "rbc_disable_at_round_min", 4, 25, 15),
		ab.Switch("Auto Buy Robo Pass (not done yet)", "rbc_buy_pass", false),
		ab.Slider("Purchase Cooldown (mins) (not done yet)", "rbc_pass_cooldown", 0, 120, 0),
		ab.Switch("Maintain 10x Precision (not done yet)", "rbc_precise", false, { Remote = true }),
		ab.Slider("Minimum Round (Precision) (not done yet)", "rbc_precise_min", 1, 15, 5),
		ab.Switch("Reroll Bees For Digital (not done yet)", "rbc_reroll_bees", false),
		ab.Slider("Maximum Rerolls (Bees) (not done yet)", "rbc_reroll_bees_max", 0, 5, 2),
		ab.Switch("Kill Gold Cogmowers (not done yet)", "rbc_gold_cog", true),
		ab.Slider("Maximum Round (Gold Cog) (not done yet)", "rbc_gold_cog_max", 1, 22, 6),
		ab.Switch("Auto Use Materials (not done yet)", "rbc_materials", false),
		ab.Button("Configure Materials (RBC) (not done yet)", "rbc_materials_open"),
		ab.Button("Configure Bee Priority (not done yet)", "rbc_beepriority_open"),
	}, { Enabled = true }),

	ab.Folder("Toys", {
		ab.Switch("Auto Boosters (not done yet)", "rbc_boosters", false),
		ab.Switch("Only Use Boosters During RBC (not done yet)", "rbc_booster_srbc", false, { Indent = true }), 
		ab.Slider("Minimum Round (Boosters) (not done yet)", "rbc_boosters_round", 1, 25, 20),
		ab.Switch("Auto Sticker Stacker (not done yet)", "rbc_stacker", false),
		ab.Switch("Only Use Stacker During RBC (not done yet)", "rbc_stacker_rbc", false, { Indent = true }), 
		ab.Slider("Minimum Round (Stacker) (not done yet)", "rbc_stacker_round", 1, 25, 20),
	}, { Enabled_D = true }),

	ab.Folder("Quest Settings", {
		ab.Dropdown(
			"Best Blue Field",
			"rbc_best_blue_field",
			nil,
			"None",
			{ Field = true, Start = "None", Width = 250, Values = ac.ListBlue }
		),
		ab.Dropdown(
			"Best Red Field",
			"rbc_best_red_field",
			nil,
			"None",
			{ Field = true, Start = "None", Width = 250, Values = ac.ListRed }
		),
		ab.Dropdown(
			"Best White Field",
			"rbc_best_white_field",
			nil,
			"None",
			{ Field = true, Start = "None", Width = 250, Values = ac.ListWhite }
		),
		ab.Dropdown("Goo Method (not done yet)", "rbc_goo_method", { "Passive", "Gumdrops" }, "Gumdrops"),
		ab.Switch("Auto Homepage (not done yet)", "rbc_homepage", false),
		ab.Slider("Minimum Level (Homepage) (not done yet)", "rbc_homepage_min", 1, 10, 1),
		ab.Switch("Choose Highest Cog Quest (not done yet)", "rbc_highest_cog", false),
		ab.Switch("Allow Convert Quests (not done yet)", "rbc_cog_convert", false, { Indent = true }),
		ab.Slider("Maximum Round For Cog Quest (not done yet)", "rbc_cog_max_round", 1, 15, 9),

		ab.Switch("Reroll If Hive Color Not Met (not done yet)", "rbc_reroll_quests", false),
		ab.Slider("Minimum Round For Reroll (not done yet)", "rbc_reroll_quests_min", 4, 25, 10),
	}, { Right = true, Enabled_D = true }),

	ab.Folder("Upgrade Settings", {
		ab.Switch("Buy Cog Upgrades (not done yet)", "rbc_cog_upgrades", true),
		ab.Switch("Reroll After Buying (not done yet)", "rbc_reroll_upgrades", false),
		ab.Slider("Maximum Rerolls (Upgrades) (not done yet)", "rbc_reroll_upgrades_max", 0, 5, 2),
		ab.Switch("Buy Custom Upgrades (not done yet)", "rbc_upgrades", false),
		ab.Switch("Smart Upgrade (Blue/Red Preset)", "rbc_smart_upgrade", false),
		ab.Button("Configure Upgrades (not done yet)", "rbc_upgrades_open"),
	}, { Right = true }),

	ab.Folder("Equipment Settings", {
		ab.Switch("Auto Equip Mask (not done yet)", "rbc_mask", false),
		ab.Slider("Minimum Round (Mask) (not done yet)", "rbc_mask_min_round", 4, 25, 5),
		ab.Dropdown(
			"Best Blue Mask",
			"rbc_blue_mask",
			{ "Diamond Mask", "Bubble Mask", "Demon Mask", "Fire Mask", "Gummy Mask", "Honey Mask" },
			"Diamond Mask",
			{ Width = 250 }
		),
		ab.Dropdown(
			"Best Red Mask",
			"rbc_red_mask",
			{ "Diamond Mask", "Bubble Mask", "Demon Mask", "Fire Mask", "Gummy Mask", "Honey Mask" },
			"Demon Mask",
			{ Width = 250 }
		),
		ab.Dropdown(
			"Best White Mask",
			"rbc_white_mask",
			{ "Diamond Mask", "Bubble Mask", "Demon Mask", "Fire Mask", "Gummy Mask", "Honey Mask" },
			"Gummy Mask",
			{ Width = 250 }
		),
		ab.Switch("Auto Equip Tool (not done yet)", "rbc_tool", false),
		ab.Slider("Minimum Round (Tool) (not done yet)", "rbc_tool_min_round", 4, 25, 4),
		ab.Dropdown(
			"Best Blue Tool",
			"rbc_blue_tool",
			{ "Dark Scythe", "Gummyballer", "Tide Popper", "Petal Wand" },
			"Tide Popper",
			{ Width = 250 }
		),
		ab.Dropdown(
			"Best Red Tool",
			"rbc_red_tool",
			{ "Dark Scythe", "Gummyballer", "Tide Popper", "Petal Wand" },
			"Dark Scythe",
			{ Width = 250 }
		),
		ab.Dropdown(
			"Best White Tool",
			"rbc_white_tool",
			{ "Dark Scythe", "Gummyballer", "Tide Popper", "Petal Wand" },
			"Gummyballer",
			{ Width = 250 }
		),
	}, { Right = true }),

	ab.Folder("Amulet Settings", {
		ab.Switch("Auto Cog Amulet (not done yet)", "amulet_cog", false),
		ab.Switch("Auto Keep Old (not done yet)", "amulet_cog_old", false),
		ab.Button("Configure Amulet (Cog) (not done yet)", "amulet_cog_open"),
	}, { Right = true }),
})
end a.aI=function()local ab=a.cache.aI if not ab then ab={c=aa()}a.cache.aI=ab end return ab.c end end do local function aa()
const ab = a.am()

return ab.Tab("Webhook", "rbxassetid://10723426722", {
	ab.Folder("Webhook", {
		ab.Switch("Enable Webhook", "webhook", false),
		ab.TextBox("Webhook URL (not done yet)", "webhook_url", ""), 
		ab.Slider("Webhook Interval (minutes) (not done yet)", "webhook_interval", 1, 60, 5),
		ab.Button("Send Test (not done yet)", "webhook_test"),
	}, { Enabled = true }),

	ab.Folder("Webhook Settings", {
		ab.Switch("Send Balloon Pollen (not done yet)", "webhook_balloon", true),
		ab.Switch("Send Nectars (not done yet)", "webhook_nectars", true),
		ab.Switch("Send Planters (not done yet)", "webhook_planters", true),
		ab.Switch("Send Items (not done yet)", "webhook_items", true),
		ab.Switch("Send Console (not done yet)", "webhook_console", false),
		ab.Switch("Send Quest Done (not done yet)", "webhook_quest_done", false),
		ab.Switch("Send Stickers (not done yet)", "webhook_stickers", false),
		ab.Switch("Send Beequips (not done yet)", "webhook_beequips", false),
		ab.Switch("Send Digital Bee Drives (not done yet)", "webhook_drives", true),
		ab.Switch("Send Dapper Bear Shop (not done yet)", "webhook_dappershop", true),
		ab.Switch("Send Disconnect (not done yet)", "webhook_disconnect", false),
		ab.TextBox("Disconnect Ping ID (not done yet)", "webhook_disconnect_id", ""),
	}, { Right = true, Enabled_D = true }),

	ab.Folder("Graph Settings", {
		ab.Switch("Enabled (not done yet)", "webhook_graph", false),
		ab.TextBox("Webhook URL", "webhook_graph_url", ""),
		ab.Button("Send Test (Graph) (not done yet)", "webhook_graph_test"),
	}),

	ab.Folder("Dashboard", {
		ab.Switch("Enable Dashboard", "dashboard", false),
		ab.TextBox("API Key (not done yet)", "dashboard_key", ""),
		ab.Button("Copy Link (not done yet)", "dashboard_copy"),
	}),
})
end a.aJ=function()local ab=a.cache.aJ if not ab then ab={c=aa()}a.cache.aJ=ab end return ab.c end end do local function aa()
const ab = a.am()
const ac = a.P()

return ab.Tab("Settings", ac.SettingsIcon, {
	ab.Folder("Movement", {
		ab.Dropdown("Movement Method", "movement_method", { "Walk", "Tween" }, "Walk"),
		ab.Slider("Tween Speed", "tween_speed", 10, 200, 50),
		ab.Slider("Move Speed", "move_speed", 16, 100, 16),
		ab.Switch("Use Red Cannon", "cannon", false),
		ab.Switch("Use Jump Shortcuts (not done yet)", "jump_shortcuts", false),
	}, { Enabled = true }),

	ab.Folder("Settings", {
		ab.Switch("Anonymous Mode (not done yet)", "anonymous", false, {
			Tooltip = "This hides names at hives and alerts (client side)",
		}),
		ab.Switch("Auto Rejoin (not done yet)", "auto_rejoin", false),
		ab.Switch("Enable Websocket", "enable_websocket", true, {
			Confirm = "This will disable graphs and live field updates when following other atlas players.",
			ConfirmOn = "Disable",
		}),
		ab.Button("Open Changelogs", "changelogs_open"),
	}, { Enabled_D = true }),

	ab.Folder("User Interface", {
		ab.Switch("Slider Text Boxes", "slider_text_boxes", false),
		ab.Switch("Mobile Toggle Button (not done yet)", "mobile_toggle", false),
		ab.Switch("Start Minimized (not done yet)", "start_minimized", false, { Indent = true, ShowIf = { Id = "mobile_toggle" } }),

		ab.TextBox("Window Title", "window_title", ""),
		ab.TextBox("Window Background (not done yet)", "window_background", ""),
		ab.TextBox("Window Scale (not done yet)", "window_scale", nil, { Number = true }),
		ab.ColorPicker("Configure Color", "color", `#{ac.OriginalColor:ToHex()}`),
	}, { Enabled_D = true }),

	ab.Folder("Anti Lag", {
		ab.Switch("Hide Tokens", "hide_tokens", false),
		ab.Switch("Only Hide Honey Tokens", "hide_honey_tokens", false, { Indent = true }),

		ab.Switch("Hide Particles", "hide_particles", false),
		ab.Dropdown("Hidden Particles", "hide_particles_bl", {
			"Precise Targets",
			"Combo Coconuts",
			"Coconuts",
			"Bubbles",
			"Showers",
			"Star Saw",
		}, nil, { Multiple = true, Blacklist = true, Width = 250 }),

		ab.Switch("Hide Duped Tokens", "hide_duped_tokens", false),
		ab.Switch("Hide Blooms", "hide_blooms", false),
		ab.Switch("Hide Marks", "hide_marks", false),
		ab.Switch("Hide Bees", "hide_bees", false),
		ab.Switch("Hide Flowers (not done yet)", "hide_flowers", false),
		ab.Switch("Destroy Balloons", "hide_balloons", false),
		ab.Switch("Destroy Textures (not done yet)", "hide_textures", false),
		ab.Switch("Destroy Decorations", "hide_decorations", false),
		ab.Switch("Disable 3D Rendering (not done yet)", "hide_3d_rendering", false),
		ab.Switch("Hide Other Players (not done yet)", "hide_other_players", false),
		ab.Switch("Hide BSS UI (not done yet)", "hide_bssui", false),
		ab.Switch("Anti Lag", "hide_main", false),
	}, { Right = true, Enabled_D = true }),
})
end a.aK=function()local ab=a.cache.aK if not ab then ab={c=aa()}a.cache.aK=ab end return ab.c end end do local function aa()
const ab = a.am()
const ac = a.f()

const ad = a.U()
const ae = a.V()

return ab.Tab("Config", "rbxassetid://10747372167", {
	ab.Folder("Config", {
		ab.Label("Loaded config: ?", "config_loaded"),
		ab.Dropdown("Select config", "config_select", nil, nil, { Values = ae.ListConfigs }),
		ab.Button("Load config", "config_load"),
		ab.Button("Duplicate config", "config_duplicate"),
		ab.Button("Save to config", "config_save", {
			Confirm = function()
				return `Press again to save to {ac.SelectedConfig}`
			end,
		}),
		ab.Button("Delete config", "config_delete", {
			Confirm = function()
				return `Press again to delete {ac.SelectedConfig}`
			end,
		}),
	}, { Enabled = true }),

	ab.Folder("Create & Rename", {
		ab.TextBox("Create new config", "config_create", nil, { Clear = true }),
		ab.TextBox("Rename selected config", "config_rename", nil, { Clear = true }),
	}, { Enabled = true }),

	ab.Folder("Autoload", {
		ab.Label("Autoload profile: ?", "profile_current"),
		ab.Dropdown("Select profile", "profile_select", nil, nil, { Values = ad.GetMap }),
		ab.TextBox("Add profile", "profile_add", nil, { Clear = true }),
		ab.Button("Set config for profile", "profile_set"),
		ab.Button("Delete profile", "profile_delete", {
			Confirm = function()
				return `Press again to delete {ac.SelectedProfile.Username}`
			end,
		}),
	}, { Right = true, Enabled_D = true }),

	ab.Folder("Import & Export", {
		ab.Label"Not saved/imported:",
		ab.Label"- Webhook URL, Dashboard API key",
		ab.Label"- Sticker discard and bq discard",
		ab.Button("Export config to clipboard", "config_export"),
		ab.Label"This will replace your loaded config",
		ab.TextBox("Import config", "config_import", nil, { Clear = true }),
	}, { Right = true, Enabled_D = true }),
})
end a.aL=function()local ab=a.cache.aL if not ab then ab={c=aa()}a.cache.aL=ab end return ab.c end end do local function aa()
const ab = a.am()
const ac = { "Wax","Roof","Nectar","Crawlers","Connoisseur","Bopmaster","38217","BeesBuzz123","FOURtunate","15MMembers","ClubBean","ThreeBeeVee","GumdropsForScience" }
const ad = { ab.Label"Nhấn Redeem để tự nhập từng code. Script không tự nhập."}
for ae, af in ipairs(ac) do
	table.insert(ad, ab.Button("Redeem " .. af, "code_" .. string.lower(af)))
end
return ab.Tab("Codes", "rbxassetid://10723407389", { ab.Folder("Promo Codes", ad, { Enabled = true }) })
end a.aM=function()local ab=a.cache.aM if not ab then ab={c=aa()}a.cache.aM=ab end return ab.c end end do local function aa()
return {
a.aC(),
a.aD(),
a.aE(),
a.aF(),
a.aG(),
a.aH(),
a.aI(),
a.aJ(),
a.aK(),
a.aL(),
a.aM(),
nil,
}
end a.aN=function()local ab=a.cache.aN if not ab then ab={c=aa()}a.cache.aN=ab end return ab.c end end do local function aa()
return "T-Roblox Group Ver1.3"
end a.aO=function()local ab=a.cache.aO if not ab then ab={c=aa()}a.cache.aO=ab end return ab.c end end do local function aa()
const ab = a.P()

const ac = Color3.fromRGB(44, 47, 61)
const ad = 8

const function ae(af, ag, ah, ai)	
const aj = Instance.new"TextLabel"	
aj.Name = ag
	aj.BackgroundTransparency = 1
	aj.Font = ah
	aj.TextColor3 = Color3.new(1, 1, 1)
	aj.TextSize = ai
	aj.TextXAlignment = Enum.TextXAlignment.Left
	aj.TextYAlignment = Enum.TextYAlignment.Top
	aj.Text = ""
	aj.Parent = af
	return aj
end

const function af(ag, ah, ai)	
const aj = Instance.new"Frame"	
aj.Name = ah
	aj.BackgroundTransparency = 1
	aj.BorderSizePixel = 0
	aj.Size = UDim2.new(1, 0, 0, ai)
	aj.Parent = ag
	return aj
end

local ag
const function ah()
	if not ag then
		const ai = Instance.new"Frame"		
ag = ai

		ai.Active = true
		ai.AutomaticSize = Enum.AutomaticSize.Y
		ai.BackgroundColor3 = ab.BackgroundColor
		ai.BackgroundTransparency = 0.05
		ai.BorderSizePixel = 0
		ai.Size = UDim2.fromScale(1, 0)
		ab.AddCorner(ai, 10)
		ab.AddPadding(ai, { Top = 14, Bottom = 14, Left = 14, Right = 14 })
		ab.AddListLayout(ai, 8)

		const aj = af(ai, "Message", 0)
		aj.AutomaticSize = Enum.AutomaticSize.Y
		ab.AddListLayout(aj, 3)

		const ak = af(aj, "Header", 18)
		ak.AutomaticSize = Enum.AutomaticSize.Y

		const b = ae(ak, "Title", Enum.Font.GothamBold, 14)
		b.AutomaticSize = Enum.AutomaticSize.Y
		b.Size = UDim2.fromScale(1, 0)
		b.TextWrapped = true

		const c = ae(ak, "Countdown", Enum.Font.GothamMedium, 11)
		c.AnchorPoint = Vector2.new(1, 0)
		c.TextXAlignment = Enum.TextXAlignment.Right
		c.TextYAlignment = Enum.TextYAlignment.Center
		c.Position = UDim2.new(1, -20, 0, -3)
		c.Size = UDim2.fromOffset(56, 18)

		const d = Instance.new"ImageButton"		
d.AnchorPoint = Vector2.new(1, 0)
		d.BackgroundTransparency = 1
		d.Image = ab.Indicator
		d.Rotation = 90
		d.Position = UDim2.fromScale(1, 0)
		d.Size = UDim2.fromOffset(16, 16)
		d.Parent = ak

		const e = ae(aj, "Description", Enum.Font.Gotham, 12)
		e.AutomaticSize = Enum.AutomaticSize.Y
		e.Size = UDim2.fromScale(1, 0)
		e.TextWrapped = true

		const f = af(ai, "Actions", 30)
		ab.AddListLayout(f, ad).FillDirection = Enum.FillDirection.Horizontal

		const g = af(ai, "Progress", 3)
		g.BackgroundColor3 = ac
		g.BackgroundTransparency = 0
		ab.AddCorner(g, 2)

		const h = af(g, "Fill", 3)
		h.BackgroundTransparency = 0
		ab.AddCorner(h, 2)
	end

	return (ag 










):Clone()
end

const function ai(aj, ak, b)	
const c = Instance.new"TextButton"	
c.AutoButtonColor = true
	c.BackgroundColor3 = if ak == 1 then ab.OriginalColor else ac
	c.BorderSizePixel = 0
	c.Font = Enum.Font.GothamMedium
	c.TextColor3 = Color3.new(1, 1, 1)
	c.TextSize = 12
	c.Text = aj
	c.TextTruncate = Enum.TextTruncate.AtEnd

	const d = ad * (b - 1)
	c.Size = UDim2.new(1 / b, -d / b, 1, 0)
	ab.AddCorner(c, 6)
	return c
end

return {
	CloneNotification = ah,
	CreateAction = ai,
}
end a.aP=function()local ab=a.cache.aP if not ab then ab={c=aa()}a.cache.aP=ab end return ab.c end end do local function aa()
const ab = a.aP()
const ac = a.a()
.RunService
const ad = a.P()

const ae = {
	info = ad.OriginalColor,
	success = Color3.fromRGB(94, 196, 139),
	warning = Color3.fromRGB(240, 177, 79),
	error = Color3.fromRGB(234, 107, 112),
}



















return function(af)	
const ag = Instance.new"Frame"	
ag.AnchorPoint = Vector2.new(0, 1)
	ag.BackgroundTransparency = 1
	ag.Position = UDim2.new(0, 12, 1, -12)
	ag.Size = UDim2.new(1, -24, 1, -24)
	ag.Parent = af

	const ah = Instance.new"UISizeConstraint"	
ah.MaxSize = Vector2.new(390, math.huge)
	ah.Parent = ag

	const ai = Instance.new"UIListLayout"	
ai.VerticalAlignment = Enum.VerticalAlignment.Bottom
	ai.HorizontalAlignment = Enum.HorizontalAlignment.Left
	ai.SortOrder = Enum.SortOrder.LayoutOrder
	ai.Padding = UDim.new(0, 8)
	ai.Parent = ag

	
	const function aj(ak, b, c)		
const d = ab.CloneNotification()
		const e = d.Progress
		const f = e.Fill

		const g = (c and c.Type) or "info"
		f.BackgroundColor3 = ae[g] or ae.info

		const h = if c then c.Actions else nil
		const i = if h then #h else 0
		d.Actions.Visible = i > 0

		const j = (c and c.Duration) or 4
		const k = not (c and c.Persistent) and j > 0 and j < math.huge
		e.Visible = k

		const l = d.Message
		l.Description.Text = b
		l.Description.Visible = b ~= ""

		const m = l.Header
		m.Title.Text = ak
		m.Title.Size = UDim2.new(1, if k then -84 else -23, 0, 18)
		m.Countdown.Visible = k

		const function n()
			if d.Parent then
				d:Destroy()
			end
		end

		if h then
			for o, p in h do
				const q = ab.CreateAction(p.Text, o, i)
				q.Parent = d.Actions

				q.Activated:Once(function()
					n()
					const r, s = pcall(p.Callback)

					if not r then
						aj("Action Failed", `Notification action failed: {s}`, { Type = "error" })
					end
				end)
			end
		end

		if k then
			const o = os.clock() + j
			local p = math.ceil(j)
			m.Countdown.Text = `{p}s`

			const q = ac.Heartbeat:Connect(function()
				const q = o - os.clock()
				if q <= 0 then
					n()
					return
				end

				f.Size = UDim2.fromScale(q / j, 1)
				const r = math.ceil(q)

				if r ~= p then
					p = r
					m.Countdown.Text = `{p}s`
				end
			end)

			d.Destroying:Once(function()
				q:Disconnect()
			end)
		end

		m.ImageButton.Activated:Once(n)
		d.Parent = ag
		return n
	end

	return aj
end
end a.aQ=function()local ab=a.cache.aQ if not ab then ab={c=aa()}a.cache.aQ=ab end return ab.c end end do local function aa()
const ab = a.P()
const ac = a.aa()

local ad

const function ae(af, ag, ah)	
const ai = ac(af, ag, UDim2.fromOffset(ah, 2))
	ai.Name = ag .. "Button"
	ai.BackgroundTransparency = 0
	ai.Size = UDim2.fromOffset(60, 20)
	return ai
end

const function af()
	const ag = Instance.new"Frame"	
ag.Active = true
	ag.BackgroundColor3 = ab.BackgroundColor
	ag.BackgroundTransparency = 0.05
	ag.BorderSizePixel = 0
	ag.ClipsDescendants = true
	ag.Visible = false
	ab.AddCorner(ag, 5)

	const ah = Instance.new"Frame"	
ah.Name = "Controls"
	ah.BackgroundTransparency = 1
	ah.Position = UDim2.fromOffset(5, 29)
	ah.Size = UDim2.new(1, -10, 0, 24)
	ah.Parent = ag

	const ai = Instance.new"ScrollingFrame"	
ai.AutomaticCanvasSize = Enum.AutomaticSize.XY
	ai.BackgroundTransparency = 1
	ai.BorderSizePixel = 0
	ai.CanvasSize = UDim2.new()
	ai.ElasticBehavior = Enum.ElasticBehavior.Never
	ai.ScrollBarThickness = 6
	ai.ScrollingDirection = Enum.ScrollingDirection.XY
	ai.Position = UDim2.fromOffset(5, 58)
	ai.Size = UDim2.new(1, -10, 1, -63)
	const aj = ab.AddListLayout(ai, 4)
	ai.Parent = ag

	return {
		Main = ag,
		Box = ai,
		Layout = aj,
		CopyButton = ae(ah, "Copy", 0),
		ClearButton = ae(ah, "Clear", 64),
	}
end

const function ag()	
	
const ah = ad
	if ah then return ah:Clone() end
	

	const ai = Instance.new"TextLabel"	
ai.AutomaticSize = Enum.AutomaticSize.X
	ai.BackgroundTransparency = 1
	ai.Font = Enum.Font.Ubuntu
	ai.RichText = true
	ai.TextSize = 14
	ai.TextXAlignment = Enum.TextXAlignment.Left
	ai.Size = UDim2.fromOffset(0, 15)

	ad = ai
	return ai:Clone()
end

return {
	CreateConsole = af,
	CloneLogLabel = ag,
}
end a.aR=function()local ab=a.cache.aR if not ab then ab={c=aa()}a.cache.aR=ab end return ab.c end end do local function aa()




local ab = { spaces = 4, highlighting = true }
local ac = clonefunction
local ad = string
local ae = game
local af = ac(ad.sub)
local ag = ac(ad.format)
local ah = ac(ad.rep)
local ai = ac(ad.byte)
local aj = ac(ad.match)
local ak = ac(ae.GetFullName)
local b = ac(debug.getinfo)
local c = math.huge 
local d = ac(typeof)
local e = ac(pairs)
local f = ac(assert)
local g = ac(tostring)
local h = ac(table.concat)
local i = ac(getmetatable)
local j = ac(rawget)
local k = ac(rawset)
local l = ah(" ", ab.spaces or 4)
local m


local n = {
	Axes = true,
	BrickColor = true,
	CatalogSearchParams = true,
	CFrame = true,
	Color3 = true,
	ColorSequence = true,
	ColorSequenceKeypoint = true,
	DateTime = true,
	DockWidgetPluginGuiInfo = true,
	Enum = true,
	Faces = true,
	Instance = true,
	NumberRange = true,
	NumberSequence = true,
	NumberSequenceKeypoint = true,
	OverlapParams = true,
	PathWaypoint = true,
	PhysicalProperties = true,
	Random = true,
	Ray = true,
	RaycastParams = true,
	RaycastResult = true,
	Rect = true,
	Region3 = true,
	Region3int16 = true,
	TweenInfo = true,
	UDim = true,
	UDim2 = true,
	Vector2 = true,
	Vector2int16 = true,
	Vector3 = true,
	Vector3int16 = true,
}

local function o(p)
	local q, r, s = i(p)
	if not q or d(q) ~= "table" then
		return g(p)
	end

	s = j(q, "__tostring")
	k(q, "__tostring", nil)
	r = g(p)
	k(q, "__tostring", s)
	return r
end

local function p(...)
	local q = {} 

	for r, s in e{ ... }do
		local t = d(s)
		local u = #q + 1
		if t == "string" then
			q[u] = ag('<font color="#00ff00">"%s"</font>', s)
		elseif t == "table" then
			q[u] = m(s, 0)
		else
			q[u] = o(s)
		end
	end

	return h(q, ", ")
end

local function q(r)
	if b then 
		local s = b(r)
		local t = {}

		if s.nparams then
			for u = 1, s.nparams do
				t[u] = ag("p%d", u)
			end
			if s.isvararg then
				t[#t + 1] = "..."
			end
		end

		return ag(
			'function (%s) --[[ Function Name: "%s" ]] end',
			h(t, ", "),
			s.namewhat or s.name or ""
		)
	end
	return "function () end" 
end

local function r(s)
	local t = 1
	local u = {}
	while t <= #s do
		local v = af(s, t, t)
		if v == "\n" then
			u[t] = "\\n"
		elseif v == "\t" then
			u[t] = "\\t"
		elseif v == '"' then
			u[t] = '\\"'
		else
			local w = ai(v)
			if w < 32 or w > 126 then
				u[t] = ag("\\%d", w)
			else
				u[t] = v
			end
		end
		t = t + 1
	end
	return h(u)
end


local function s(t)
	if t == c then
		return "math.huge"
	elseif t == -c then
		return "-math.huge"
	end
	return o(t)
end

local function t(u, v)
	local w = d(u)
	local x = u

	if w == "string" then
		if aj(u, "[^_%a%d]+") then
			x =
				ag(ab.highlighting and '<font color="#00ff00">"%s"</font>' or '"%s"', r(u))
		else
			return u
		end
	elseif w == "table" then
		v = v + 1
		x = m(u, v)
	elseif w == "number" or w == "boolean" then
		if ab.highlighting then
			x = ag('<font color="#ffff00">%s</font>', s(u))
		else
			x = s(u)
		end
	elseif w == "function" then
		x = q(u)
	elseif w == "Instance" then
		x = ak(u)
	else
		x = o(u)
	end

	return ag("[%s]", x)
end

m = function(u, v, w)
	w = w or {}

	if w[u] then
		return ag('"%s -- recursive table"', o(u))
	end

	w[u] = true
	v = v or 0

	local x = {} 
	local y = ah(l, v)
	local z = ah(l, v + 1)

	local A = 0
	for B, C in e(u) do
		local D = A + 1 ~= B
		local E = ag(D and "%s = " or "", t(B, v))
		local F = d(C)
		local G = #x + 1

		if F == "string" then 
			x[G] = ag(
				ab.highlighting and '%s%s<font color="#00ff00">"%s"</font>,\n' or '%s%s"%s",\n',
				z,
				E,
				r(C)
			)
		elseif F == "number" or F == "boolean" then
			x[G] = ag(
				ab.highlighting and '%s%s<font color="#ffff00">%s</font>,\n' or "%s%s%s,\n",
				z,
				E,
				s(C)
			)
		elseif F == "table" then
			x[G] =
				ag("%s%s%s,\n", z, E, m(C, v + 1, w))
		elseif F == "userdata" then
			x[G] = ag("%s%s newproxy(),\n", z, E)
		elseif F == "function" then
			x[G] = ag("%s%s%s,\n", z, E, q(C))
		elseif F == "Instance" then
			x[G] = ag("%s%s%s,\n", z, E, ak(C))
		elseif n[F] then
			x[G] = ag("%s%s%s.new(%s),\n", z, E, F, o(C))
		else
			x[G] = ag('%s%s"%s",\n', z, E, o(C)) 
		end

		A = A + 1 
	end

	
	local B = x[#x]
	if B then
		x[#x] = `{af(B, 0, -3)}\n`
	end

	if A > 0 then
		if v < 1 then
			return ag("{\n%s}", h(x))
		else
			return ag("{\n%s%s}", h(x), y)
		end
	else
		return "{}"
	end
end

local u = {}

u.Serialize=function(v)	
if d(v) ~= "table" then
		error"invalid argument #1 to 'Serialize' (table expected)"	
end
	f(d(v) == "table", "")
	return m(v)
end

u.FormatArguments=function(...)	
return p(...)
end

u.FormatString=function(v)	
if d(v) ~= "string" then
		error"invalid argument #1 to 'FormatString' (string expected)"	
end
	return r(v)
end

u.UpdateConfig=function(v)	
f(d(v) == "table", "invalid argument #1 to 'UpdateConfig' (table expected)")
	ab.spaces = v.spaces or 4
	ab.highlighting = v.highlighting
	l = ah(" ", ab.spaces or 4)
end

return u
end a.aS=function()local ab=a.cache.aS if not ab then ab={c=aa()}a.cache.aS=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.a()
.RunService

const ad = a.aS()
const ae = a.aR()

const af = 30
const ag = Color3.new(1, 1, 1)
const ah = Color3.fromRGB(255, 230, 30)
const ai = Color3.fromRGB(255, 0, 0)
const aj = Color3.fromRGB(200, 200, 255)

const function ak(...)	
	const b = select("#", ...)
	if b == 1 then return tostring((...)) end
	

	const c = table.create(b)

	for d = 1, b do
		c[d] = tostring(select(d, ...))
	end

	return table.concat(c, " ")
end

return function(b, c)
	const d= {}
	const e= {}

	local f	
local g	
local h = false

	const function i()		
return table.remove(d) or ae.CloneLogLabel()
	end

	local j = true
	local k = false

	const function l()		
return b.CanvasPosition.Y >= b.AbsoluteCanvasSize.Y - b.AbsoluteWindowSize.Y - 1
	end

	b:GetPropertyChangedSignal"CanvasPosition":Connect(function()
		j = l()
	end)

	const function m()
		if k then
			return
		end

		k = true
		ac.Heartbeat:Once(function()
			k = false
			const n = math.max(0, c.AbsoluteContentSize.Y - b.AbsoluteWindowSize.Y)
			b.CanvasPosition = Vector2.new(b.CanvasPosition.X, n)
			j = true
		end)
	end

	const function n()		
return j or l()
	end

	const function o()
		for p, q in e do
			q.Parent = nil
			table.insert(d, q)
		end
		table.clear(e)

		if f then
			f.Parent = nil
			table.insert(d, f)
			f = nil

			g = nil
			h = false
		end
	end

	const function p()
		const q = ab.Notify		
const r = table.create(#e)

		for s, t in e do
			local u = string.gsub(t.Text, '<font color="#00ff00">', "")
			u = string.gsub(u, '<font color="#ffff00">', "")
			u = string.gsub(u, "</font>", "")
			r[s] = u
		end

		if #r == 0 then
			q("Console", "There is nothing to copy", { Type = "warning" })
			return
		end

		const s, t = pcall(setclipboard, table.concat(r, "\n"))
		if s then
			q("Console", "Console output copied", { Type = "success" })
		else
			q("Console", `Copy failed: {t}`, { Type = "error" })
		end
	end

	const function q(r, s)
		const t = n()
		local u = if #e == 0 then 1 else e[#e].LayoutOrder + 1

		for v, w in r do
			const x = if #e == af then table.remove(e, 1) else nil
			const y = x or i()

			y.LayoutOrder = u
			u += 1

			y.TextColor3 = s
			y.Text = w

			
			if not x then y.Parent = b end
			table.insert(e, y)
		end

		if f then
			f.LayoutOrder = u
		end

		if t then
			m()
		end
	end

	const function r(s, t, ...)
		const u = `[{os.date"%X"}] [{s}] `
		const v = ak(...):split"\n"		
v[1] = u .. v[1]
		q(v, t)
	end

	const function s(...)
		
		const t = select("#", ...)
		if t == 0 then return end
		

		const u = `[{os.date"%X"}] [Table] `
		const v= {}

		for w = 1, t do
			const x = select(w, ...)
			const y = tostring(if type(x) == "table" then ad.Serialize(x) else x)
			const z = y:split"\n"			
z[1] = u .. z[1]

			if #z >= af then
				
				table.move(z, #z - af + 1, #z, 1, v)
			else
				const A = math.max(0, #v + #z - af)
				const B = #v - A

				if A > 0 then
					
					table.move(v, A + 1, #v, 1)
				end

				
				table.move(z, 1, #z, B + 1, v)
			end
		end

		q(v, aj)
	end

	
	const function t(u, ...)
		const v = ak(...)
		if f and g == v then
			h = not u
			return
		end

		if h and g then
			r("Info", ag, g)
		end

		const w = f or i()
		if not f then
			w.LayoutOrder = if #e == 0 then 1 else e[#e].LayoutOrder + 1
			w.TextColor3 = ag
			f = w
		end

		w.Text = v
		h = not u
		g = v

		if not w.Parent then
			const x = n()
			w.Parent = b

			if x then
				m()
			end
		end
	end

	
	return {
		Clear = o,
		Copy = p,
		Log = function(...) r("Info", ag, ...) end,
		Warn = function(...) r("Warn", ah, ...) end,
		Error = function(...) r("Error", ai, ...) end,
		Table = s,
		Status = t,
	}
end
end a.aT=function()local ab=a.cache.aT if not ab then ab={c=aa()}a.cache.aT=ab end return ab.c end end do local function aa()
const ab = a._()
const ac = a.aR()
const ad = a.aT()

const ae = a.a()
const af = ae.GuiService
const ag = 8










return function(ah, ai)	
const aj = ac.CreateConsole()
	const ak = aj.Main

	const b = Vector2.new(450, ai.AbsoluteSize.Y)
	const c = ab(ak, "Atlas Console", ah, b, Vector2.new(300, 180))

	const d = ad(aj.Box, aj.Layout)
	aj.CopyButton.Activated:Connect(d.Copy)
	aj.ClearButton.Activated:Connect(d.Clear)

	const function e()
		if ak.Visible then
			ak.Visible = false
		else
			const f = c.SetSize(c.GetExpandedSize().X, ai.AbsoluteSize.Y)
			const g = f.X

			
			const h = ah.AbsoluteSize
			const i = ai.AbsolutePosition.X + ai.AbsoluteSize.X + ag
			const j = math.clamp(i, ag, math.max(ag, h.X - g - ag))

			ak.Position = UDim2.fromOffset(j, ai.AbsolutePosition.Y + af:GetGuiInset().Y)
			ak.Visible = true
		end
	end

	const f= {
		Toggle = e,

		Log = d.Log,
		Warn = d.Warn,
		Error = d.Error,
		Table = d.Table,
		Status = d.Status,
	}

	ak.Parent = ah
	return f
end
end a.aU=function()local ab=a.cache.aU if not ab then ab={c=aa()}a.cache.aU=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.a()
.TweenService

const ae = a.P()
const af = ae.AddCorner
const ag = ae.AddPadding
const ah = ae.AddListLayout

const ai = 95
const aj = 30
const ak = 23


















local b
local c

local d
local e

const function f()
	if b then
		return b:Clone()
	end

	const g = (Instance.new"TextButton")	
g.AutoButtonColor = false
	g.BackgroundColor3 = Color3.new(1, 1, 1)
	g.BackgroundTransparency = 0.96
	g.BorderSizePixel = 0
	g.Text = ""
	g.Size = UDim2.new(1, 0, 0, 23)
	af(g, 4)

	const h = Instance.new"ImageLabel"	
h.BackgroundTransparency = 1
	h.Position = UDim2.fromOffset(6, 6)
	h.Size = UDim2.fromOffset(12, 12)
	h.Parent = g

	const i = Instance.new"TextLabel"	
i.BackgroundTransparency = 1
	i.Font = Enum.Font.GothamBold
	i.TextColor3 = Color3.fromRGB(237, 237, 237)
	i.TextSize = 11.5
	i.TextXAlignment = Enum.TextXAlignment.Left
	i.Position = UDim2.fromOffset(22, 0)
	i.Size = UDim2.new(1, -24, 1, 0)
	i.Parent = g

	b = g
	return g:Clone()
end

const function g()
	if c then
		return c:Clone()
	end

	const h = (Instance.new"ScrollingFrame")	
h.AutomaticCanvasSize = Enum.AutomaticSize.Y
	h.BackgroundTransparency = 1
	h.BorderSizePixel = 0
	h.CanvasSize = UDim2.new()
	h.ScrollBarThickness = 5
	h.ScrollBarImageTransparency = 1
	h.ScrollingDirection = Enum.ScrollingDirection.Y
	h.VerticalScrollBarInset = Enum.ScrollBarInset.None
	h.Position = UDim2.fromOffset(ai, aj)
	h.Size = UDim2.new(1, -ai, 1, -aj)
	ag(h, { Bottom = 5 })

	const i = Instance.new"Frame"	
i.BackgroundTransparency = 1
	i.BorderSizePixel = 0
	i.Size = UDim2.new(1, -5, 1, 0)
	ah(i, 5)
	i.Parent = h

	c = h
	return h:Clone()
end

const function h()	
if d then
		return d:Clone()
	end

	const i = Instance.new"Frame"	
i.BackgroundTransparency = 1
	i.BorderSizePixel = 0
	i.ClipsDescendants = true
	i.Position = UDim2.fromOffset(ai, aj)
	i.Size = UDim2.new(1, -ai - 5, 0, ak)
	i.Visible = false
	ah(i, 4).FillDirection = Enum.FillDirection.Horizontal

	d = i
	return i:Clone()
end

const function i()	
if e then
		return e:Clone()
	end

	const j = Instance.new"TextButton"	
j.AutoButtonColor = false
	j.AutomaticSize = Enum.AutomaticSize.X
	j.BackgroundColor3 = ae.FolderColor
	j.BorderSizePixel = 0
	j.Font = Enum.Font.GothamBold
	j.TextColor3 = Color3.fromRGB(237, 237, 237)
	j.TextSize = 12
	j.Size = UDim2.fromOffset(0, ak)
	af(j, 4)
	ag(j, { Left = 9, Right = 9 })

	e = j
	return j:Clone()
end

const function j(k, l)
	
	if not k.Parent then
		return
	end

	ad:Create(k, ae.Tween16, {
		BackgroundTransparency = l,
	}):Play()
end

return function(k, l, m, n, o)
	const p = f()
	p.TextLabel.Text = l
	p.ImageLabel.Image = m or ""
	p.Parent = k.TabButtons

	const q = k.Tabs
	const r = #q + 1

	const s = if o then h() else nil
	const t = if s then aj + ak + 4 else aj

	if s then
		s.Parent = k.Main
	end

	const u= {}
	const v= {}
	const w= {}
	local x
	
const y = g()
	y.Position = UDim2.fromOffset(ai, t)
	y.Size = UDim2.new(1, -ai, 1, -t)
	y.Visible = false
	y.Parent = k.Main
	local z

	if n then
		z = g()
		z.Visible = false
		z.Parent = k.Main
	end

	p.MouseEnter:Connect(function()
		const A = ac.SelectedTab
		if not A or A.Index ~= r then
			j(p, 0.9)
		end
	end)

	p.MouseLeave:Connect(function()
		const A = ac.SelectedTab
		if not A or A.Index ~= r then
			j(p, 0.96)
		end
	end)

	const function A(B)
		if not z then
			return
		end

		const C = B == true
		const D = ai / 2
		y.Size = if C
			then UDim2.new(0.5, -D, 1, -t)
			else UDim2.new(1, -ai, 1, -t)

		z.Position = UDim2.new(0.5, D, 0, t)
		z.Size = UDim2.new(0.5, -D, 1, -t)
		z.Visible = y.Visible and C

		for E, F in u do
			F.SetLayout(C)
		end
	end

	const function B(C)
		
		if x == C then return end
		x = C
		

		for D, E in w do
			const F = C == E
			E.Button.BackgroundColor3 = if F then ae.ObjectLightColor else ae.FolderColor
			E.Button.BackgroundTransparency = 0

			for G, H in E.Folders do
				H.SetFiltered(not F)
			end
		end

		y.CanvasPosition = Vector2.new()
		if z then
			z.CanvasPosition = Vector2.new()
		end
	end

	const function C()
		for D, E in w do
			if E.Button.Visible then
				B(E)
				return
			end
		end

		B(nil)
	end

	const function D(E, F)
		const G = i()
		G.Text = E
		G.Parent = s

		const H= { Button = G, Folders = F }
		table.insert(w, H)

		G.MouseEnter:Connect(function()
			if x ~= H then
				ad:Create(G, ae.Tween16, {
					BackgroundColor3 = ae.ObjectLightColor,
					BackgroundTransparency = 0.3,
				}):Play()
			end
		end)

		G.MouseLeave:Connect(function()
			if x ~= H then
				ad:Create(G, ae.Tween16, {
					BackgroundColor3 = ae.FolderColor,
					BackgroundTransparency = 0,
				}):Play()
			end
		end)

		const function I()
			local J = false
			for K, L in F do
				if not L.IsHidden() then
					J = true
					break
				end
			end

			G.Visible = J
			if (not J and x == H) or (J and not x) then
				C()
			end
		end

		for J, K in F do
			v[K] = H
			K.SetFiltered(true)
			K.OnAvailabilityChanged(I)
		end
		I()

		G.Activated:Connect(function()
			B(H)
		end)
	end

	const function E(F)
		const G = v[F]

		if G and not F.IsHidden() then
			B(G)
		end
	end

	const function F(G)
		if s then
			s.Visible = G
		end

		if z then
			z.Visible = G and ac.Desktop == true
		end

		y.Visible = G
		j(p, if G then 0.85 else 0.96)
	end

	const function G()
		const H = ac.SelectedTab
		A(ac.Desktop)

		if H then
			if H.Index ~= r then
				const I = q[H.Index]

				if I then
					I.SetVisible(false)
				end
			end

			H.Name = l
			H.Index = r
		else
			ac.SelectedTab = {
				Name = l,
				Index = r,
			}
		end

		F(true)
	end

	
	
	if #q == 1 then G() end
	p.Activated:Connect(G)

	













const H= {
		Folders = u,
		Button = p,
		Left = y,
		Right = z,

		AddNavGroup = D,
		SelectGroup = E,

		SetVisible = F,
		SetLayout = A,
		Select = G,
	}

	A(ac.Desktop)
	table.insert(q, H)
	return H
end
end a.aV=function()local ab=a.cache.aV if not ab then ab={c=aa()}a.cache.aV=ab end return ab.c end end do local function aa()
const ab = a.P()
const ac = ab.AddCorner
const ad = ab.AddPadding
local ae

const function af(ag)
	const ah = Instance.new"TextBox"	
ah.BackgroundColor3 = ab.ObjectColor
	ah.BorderSizePixel = 0
	ah.ClearTextOnFocus = false
	ah.Font = Enum.Font.GothamMedium
	ah.PlaceholderColor3 = Color3.fromRGB(200, 200, 200)
	ah.PlaceholderText = "Placeholder..."
	ah.TextColor3 = Color3.fromRGB(200, 200, 200)
	ah.TextSize = 13
	ah.TextXAlignment = Enum.TextXAlignment.Left
	ah.Size = UDim2.new(1, -15, 0, 30)
	ac(ah, 4)
	ad(ah, { Left = 7 })
	ah.Parent = ag

	const ai = Instance.new"TextLabel"	
ai.BackgroundTransparency = 1
	ai.Font = Enum.Font.GothamMedium
	ai.TextColor3 = Color3.fromRGB(200, 200, 200)
	ai.TextSize = 13
	ai.TextXAlignment = Enum.TextXAlignment.Left
	ai.Text = "Search settings by name or section."
	ai.Size = UDim2.new(1, -15, 0, 16)
	ai.Parent = ag

	return {
		TextBox = ah,
		TextLabel = ai,
	}
end

const function ag()
	if not ae then
		const ah = Instance.new"TextButton"		
ah.AutoButtonColor = false
		ah.BackgroundColor3 = ab.FolderColor
		ah.BackgroundTransparency = 0
		ah.BorderSizePixel = 0
		ah.Text = ""
		ah.Size = UDim2.new(1, -15, 0, 48)
		ac(ah, 4)

		const ai = Instance.new"UIStroke"		
ai.Name = "SelectionOutline"
		ai.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		ai.Thickness = 2
		ai.Enabled = false
		ai.Parent = ah

		const aj = Instance.new"TextLabel"		
aj.Name = "Title"
		aj.BackgroundTransparency = 1
		aj.Font = Enum.Font.GothamMedium
		aj.TextColor3 = Color3.fromRGB(200, 200, 200)
		aj.TextSize = 15
		aj.TextTruncate = Enum.TextTruncate.AtEnd
		aj.TextXAlignment = Enum.TextXAlignment.Left
		aj.Position = UDim2.fromOffset(10, 5)
		aj.Size = UDim2.new(1, -190, 0, 18)
		aj.Parent = ah

		const ak = Instance.new"TextLabel"		
ak.Name = "Path"
		ak.BackgroundTransparency = 1
		ak.Font = Enum.Font.Gotham
		ak.TextColor3 = Color3.fromRGB(165, 165, 165)
		ak.TextTransparency = 0.1
		ak.TextSize = 13
		ak.TextTruncate = Enum.TextTruncate.AtEnd
		ak.TextXAlignment = Enum.TextXAlignment.Left
		ak.Position = UDim2.fromOffset(10, 25)
		ak.Size = UDim2.new(1, -190, 0, 16)
		ak.Parent = ah

		const b = Instance.new"TextLabel"		
b.Name = "Value"
		b.BackgroundColor3 = ab.ObjectLightColor
		b.BorderSizePixel = 0
		b.Font = Enum.Font.GothamMedium
		b.TextColor3 = Color3.fromRGB(200, 200, 200)
		b.TextSize = 14
		b.TextTruncate = Enum.TextTruncate.AtEnd
		b.Position = UDim2.new(1, -182, 0.25, 0)
		b.Size = UDim2.new(0, 146, 0.5, 0)
		ac(b, 4)
		b.Parent = ah

		const c = Instance.new"TextButton"		
c.Name = "Back"
		c.AutoButtonColor = false
		c.BackgroundTransparency = 1
		c.Text = ""
		c.Position = UDim2.new(1, -26, 0.5, -8)
		c.Size = UDim2.fromOffset(16, 16)
		c.Parent = ah

		for d = 1, 2 do
			const e = Instance.new"Frame"			
e.Name = "Stroke"
			e.AnchorPoint = Vector2.new(0.5, 0.5)
			e.BackgroundColor3 = Color3.fromRGB(165, 170, 178)
			e.BorderSizePixel = 0
			e.Rotation = if d == 1 then 231 else 129
			e.Position = UDim2.fromOffset(8, if d == 1 then 6 else 10)
			e.Size = UDim2.fromOffset(6, 1)
			e.Parent = c
		end

		ae = ah
	end

	return (ae 





):Clone()
end

return {
	CreateContents = af,
	CloneResult = ag,
}
end a.aW=function()local ab=a.cache.aW if not ab then ab={c=aa()}a.cache.aW=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.h().Values

const ae = a.a()
.UserInputService
const af = a.e()

const ag = a.aV()
const ah = a.aj()

const ai = a.P()
const aj = a.aW()

const ak = 50



















const function b()	
const c = ac.SelectedTab
	return c ~= nil and c.Name == "Search"
end

return function(c)	
const d = ag(c, "Search")
	d.Button:Destroy()

	const e = d.Left
	const f = ah(d, "Search Results", e.Frame, nil, { Enabled = true })

	const g = f.Box
	const h = aj.CreateContents(g)
	const i = h.TextLabel
	const j = h.TextBox

	const k= {}
	const l= {}
	local m= {}

	local n	
local o, p = "", 0
	local q = 0

	const function r(s)
		const t = p
		p = s

		if t ~= 0 then
			k[t].SelectionOutline.Enabled = false
		end

		if s ~= 0 then
			const u = k[s]
			u.SelectionOutline.Color = ai.MainColor()
			u.SelectionOutline.Enabled = true

			const v = e.AbsoluteWindowSize.Y
			const w = u.AbsolutePosition.Y - e.AbsolutePosition.Y
			const x = w + u.AbsoluteSize.Y

			if w < 0 or x > v then
				const y = if w < 0 or u.AbsoluteSize.Y >= v then w else x - v
				const z = math.max(0, e.AbsoluteCanvasSize.Y - v)

				const A = e.CanvasPosition
				e.CanvasPosition = Vector2.new(A.X, math.clamp(A.Y + y, 0, z))
			end
		end
	end

	const function s(t)
		const u = l[t]
		if u and u.IsAvailable() then
			j:ReleaseFocus()
			u.NavigateTo()
		end
	end

	const function t()
		r(0)
		e.CanvasPosition = Vector2.new()

		const u = q
		q = 0

		if o == "" then
			i.Text = "Search settings by name or section"
		else
			local v = 0
			for w, x in m do
				if not x.IsAvailable() or not x.SearchText:find(o, 1, true) then
					continue
				end

				v += 1
				if v > ak then
					continue
				end

				q = v
				const y = q
				local z = k[y]

				if not z then
					const A = aj.CloneResult()
					z = A

					A.LayoutOrder = y + 2
					A.Parent = g
					k[y] = A

					const function B()
						s(y)
					end

					A.Activated:Connect(B)
					A.Back.Activated:Connect(B)

					A.MouseEnter:Connect(function()
						A.BackgroundTransparency = 0.4
					end)
					A.MouseLeave:Connect(function()
						A.BackgroundTransparency = 0
					end)
				end

				if l[y] ~= x then
					l[y] = x
					z.Visible = true
					z.Path.Text = x.Path
					z.Title.Text = x.Title
				end

				const A = x.ID
				const B = if A then ad[A] else nil

				if B == nil then
					z.Value.Text = x.Kind
				elseif type(B) == "boolean" then
					z.Value.Text = if B then "On" else "Off"
				elseif type(B) == "table" then
					const C = {}
					for D, E in B do
						if E then
							table.insert(C, D)
						end
					end

					table.sort(C)
					z.Value.Text = if #C > 0 then table.concat(C, ", ") else "None"
				else
					z.Value.Text = tostring(B)
				end
			end

			i.Text = if q == 0
				then "No matching pages or settings"
				elseif v > q then `{q} of {v} result(s)`
				else `{v} result(s) across the menu`
		end

		for v = q + 1, u do
			k[v].Visible = false
			l[v] = nil
		end
	end

	const function u()
		j:ReleaseFocus()
		if b() and n then
			const v = n
			n = nil
			v.Select()
		end
	end

	j.FocusLost:Connect(function(v)
		const w = if p == 0 then 1 else p
		r(0)

		if v and b() then
			s(w)
		end
	end)

	
	af.Add("search_navigation", ae.InputBegan:Connect(function(v)
		if v.KeyCode == Enum.KeyCode.Tab and b() and j:IsFocused() then
			const w = q

			if w > 0 then
				const x = ae:IsKeyDown(Enum.KeyCode.LeftShift)
					or ae:IsKeyDown(Enum.KeyCode.RightShift)

				if x then
					r(if p <= 1 then w else p - 1)
				else
					r(p % w + 1)
				end
			end
		end
	end))

	j:GetPropertyChangedSignal"Text":Connect(function()
		const v = j.Text
		const w, x = v:gsub("\t", "")

		if x > 0 then
			const y = j.CursorPosition
			j.Text = w

			if y > 0 then
local z, A =v:sub(1, y - 1):gsub("\t", "")
				j.CursorPosition = y - A
			end
		end

		const y = string.lower(w:match"^%s*(.-)%s*$"or "")
		if y ~= o then
			o = y
			t()
		end
	end)

	const function v()
		if b() then
			u()
		else
			const w = ac.SelectedTab
			n = if w then c.Tabs[w.Index] else nil
			d.Select()

			j.Text = ""
			j:CaptureFocus()
		end
	end

	const function w(x)
		m = x
		t()
	end

	return {
		TextBox = j,
		IsOpen = b,
		Close = u,

		Toggle = v,
		SetItems = w,
	}
end
end a.aX=function()local ab=a.cache.aX if not ab then ab={c=aa()}a.cache.aX=ab end return ab.c end end do local function aa()
const ab = a.a()
.TweenService
const ac = a.P()

return function(ad)
	const ae = Instance.new"UIStroke"	ae.Name = "SearchHighlight"
	ae.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	ae.Color = ac.MainColor()
	ae.Thickness = 3
	ae.Parent = ad

	task.delay(0.9, function()
		if not ae.Parent then
			return
		end

		const af = ab:Create(ae, ac.Tween16, {
			Transparency = 1,
		})

		
		af.Completed:Once(function() ae:Destroy() end)
		af:Play()
	end)
end
end a.aY=function()local ab=a.cache.aY if not ab then ab={c=aa()}a.cache.aY=ab end return ab.c end end do local function aa()
local ab

return function(ac, ad)
	if not ab then
		const ae = Instance.new"Frame"		
ab = ae

		ae.BackgroundTransparency = 1
		ae.Size = UDim2.new(1, 0, 0, 20)
	end

	const ae = ab:Clone()
	if ad then
		ae.Size = UDim2.new(1, 0, 0, ad)
	end

	ae.Parent = ac
	return ae
end
end a.aZ=function()local ab=a.cache.aZ if not ab then ab={c=aa()}a.cache.aZ=ab end return ab.c end end do local function aa()a.b()

const ac = a.h()

const ad = a.af()
const ae = a.P()
const af = ae.AddCorner
local ag

const function ah()
	if not ag then
		const ai = Instance.new"Frame"		
ag = ai

		ai.BackgroundColor3 = ae.ObjectColor
		ai.BorderSizePixel = 0
		ai.Size = UDim2.new(1, -15, 0, 20)
		af(ai, 4)

		const aj = Instance.new"TextBox"		
aj.BackgroundTransparency = 1
		aj.ClearTextOnFocus = false
		aj.Font = Enum.Font.GothamBold
		aj.MultiLine = false
		aj.PlaceholderColor3 = Color3.fromRGB(200, 200, 200)
		aj.TextColor3 = Color3.fromRGB(200, 200, 200)
		aj.TextSize = 13
		aj.TextXAlignment = Enum.TextXAlignment.Left
		aj.Text = ""
		aj.Position = UDim2.fromOffset(10, 0)
		aj.Size = UDim2.new(1, -10, 1, 0)
		aj.Parent = ai
	end

	return (ag 


):Clone()
end

return function(
	ai,
	aj,
	ak,
	b,
	c,
	d
)
	const e = ah()
	const f = e.TextBox

	const g = if d then d.Width else nil
	const h = if d then d.Number else nil
	const i = if d then d.Clear else nil

	if g then
		e.Size = UDim2.fromOffset(g, 20)
	end

	local j = if b == nil then "" else tostring(b)

	const function k(l)
		f.Text = if l then j elseif j == "" then aj else `{aj}: {j}`
	end

	
	k(false)
	f.Focused:Connect(function() k(true) end)
	

	f.FocusLost:Connect(function()
		const l = if h then tonumber(f.Text) else f.Text
		if l then
			j = tostring(l)
			if c then
				c(ak, l)
			end
		end

		
		if i then j = "" end
		k(false)
	end)

	ac.BindUpdate(e, ak, function(l)
		if i then
			return
		end

		if l == nil then
			j = ""
		elseif h then
			const m = tonumber(l)
			j = if m then tostring(m) else ""
		else
			j = tostring(l)
		end

		k(f:IsFocused())
	end)

	local l = e
	if d and d.Indent then
		l = Instance.new"Frame"		
l.BackgroundTransparency = 1
		l.Size = if g then UDim2.fromOffset(g + 22, 20) else e.Size

		const m = Instance.new"ImageLabel"		
m.BackgroundTransparency = 1
		m.Image = ae.IndentIcon
		m.Position = UDim2.fromOffset(5, 4)
		m.Size = UDim2.fromOffset(12, 12)
		m.Parent = l

		e.Position = UDim2.fromOffset(22, 0)
		e.Size = UDim2.new(1, -22, 1, 0)
		e.Parent = l
	end

	ad.Bind(l, d and d.ShowIf)
	l.Parent = ai
	return l
end
end a.a_=function()local ab=a.cache.a_ if not ab then ab={c=aa()}a.cache.a_=ab end return ab.c end end do local function aa()a.b()

const ac = a.h()

const ad = a.a()
const ae = ad.TextService
const af = ad.TweenService

const ag = a.ae()
const ah = a.af()
const ai = a.P()
const aj = ai.AddCorner

const ak = "rbxassetid://266543268"
local b

return function(c, d, e, f)
	if not b then
		const g = Instance.new"TextButton"		
b = g

		g.AutoButtonColor = false
		g.BorderSizePixel = 0
		g.ClipsDescendants = true
		g.Font = Enum.Font.GothamBold
		g.TextColor3 = Color3.new(1, 1, 1)
		g.TextSize = 13
		g.Size = UDim2.fromOffset(91, 20)
		aj(g, 4)
	end

	const g = b:Clone()
	ai.BindMainColor(g)
	g.Text = d

	const h = if f then f.Confirm else nil
	const i = if h then ag(d, h) else nil

	const j = ae:GetTextSize(d, 13, Enum.Font.GothamBold, Vector2.new(300, 0)).X + 20
	g.Size = UDim2.fromOffset(j, 20)

	g.Activated:Connect(function()
		const k = Instance.new"ImageLabel"		
k.BackgroundTransparency = 1
		k.ImageTransparency = 0.5
		k.Image = ak
		k.Parent = g

		const l = ad.UserInputService:GetMouseLocation()
		k.Position = UDim2.fromOffset(l.X - k.AbsolutePosition.X, l.Y - k.AbsolutePosition.Y)

		const m = g.AbsoluteSize.X * 1.5
		const n = af:Create(k, ai.Tween16, {
			Size = UDim2.fromOffset(m, m),
			Position = UDim2.new(0.5, -m / 2, 0.5, -m / 2),
			ImageTransparency = 1,
		})

		
		n.Completed:Once(function() k:Destroy() end)
		n:Play()

		if e and (not i or i()) then
			ac.RunAction(e)
		end
	end)

	ah.Bind(g, f and f.ShowIf)
	g.Parent = c
	return g
end
end a.a0=function()local ab=a.cache.a0 if not ab then ab={c=aa()}a.cache.a0=ab end return ab.c end end do local function aa()a.b()

const ac = a.h()

const ad = a.a()
const ae = ad.GuiService

const af = a.aa()
const ag = a.a0()
const ah = a.ab()
const ai = a.ao()
const aj = a.aZ()
const ak = a.a_()

const b = a.af()
const c = a.P()
const d = c.OriginalColor
local e

const function f(g)	
return string.format("%d, %d, %d", math.round(g.R * 255), math.round(g.G * 255), math.round(g.B * 255))
end

const function g()
	if not e then
		const h = Instance.new"Frame"		
e = h

		h.BackgroundTransparency = 1
		h.BorderSizePixel = 0
		h.Size = UDim2.fromOffset(180, 180)

		const i = Instance.new"UIDragDetector"		
i.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		i.Parent = h

		const j = Instance.new"ImageLabel"		
j.BackgroundTransparency = 1
		j.Image = "rbxassetid://102199950536953"
		j.Size = UDim2.fromScale(1, 1)
		j.Parent = h

		const k = Instance.new"ImageLabel"		
k.AnchorPoint = Vector2.new(0.5, 0.5)
		k.BackgroundTransparency = 1
		k.Image = "rbxassetid://93079291196574"
		k.Size = UDim2.fromOffset(20, 20)
		k.Parent = j
	end

	return (e 




):Clone()
end

return function(
	h,
	i,
	j,
	k,
	l,
	m,
	n
)
	const o, p = pcall(Color3.fromHex, l)
	const q = if o then p else c.MainColor()

	const r = ag(i, j)
	b.Bind(r, n and n.ShowIf)

	local s	
local t
	
local u = q
	local v, w, x = q:ToHSV()

	const y = `colorpicker:{k}:brightness`
	const z = `colorpicker:{k}:hex`
	const A = `colorpicker:{k}:rgb`

	r.Activated:Connect(function()
		if t then
			t:Destroy()
			t = nil

			s = nil
			return
		end

		const B = ah(h.Screen, h.Main, "Color Picker")
		t = B.Instance

		B.Box.TextBox:Destroy()
		aj(B.Box, 10)

		B.Instance.Destroying:Once(function()
			t = nil
			s = nil
		end)

		const C = ae:GetGuiInset()
		local D		
local E
		
const F = g()
		const G = F.ImageLabel.ImageLabel
		F.Parent = B.Box

		const H = ai(B.Box, "", y, 0, 1, x, function(H, I)
			if s then
				s(v, w, I, true)
			end
		end, { Step = 0.01, NoTextBox = true })

		const I = ac.GetUpdateEvent(y)
		H.BackgroundColor3 = Color3.new(1, 1, 1)

		for J, K in H:GetChildren() do
			if K:IsA"GuiObject"and K.Name ~= "Drag" then
				K.Visible = false
			end
		end

		ak(B.Box, "Hex", z, "", function(J, K)
			if s and type(K) == "string" then
				const L, M = pcall(Color3.fromHex, K)

				if L then
					const N, O, P = M:ToHSV()
					s(N, O, P, true)
				else
					D(`#{u:ToHex()}`)
				end
			end
		end)

		ak(B.Box, "RGB", A, "", function(J, K)
			if s and type(K) == "string" then
				local L, M, N = K:match"^(%d+),%s*(%d+),%s*(%d+)$"				
L, M, N = tonumber(L), tonumber(M), tonumber(N)

				if L and M and N and L <= 255 and M <= 255 and N <= 255 then
					const O = Color3.fromRGB(L, M, N)
					const P, Q, R = O:ToHSV()
					s(P, Q, R, true)
				else
					E(f(u))
				end
			end
		end)

		D = ac.GetUpdateEvent(z)		
E = ac.GetUpdateEvent(A)
		
ac.Events[y] = nil
		ac.Events[z] = nil
		ac.Events[A] = nil

		const J = Instance.new"ImageLabel"		
J.AnchorPoint = Vector2.new(0.5, 0.5)
		J.BackgroundTransparency = 1
		J.Image = "rbxassetid://15702060640"
		J.Size = UDim2.fromOffset(20, 20)
		J.Parent = H

		const K = Instance.new"UIGradient"		
K.Parent = H

		s = function(L, M, N, O)
			v, w, x = L, M, N
			const P = Color3.fromHSV(L, M, N)
			u = P

			K.Color = ColorSequence.new(Color3.new(), Color3.fromHSV(L, M, 1))
			J.Position = UDim2.fromScale(N, 0.5)

			const Q = M / 2
			const R = L * 2 * math.pi - math.pi
			G.Position = UDim2.fromScale(0.5 + math.cos(R) * Q, 0.5 - math.sin(R) * Q)

			if I then
				I(N)
			end

			const S = `#{P:ToHex()}`
			D(S)
			E(f(P))

			if O and m then
				m(k, S)
			end
		end

		F.UIDragDetector.DragContinue:Connect(function(L)
			if s then
				const M = (L - C - F.AbsolutePosition) / F.AbsoluteSize - Vector2.new(0.5, 0.5)
				const N = M * Vector2.new(1, -1)

				const O = (math.atan2(N.Y, N.X) + math.pi) / (2 * math.pi)
				const P = math.min(N.Magnitude * 2, 1)
				s(O, P, x, true)
			end
		end)

		s(v, w, x)
		const L = af(B.Bar, "Reset", UDim2.new(1, -155, 0, 3.5))

		L.Activated:Connect(function()
			if s then
				const M, N, O = d:ToHSV()
				s(M, N, O, true)
			end
		end)
	end)

	ac.GetEvents(k).Update = function(B)
		if type(B) == "string" then
			const C, D = pcall(Color3.fromHex, B)

			if C and D:ToHex() ~= u:ToHex() then
				u = D
				v, w, x = D:ToHSV()

				if s then
					s(v, w, x)
				end
			end
		end
	end

	return r
end
end a.a1=function()local ab=a.cache.a1 if not ab then ab={c=aa()}a.cache.a1=ab end return ab.c end end do local function aa()a.b()

const ac = a.h()
const ad = a.P()

const ae = a.aY()
const af = a.aV()
const ag = a.aj()
const ah = a.aZ()
const ai = a.au()
const aj = a.ag()
const ak = a.aq()
const b = a.ao()
const c = a.a_()
const d = a.a0()
const e = a.a1()

const function f(g, h, i)
	ac.Set(g, h, i)
end

const function g(
	h,
	i,
	j,
	k,
	l,
	m,
	n
)	
const function o()		
return l.Visible and not n.IsHidden()
	end

	const function p()
		m.Select()
		m.SelectGroup(n)
		n.SetOpen(true)

		task.delay(0.12, function()
			local q = l.Parent
			while q and not q:IsA"ScrollingFrame"do
				q = q.Parent
			end

			if not q or not q:IsA"ScrollingFrame"then
				return
			end

			const r = l.AbsolutePosition.Y - q.AbsolutePosition.Y + q.CanvasPosition.Y - 12
			const s = math.max(0, q.AbsoluteCanvasSize.Y - q.AbsoluteWindowSize.Y)
			q.CanvasPosition = Vector2.new(0, math.clamp(r, 0, s))
			ae(l)
		end)
	end

	return {
		Title = h,
		Path = i,
		Kind = j,
		ID = k,
		SearchText = string.lower(`{h}{k or ""}`),
		IsAvailable = o,
		NavigateTo = p,
	}
end

return function(h, i)	
const j = {}

	for k, l in i do
		local m = false
		local n = false

		const o= {}
		const p= {}

		for q, r in l.Children do
			if r.Kind == "navbar" then
				m = true
				p[r] = {}

				for s, t in r.Children do
					table.insert(o, {
						Data = t,
						Group = r,
					})
				end
			else
				table.insert(o, {
					Data = r,
				})
			end
		end

		for q, r in o do
			const s = r.Data.Options
			if s and s.Right then
				n = true
				break
			end
		end

		
		const q = af(h, l.Title, l.Icon, n, m)

		for r, s in o do
			const t = s.Data
			const u = s.Group

			const v = ag(
				q,
				t.Title,
				q.Left.Frame,
				if q.Right then q.Right.Frame else nil,
				t.Options
			)

			if u then
				table.insert(p[u], v)
			end

			if not t.Children then
				continue
			end

			const w = if u and u.Title ~= t.Title
				then `{l.Title} / {u.Title} / {t.Title}`
				else `{l.Title} / {t.Title}`

			for x, y in t.Children do
				local z				
local A
				
if y.Kind == "label" then
					ai(v.Box, y.Text, y.ID, y.Options)
					continue
				elseif y.Kind == "space" then
					ah(v.Box, y.Height)
					continue
				elseif y.Kind == "button" then
					z = d(v.Box, y.Title, y.ID, y.Options)
					A = "Button"
				elseif y.Kind == "switch" then
					const B = ac.Values[y.ID]
					const C = if type(B) == "boolean" then B else y.Default

					z = aj(v.Box, y.Title, y.ID, C, f, y.Options)
					A = "Switch"
				elseif y.Kind == "dropdown" then
					const B = ac.Values[y.ID]
					const C = if B ~= nil then B else y.Default

					const D = y.Options
					const E = if D and D.Clear then ac.RunAction else f

					local F					
F = ak(
						v.Box,
						y.Title,
						y.ID,
						y.Values,
						C,
						E,
						D,
						function(G)
							v.SetChildHeight(F, G)
						end
					)

					z = F
					A = "Dropdown"
				elseif y.Kind == "slider" then
					A = "Slider"
					const B = ac.Values[y.ID]

					const C = if type(B) == "number"
							and B <= y.Max
							and B >= y.Min
						then B
						else (y.Default or y.Min)

					z = b(
						v.Box,
						y.Title,
						y.ID,
						y.Min,
						y.Max,
						C,
						f,
						y.Options
					)
				elseif y.Kind == "textbox" then
					const B = ac.Values[y.ID]
					const C = if B ~= nil then B else y.Default
					const D = y.Options

					const E= if D and D.Clear
						then ac.RunAction
						else f

					z = c(v.Box, y.Title, y.ID, C, E, D)
					A = "TextBox"
				elseif y.Kind == "colorpicker" then
					const B = ac.Values[y.ID]

					const C = if type(B) ~= "string"
						then (y.Default or `#{ad.OriginalColor:ToHex()}`)
						else B

					
					z = e(h, v.Box, y.Title, y.ID, C, f, y.Options)
					A = "ColorPicker"
				else
					warn(`Unknown item kind: {y.Kind}`)
					continue
				end

				table.insert(j, g(y.Title, w, A, y.ID, z, q, v))
			end
		end

		for r, s in l.Children do
			if s.Kind == "navbar" then
				q.AddNavGroup(s.Title, p[s])
			end
		end
	end

	return j
end
end a.a2=function()local ab=a.cache.a2 if not ab then ab={c=aa()}a.cache.a2=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()

const ad = a.a()
const ae = ad.CoreGui
const af = ad.UserInputService
const ag = ad.WaitWhile

const ah = a.e()
const ai = a.h()
const aj = a.B()
const ak = a.v().List

const b = a.P()
const c = b.AddCorner
const d = b.AddPadding
const e = b.AddListLayout

const f = a.aa()
const g = a.aQ()
const h = a.aU()
const i = a.aX()

const j = a._()
const k = a.a2()

return function(l)	
if _G.atlas then
		_G.atlas:Destroy()

		ag(function()
			return _G.atlas ~= nil
		end, 3)
	end

	const m = Instance.new"ScreenGui"	
m.DisplayOrder = -1	
m.ScreenInsets = Enum.ScreenInsets.None
	m.Parent = if gethui then gethui() else ae
	_G.atlas = m

	const n = m.AbsoluteSize.X >= 850 and m.AbsoluteSize.Y >= 500
	ac.Desktop = n

	const o = if n then Vector2.new(750, 407) else Vector2.new(450, 280)
	const p= {}

	



const q = (Instance.new"Frame")	
q.Active = true
	q.BackgroundColor3 = b.BackgroundColor
	q.BorderSizePixel = 0
	q.ClipsDescendants = true
	c(q, 5)
	q.Parent = m

	const r = Instance.new"Frame"	
r.BackgroundColor3 = b.TabsBackColor
	r.BorderSizePixel = 0
	r.Position = UDim2.fromOffset(0, 25)
	r.Size = UDim2.new(0, 90, 1, -25)
	c(r, 5)
	r.Parent = q

	const s = Instance.new"ScrollingFrame"	
s.AutomaticCanvasSize = Enum.AutomaticSize.Y
	s.BackgroundTransparency = 1
	s.BorderSizePixel = 0
	s.CanvasSize = UDim2.new()
	s.ScrollBarThickness = 0
	s.ScrollingDirection = Enum.ScrollingDirection.Y
	s.Position = UDim2.fromOffset(5, 5)
	s.Size = UDim2.new(1, -5, 1, -10)
	d(s, { Right = 10, Bottom = 10 })
	e(s, 4)
	s.Parent = r

	const function t(u)
		const v = u.X >= 700 and u.Y >= 350

		if v ~= ac.Desktop then
			ac.Desktop = v

			const w = ac.SelectedTab
			const x = if w then p[w.Index] else nil

			if x then
				x.SetLayout(v)
			end
		end
	end

	const u = j(q, l, m, o, Vector2.new(450, 280), {
		OnSizeChanged = t,
		PreviewDrag = true,
	})

	const v = u.Bar
	const w = v.TextLabel

	const function x(y)
		
		const z = if y and y:match"%S"then y else nil
		w.Text = z or l
	end

	q.Position = b.CenteredPosition(m.AbsoluteSize, u.GetExpandedSize())

	ac.Notify = g(m)
	local y
	
const z = h(m, q)
	const A = f(v, "Console", UDim2.new(1, -90, 0.1, 0))
	A.Activated:Connect(z.Toggle)
	ac.Console = z

	
	ah.Add("keybinds", af.InputBegan:Connect(function(B)
		if B.KeyCode == Enum.KeyCode.Semicolon then
			if af:GetFocusedTextBox() then
				return
			end

			q.Visible = not q.Visible
			return
		end

		if y then
			if B.KeyCode == Enum.KeyCode.Escape and y.IsOpen() then
				y.Close()
				return
			end

			if B.KeyCode == Enum.KeyCode.F and (
				af:IsKeyDown(Enum.KeyCode.LeftControl)
				or af:IsKeyDown(Enum.KeyCode.RightControl)
			) then
				const C = af:GetFocusedTextBox()
				if not C or C == y.TextBox then
					q.Visible = true
					u.SetCollapsed(false)
					y.Toggle()
				end
			end
		end
	end))

	m.Destroying:Connect(function()
		ai.SaveConfig(true)
		ac.Active = false
		ah.DisconnectAll()
		aj.CancelAll()

		



const B = ac.Gyro
		const C = ac.Root

		if B then
			B:Destroy()
			ac.Gyro = nil
		end

		ag(function()
			return C.AssemblyLinearVelocity.Magnitude > 0.1
		end, 2)

		for D in ak do
			restorefunction(D)
		end

		if _G.atlas == m then
			_G.atlas = nil
		end
	end)

	








const B= function(B, C)
		y = i(B)
		const D = f(v, "Search", UDim2.new(1, -155, 0.1, 0))
		D.Activated:Connect(y.Toggle)

		const E = k(B, C)
		y.SetItems(E)
	end

	return {
		Screen = m,
		Main = q,
		TabButtons = s,
		Tabs = p,

		SetTitle = x,
		Load = B,
	}
end
end a.a3=function()local ab=a.cache.a3 if not ab then ab={c=aa()}a.cache.a3=ab end return ab.c end end do local function aa()
return {
	BlueHQ = Vector3.new(282, 5, 83),
	RedHQ = Vector3.new(-325, 21, 197),
	GummyBearShop = Vector3.new(273, 25270, -785),
	DiamondMaskShop = Vector3.new(-337, 132, -390),
	LavaShop = Vector3.new(298, 26, 272),

	["Petal Shop"] = Vector3.new(-500, 50, 450),
	EventShop = Vector3.new(-230, 16, 400),
	BasicShop = Vector3.new(77, 5, 293),
	ProShop = Vector3.new(165, 69, -155),
	Mountaintop = Vector3.new(-19, 177, -160),
	CoconutShop = Vector3.new(-140, 72, 500),
	DapperBeequipShop = Vector3.new(504, 139, -366),
	DapperPlanterShop = Vector3.new(540, 139, -325),
	BadgeBearersGuild = Vector3.new(-390, 69, -25),
	MasterRoomShop = Vector3.new(-487, 70, 1),

	DigitalBeeShop = Vector3.new(-473, 61, 111),
	RoyalJellyShop = Vector3.new(-298, 52, 68),
	BasicEggShop = Vector3.new(-140, 2, 240),
	TreatShop = Vector3.new(-230, 5, 89),
}
end a.a4=function()local ab=a.cache.a4 if not ab then ab={c=aa()}a.cache.a4=ab end return ab.c end end do local function aa()a.b()














const function ac(ad, ae)	
return ad.Priority < ae.Priority or (ad.Priority == ae.Priority and ad.Serial < ae.Serial)
end

const function ad(ae, af)
	local ag = af.Index

	while ag > 1 do
		const ah = math.floor(ag / 2)
		const ai = ae[ah]

		if not ac(af, ai) then
			break
		end

		ae[ag] = ai
		ai.Index = ag
		ag = ah
	end

	ae[ag] = af
	af.Index = ag
end

const function ae(af)	
const ag = af[1]
	const ah = table.remove(af)
	const ai = #af

	if ai > 0 and ah then
		local aj = 1

		while aj * 2 <= ai do
			local ak = aj * 2
			if ak < ai and ac(af[ak + 1], af[ak]) then
				ak += 1
			end

			
			const b = af[ak]
			if not ac(b, ah) then break end
			

			af[aj] = b
			b.Index = aj
			aj = ak
		end

		af[aj] = ah
		ah.Index = aj
	end

	return ag
end

const function af(
	ag,
	ah,
	ai,
	aj
)	
const ak= {}
	local b = ai
	local c = ag[b]

	while c do
		
		const d = c.Parent
		if not d then break end
		

		const e = {
			Position = ah[b],
			Label = c.Label,
		}

		


b = d
		c = ag[b]
		ak[#ak + 1] = e
	end

	const d = #ak
	for e = 1, math.floor(d / 2) do
		const f = d - e + 1
		ak[e], ak[f] = ak[f], ak[e]
	end

	const e = {
		Position = aj,
		Label = "",
	}

	



ak[d + 1] = e
	return ak
end

return function(
	ag,
	ah,
	ai,
	aj,
	ak,
	b,
	c,
	d
)	
const e = if d then d.Edges else nil
	const f = if d then d.Nodes else nil

	if f and (f[ai] or f[aj]) then
		return nil
	end

	const g = ag[aj]
	const h = if c
			and next(c)
			and (b - ak).Magnitude >= 300
		then c
		else nil

	const i= {
		Serial = ai,
		Cost = 0,
		Heuristic = 0,
		Priority = 0,
		Index = 1,
		Label = "",
	}

	const j = { i }
	const k= { [ai] = i }

	while #j > 0 do
		const l = ae(j)
		const m = l.Serial

		if m == aj then
			return af(k, ag, m, b)
		end

		l.Index = 0
		const n = ah[m]
		const o = if e then e[m] else nil

		if not n then
			continue
		end

		const p = ag[m]
		const q = if h then h[m] else nil
		local r
		
for s, t in n do
			if (o and o[s]) or (f and f[s]) then
				continue
			end

			const u = k[s]
			const v = ag[s]

			if (u and u.Index == 0) or not v then
				continue
			end

			local w			
if q and q[s] == t then
				w = r or (ak - p).Magnitude * 0.7
				r = w
			else
				w = (v - p).Magnitude
			end

			const x = l.Cost + w

			if u then
				if x >= u.Cost then
					continue
				end

				u.Cost = x
				u.Priority = x + u.Heuristic
				u.Parent = m
				u.Label = t
				ad(j, u)
			else
				const y = if h then 0 else (v - g).Magnitude

				const z= {
					Serial = s,
					Cost = x,
					Heuristic = y,
					Priority = x + y,
					Index = #j + 1,
					Parent = m,
					Label = t,
				}

				k[s] = z
				ad(j, z)
			end
		end
	end

	return nil
end
end a.a5=function()local ab=a.cache.a5 if not ab then ab={c=aa()}a.cache.a5=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.h()


















local ad = ac.State.hide_decorations == true
ac.Subscribe("hide_decorations", function(ae)
	if ae == true then
		ad = true
	end
end)

const ae= {
	Requires35Bees = function()
		return ab.Bees < 35
	end,
	DecorationsDestroyed = function()
		return ad or ac.State.hide_decorations == true
	end,
}

const function af(ag, ah, ai)
	local aj = ag[ah]

	if not aj then
		aj = {}
		ag[ah] = aj
	end

	aj[ai] = true
end

return function(ag, ah)	
const ai= {}
	const aj= {}
	const ak= {}

	const function b(c)		
const d = ak[c]
		if d ~= nil then
			return d
		end

		const e = ae[c]
		local f = true

		if e then
			f = e()
		end

		ak[c] = f
		return f
	end

	for c, d in ag do
		if #d == 0 or not b(c) then
			continue
		end

		for e, f in d do
			af(ai, f.From, f.To)

			if f.BothWays then
				af(ai, f.To, f.From)
			end
		end
	end

	for c, d in ah do
		if #d > 0 and b(c) then
			for e, f in d do
				aj[f] = true
			end
		end
	end

	const c = if next(ai) then ai else nil
	const d = if next(aj) then aj else nil
	return if c or d then { Edges = c, Nodes = d } else nil
end
end a.a6=function()local ab=a.cache.a6 if not ab then ab={c=aa()}a.cache.a6=ab end return ab.c end end do local function aa()a.b()












const function ac(ad)	
	
const ae = #ad
	if ae == 0 then return nil end
	

	if ae == 1 then
		return { Entry = ad[1], Axis = "X" }
	end

	const af = ad[1].Position
	local ag, ah, ai = af.X, af.Y, af.Z
	local aj, ak, b = ag, ah, ai

	for c = 2, ae do
		const d = ad[c].Position
		ag = math.min(ag, d.X)
		ah = math.min(ah, d.Y)
		ai = math.min(ai, d.Z)

		aj = math.max(aj, d.X)
		ak = math.max(ak, d.Y)
		b = math.max(b, d.Z)
	end

	const c, d, e = aj - ag, ak - ah, b - ai
	const f= if c >= d and c >= e then "X" elseif d >= e then "Y" else "Z"

	table.sort(ad, function(g, h)
		return g.Position[f] < h.Position[f]
	end)

	const g = (ae + 1) // 2
	const h= {}
	const i= {}

	table.move(ad, 1, g - 1, 1, h)
	table.move(ad, g + 1, ae, 1, i)

	return {
		Entry = ad[g],
		Axis = f,
		Left = ac(h),
		Right = ac(i),
	}
end

const function ad(
	ae,
	af,
	ag,
	ah,
	ai,
	aj
)	
const ak, b = ae.Entry, ae.Axis
	local c, d = ae.Left, ae.Right

	const e= (af )[b] - (ak ).Position[b]
	const f = e * e

	if e > 0 then
		c, d = d, c
	end

	if c then
		ag, ah = ad(c, af, ag, ah, ai, aj)
	end

	if not (f <= ah) then
		return ag, ah
	end

	const g = ak.Position - af
	const h = g:Dot(g)
	if
		h < ah
		and not (aj and aj[ak.Id])
		and not (ai and workspace:Raycast(af, g, ai))
	then
		ag, ah = ak.Id, h
	end

	if d and f <= ah then
		return ad(d, af, ag, ah, ai, aj)
	end

	return ag, ah
end

return function(ae)
	const af= {}
	for ag, ah in ae do
		af[#af + 1] = { Id = ag, Position = ah }
	end

	const ag = ac(af)
	return function(ah, ai, aj, ak)		
if not ag then
			return nil
		end

		const b = ai or math.huge
		return (ad(ag, ah, nil, b * b, aj, ak))
	end
end
end a.a7=function()local ab=a.cache.a7 if not ab then ab={c=aa()}a.cache.a7=ab end return ab.c end end do local function aa()
return {
	[1] = Vector3.new(47, 30, 479),
	[2] = Vector3.new(47, 30, 492),
	[3] = Vector3.new(47, 30, 505),
	[4] = Vector3.new(47, 30, 518),
	[5] = Vector3.new(47, 30, 531),
	[6] = Vector3.new(47, 30, 544),
	[7] = Vector3.new(47, 30, 557),
	[8] = Vector3.new(60, 30, 479),
	[9] = Vector3.new(60, 30, 492),
	[10] = Vector3.new(60, 30, 505),
	[11] = Vector3.new(60, 30, 518),
	[12] = Vector3.new(60, 30, 531),
	[13] = Vector3.new(60, 30, 544),
	[14] = Vector3.new(60, 30, 557),
	[15] = Vector3.new(73, 30, 479),
	[16] = Vector3.new(73, 30, 492),
	[17] = Vector3.new(73, 30, 505),
	[18] = Vector3.new(73, 30, 518),
	[19] = Vector3.new(73, 30, 531),
	[20] = Vector3.new(73, 30, 544),
	[21] = Vector3.new(73, 30, 557),
	[22] = Vector3.new(86, 30, 479),
	[23] = Vector3.new(86, 30, 492),
	[24] = Vector3.new(86, 30, 505),
	[25] = Vector3.new(86, 30, 518),
	[26] = Vector3.new(86, 30, 531),
	[27] = Vector3.new(86, 30, 544),
	[28] = Vector3.new(86, 30, 557),
	[31] = Vector3.new(99, 30, 505),
	[32] = Vector3.new(99, 30, 518),
	[33] = Vector3.new(99, 30, 531),
	[34] = Vector3.new(99, 30, 544),
	[35] = Vector3.new(99, 30, 557),
	[38] = Vector3.new(112, 30, 505),
	[39] = Vector3.new(112, 30, 518),
	[40] = Vector3.new(112, 30, 531),
	[41] = Vector3.new(112, 30, 544),
	[42] = Vector3.new(112, 30, 557),
	[43] = Vector3.new(89, 18, -61),
	[44] = Vector3.new(89, 18, -48),
	[45] = Vector3.new(89, 18, -35),
	[46] = Vector3.new(89, 18, -22),
	[47] = Vector3.new(89, 18, -9),
	[48] = Vector3.new(89, 18, 4),
	[49] = Vector3.new(102, 18, -61),
	[50] = Vector3.new(102, 18, -48),
	[51] = Vector3.new(102, 18, -35),
	[52] = Vector3.new(102, 18, -22),
	[53] = Vector3.new(102, 18, -9),
	[54] = Vector3.new(102, 18, 4),
	[55] = Vector3.new(115, 18, -61),
	[56] = Vector3.new(115, 18, -48),
	[57] = Vector3.new(115, 18, -35),
	[58] = Vector3.new(115, 18, -22),
	[59] = Vector3.new(115, 18, -9),
	[60] = Vector3.new(115, 18, 4),
	[61] = Vector3.new(128, 18, -61),
	[62] = Vector3.new(128, 18, -48),
	[63] = Vector3.new(128, 18, -35),
	[64] = Vector3.new(128, 18, -22),
	[65] = Vector3.new(128, 18, -9),
	[66] = Vector3.new(128, 18, 4),
	[67] = Vector3.new(141, 18, -61),
	[68] = Vector3.new(141, 18, -48),
	[69] = Vector3.new(141, 18, -35),
	[70] = Vector3.new(141, 18, -22),
	[71] = Vector3.new(141, 18, -9),
	[72] = Vector3.new(141, 18, 4),
	[73] = Vector3.new(154, 18, -61),
	[74] = Vector3.new(154, 18, -48),
	[75] = Vector3.new(154, 18, -35),
	[76] = Vector3.new(154, 18, -22),
	[77] = Vector3.new(154, 18, -9),
	[78] = Vector3.new(154, 18, 4),
	[79] = Vector3.new(167, 18, -61),
	[80] = Vector3.new(167, 18, -48),
	[81] = Vector3.new(167, 18, -35),
	[82] = Vector3.new(167, 18, -22),
	[83] = Vector3.new(167, 18, -9),
	[84] = Vector3.new(167, 18, 4),
	[85] = Vector3.new(180, 18, -61),
	[86] = Vector3.new(180, 18, -48),
	[87] = Vector3.new(180, 18, -35),
	[88] = Vector3.new(180, 18, -22),
	[89] = Vector3.new(180, 18, -9),
	[90] = Vector3.new(180, 18, 4),
	[91] = Vector3.new(193, 18, -61),
	[92] = Vector3.new(193, 18, -48),
	[93] = Vector3.new(193, 18, -35),
	[94] = Vector3.new(193, 18, -22),
	[95] = Vector3.new(193, 18, -9),
	[96] = Vector3.new(193, 18, 4),
	[97] = Vector3.new(206, 18, -61),
	[98] = Vector3.new(206, 18, -48),
	[99] = Vector3.new(206, 18, -35),
	[100] = Vector3.new(206, 18, -22),
	[101] = Vector3.new(206, 18, -9),
	[102] = Vector3.new(206, 18, 4),
	[103] = Vector3.new(29, 18, -48),
	[104] = Vector3.new(29, 18, -35),
	[105] = Vector3.new(29, 18, -22),
	[106] = Vector3.new(29, 18, -9),
	[107] = Vector3.new(29, 18, 4),
	[108] = Vector3.new(29, 18, 17),
	[109] = Vector3.new(29, 18, 30),
	[110] = Vector3.new(29, 18, 43),
	[112] = Vector3.new(42, 18, -48),
	[113] = Vector3.new(42, 18, -35),
	[114] = Vector3.new(42, 18, -22),
	[115] = Vector3.new(42, 18, -9),
	[116] = Vector3.new(42, 18, 4),
	[117] = Vector3.new(42, 18, 17),
	[118] = Vector3.new(42, 18, 30),
	[119] = Vector3.new(42, 18, 43),
	[121] = Vector3.new(55, 18, -48),
	[122] = Vector3.new(55, 18, -35),
	[123] = Vector3.new(55, 18, -22),
	[124] = Vector3.new(55, 18, -9),
	[125] = Vector3.new(55, 18, 4),
	[126] = Vector3.new(55, 18, 17),
	[127] = Vector3.new(55, 18, 30),
	[128] = Vector3.new(55, 18, 43),
	[130] = Vector3.new(68, 18, -48),
	[131] = Vector3.new(68, 18, -35),
	[132] = Vector3.new(68, 18, -22),
	[133] = Vector3.new(68, 18, -9),
	[134] = Vector3.new(68, 18, 4),
	[135] = Vector3.new(68, 18, 17),
	[136] = Vector3.new(68, 18, 30),
	[137] = Vector3.new(68, 18, 43),
	[139] = Vector3.new(81, 18, -48),
	[140] = Vector3.new(81, 18, -35),
	[141] = Vector3.new(81, 18, -22),
	[142] = Vector3.new(81, 18, -9),
	[143] = Vector3.new(81, 18, 4),
	[144] = Vector3.new(81, 18, 17),
	[146] = Vector3.new(81, 18, 43),
	[147] = Vector3.new(81, 18, 56),
	[148] = Vector3.new(-132, 18, 4),
	[149] = Vector3.new(-132, 18, 17),
	[151] = Vector3.new(-132, 18, 43),
	[152] = Vector3.new(-132, 18, 56),
	[153] = Vector3.new(-119, 18, 4),
	[154] = Vector3.new(-119, 18, 17),
	[155] = Vector3.new(-119, 18, 30),
	[156] = Vector3.new(-119, 18, 43),
	[157] = Vector3.new(-119, 18, 56),
	[158] = Vector3.new(-106, 18, 4),
	[159] = Vector3.new(-106, 18, 17),
	[160] = Vector3.new(-106, 18, 30),
	[161] = Vector3.new(-106, 18, 43),
	[162] = Vector3.new(-106, 18, 56),
	[163] = Vector3.new(169, 18, 20),
	[164] = Vector3.new(169, 18, 33),
	[165] = Vector3.new(169, 18, 46),
	[166] = Vector3.new(169, 18, 59),
	[167] = Vector3.new(182, 18, 20),
	[168] = Vector3.new(182, 18, 33),
	[169] = Vector3.new(182, 18, 46),
	[171] = Vector3.new(195, 18, 20),
	[172] = Vector3.new(195, 18, 33),
	[173] = Vector3.new(195, 18, 46),
	[174] = Vector3.new(195, 18, 59),
	[176] = Vector3.new(92, 34, 36),
	[177] = Vector3.new(92, 34, 49),
	[178] = Vector3.new(92, 34, 62),
	[179] = Vector3.new(105, 34, 23),
	[180] = Vector3.new(105, 34, 36),
	[181] = Vector3.new(105, 34, 49),
	[182] = Vector3.new(105, 34, 62),
	[183] = Vector3.new(118, 34, 23),
	[184] = Vector3.new(118, 34, 36),
	[185] = Vector3.new(118, 34, 49),
	[186] = Vector3.new(118, 34, 62),
	[188] = Vector3.new(131, 34, 36),
	[189] = Vector3.new(131, 34, 49),
	[190] = Vector3.new(131, 34, 62),
	[192] = Vector3.new(144, 34, 36),
	[193] = Vector3.new(144, 34, 49),
	[194] = Vector3.new(144, 34, 62),
	[195] = Vector3.new(157, 34, 23),
	[196] = Vector3.new(157, 34, 36),
	[197] = Vector3.new(157, 34, 49),
	[198] = Vector3.new(157, 34, 62),
	[199] = Vector3.new(121, 2, 149),
	[200] = Vector3.new(121, 2, 162),
	[201] = Vector3.new(121, 2, 175),
	[202] = Vector3.new(121, 2, 188),
	[203] = Vector3.new(121, 2, 201),
	[204] = Vector3.new(121, 2, 214),
	[205] = Vector3.new(121, 2, 227),
	[206] = Vector3.new(121, 2, 240),
	[207] = Vector3.new(134, 2, 149),
	[208] = Vector3.new(134, 2, 162),
	[209] = Vector3.new(134, 2, 175),
	[210] = Vector3.new(134, 2, 188),
	[211] = Vector3.new(134, 2, 201),
	[212] = Vector3.new(134, 2, 214),
	[213] = Vector3.new(134, 2, 227),
	[214] = Vector3.new(134, 2, 240),
	[215] = Vector3.new(147, 2, 149),
	[216] = Vector3.new(147, 2, 162),
	[217] = Vector3.new(147, 2, 175),
	[218] = Vector3.new(147, 2, 188),
	[219] = Vector3.new(147, 2, 201),
	[220] = Vector3.new(147, 2, 214),
	[221] = Vector3.new(147, 2, 227),
	[222] = Vector3.new(147, 2, 240),
	[223] = Vector3.new(160, 2, 149),
	[224] = Vector3.new(160, 2, 162),
	[225] = Vector3.new(160, 2, 175),
	[226] = Vector3.new(160, 2, 188),
	[227] = Vector3.new(160, 2, 201),
	[228] = Vector3.new(160, 2, 214),
	[229] = Vector3.new(160, 2, 227),
	[230] = Vector3.new(160, 2, 240),
	[231] = Vector3.new(173, 2, 149),
	[232] = Vector3.new(173, 2, 162),
	[233] = Vector3.new(173, 2, 175),
	[234] = Vector3.new(173, 2, 188),
	[235] = Vector3.new(173, 2, 201),
	[236] = Vector3.new(173, 2, 214),
	[237] = Vector3.new(173, 2, 227),
	[238] = Vector3.new(173, 2, 240),
	[239] = Vector3.new(186, 2, 149),
	[240] = Vector3.new(186, 2, 162),
	[241] = Vector3.new(186, 2, 175),
	[242] = Vector3.new(186, 2, 188),
	[243] = Vector3.new(186, 2, 201),
	[244] = Vector3.new(186, 2, 214),
	[245] = Vector3.new(186, 2, 227),
	[246] = Vector3.new(186, 2, 240),
	[247] = Vector3.new(199, 2, 149),
	[248] = Vector3.new(199, 2, 162),
	[249] = Vector3.new(199, 2, 175),
	[250] = Vector3.new(199, 2, 188),
	[251] = Vector3.new(199, 2, 201),
	[252] = Vector3.new(199, 2, 214),
	[253] = Vector3.new(199, 2, 227),
	[254] = Vector3.new(199, 2, 240),
	[255] = Vector3.new(212, 2, 149),
	[256] = Vector3.new(212, 2, 162),
	[257] = Vector3.new(212, 2, 175),
	[258] = Vector3.new(212, 2, 188),
	[259] = Vector3.new(212, 2, 201),
	[260] = Vector3.new(212, 2, 214),
	[261] = Vector3.new(212, 2, 227),
	[262] = Vector3.new(212, 2, 240),
	[263] = Vector3.new(225, 2, 149),
	[264] = Vector3.new(225, 2, 162),
	[265] = Vector3.new(225, 2, 175),
	[266] = Vector3.new(225, 2, 188),
	[267] = Vector3.new(225, 2, 201),
	[268] = Vector3.new(225, 2, 214),
	[269] = Vector3.new(225, 2, 227),
	[270] = Vector3.new(225, 2, 240),
	[271] = Vector3.new(238, 2, 149),
	[272] = Vector3.new(238, 2, 162),
	[273] = Vector3.new(238, 2, 175),
	[274] = Vector3.new(238, 2, 188),
	[275] = Vector3.new(238, 2, 201),
	[276] = Vector3.new(238, 2, 214),
	[277] = Vector3.new(238, 2, 227),
	[278] = Vector3.new(238, 2, 240),
	[279] = Vector3.new(29, 2, 68),
	[280] = Vector3.new(29, 2, 81),
	[281] = Vector3.new(29, 2, 94),
	[282] = Vector3.new(29, 2, 107),
	[283] = Vector3.new(29, 2, 120),
	[284] = Vector3.new(42, 2, 68),
	[285] = Vector3.new(42, 2, 81),
	[286] = Vector3.new(42, 2, 94),
	[287] = Vector3.new(42, 2, 107),
	[288] = Vector3.new(42, 2, 120),
	[289] = Vector3.new(55, 2, 68),
	[290] = Vector3.new(55, 2, 81),
	[291] = Vector3.new(55, 2, 94),
	[292] = Vector3.new(55, 2, 107),
	[293] = Vector3.new(55, 2, 120),
	[294] = Vector3.new(68, 2, 68),
	[295] = Vector3.new(68, 2, 81),
	[296] = Vector3.new(68, 2, 94),
	[297] = Vector3.new(68, 2, 107),
	[298] = Vector3.new(68, 2, 120),
	[299] = Vector3.new(81, 2, 68),
	[300] = Vector3.new(81, 2, 81),
	[301] = Vector3.new(81, 2, 94),
	[302] = Vector3.new(81, 2, 107),
	[303] = Vector3.new(81, 2, 120),
	[304] = Vector3.new(94, 2, 68),
	[305] = Vector3.new(94, 2, 81),
	[306] = Vector3.new(94, 2, 94),
	[307] = Vector3.new(94, 2, 107),
	[308] = Vector3.new(94, 2, 120),
	[309] = Vector3.new(107, 2, 68),
	[310] = Vector3.new(107, 2, 81),
	[311] = Vector3.new(107, 2, 94),
	[312] = Vector3.new(107, 2, 107),
	[313] = Vector3.new(107, 2, 120),
	[314] = Vector3.new(120, 2, 68),
	[315] = Vector3.new(120, 2, 81),
	[316] = Vector3.new(120, 2, 94),
	[317] = Vector3.new(120, 2, 107),
	[318] = Vector3.new(120, 2, 120),
	[319] = Vector3.new(133, 2, 68),
	[320] = Vector3.new(133, 2, 81),
	[321] = Vector3.new(133, 2, 94),
	[322] = Vector3.new(133, 2, 107),
	[323] = Vector3.new(133, 2, 120),
	[324] = Vector3.new(146, 2, 68),
	[325] = Vector3.new(146, 2, 81),
	[326] = Vector3.new(146, 2, 94),
	[327] = Vector3.new(146, 2, 107),
	[328] = Vector3.new(146, 2, 120),
	[329] = Vector3.new(159, 2, 68),
	[330] = Vector3.new(159, 2, 81),
	[331] = Vector3.new(159, 2, 94),
	[332] = Vector3.new(159, 2, 107),
	[333] = Vector3.new(159, 2, 120),
	[334] = Vector3.new(172, 2, 68),
	[335] = Vector3.new(172, 2, 81),
	[336] = Vector3.new(172, 2, 94),
	[337] = Vector3.new(172, 2, 107),
	[338] = Vector3.new(172, 2, 120),
	[339] = Vector3.new(185, 2, 68),
	[340] = Vector3.new(185, 2, 81),
	[341] = Vector3.new(185, 2, 94),
	[342] = Vector3.new(185, 2, 107),
	[343] = Vector3.new(185, 2, 120),
	[344] = Vector3.new(198, 2, 68),
	[345] = Vector3.new(198, 2, 81),
	[346] = Vector3.new(198, 2, 94),
	[347] = Vector3.new(198, 2, 107),
	[348] = Vector3.new(198, 2, 120),
	[349] = Vector3.new(211, 2, 68),
	[350] = Vector3.new(211, 2, 81),
	[351] = Vector3.new(211, 2, 94),
	[352] = Vector3.new(211, 2, 107),
	[353] = Vector3.new(211, 2, 120),
	[354] = Vector3.new(224, 2, 68),
	[355] = Vector3.new(224, 2, 81),
	[356] = Vector3.new(224, 2, 94),
	[357] = Vector3.new(224, 2, 107),
	[358] = Vector3.new(224, 2, 120),
	[359] = Vector3.new(237, 2, 68),
	[360] = Vector3.new(237, 2, 81),
	[361] = Vector3.new(237, 2, 94),
	[362] = Vector3.new(237, 2, 107),
	[363] = Vector3.new(237, 2, 120),
	[364] = Vector3.new(272, 2, 82),
	[365] = Vector3.new(272, 2, 95),
	[366] = Vector3.new(272, 2, 108),
	[367] = Vector3.new(272, 2, 121),
	[368] = Vector3.new(285, 2, 82),
	[369] = Vector3.new(285, 2, 95),
	[370] = Vector3.new(285, 2, 108),
	[371] = Vector3.new(285, 2, 121),
	[372] = Vector3.new(298, 2, 82),
	[373] = Vector3.new(298, 2, 95),
	[374] = Vector3.new(298, 2, 108),
	[375] = Vector3.new(298, 2, 121),
	[376] = Vector3.new(311, 2, 82),
	[377] = Vector3.new(311, 2, 95),
	[378] = Vector3.new(311, 2, 108),
	[379] = Vector3.new(311, 2, 121),
	[380] = Vector3.new(324, 2, 82),
	[381] = Vector3.new(324, 2, 95),
	[382] = Vector3.new(324, 2, 108),
	[383] = Vector3.new(324, 2, 121),
	[384] = Vector3.new(337, 2, 82),
	[385] = Vector3.new(337, 2, 95),
	[386] = Vector3.new(337, 2, 108),
	[387] = Vector3.new(337, 2, 121),
	[388] = Vector3.new(287, 56, 63),
	[389] = Vector3.new(287, 56, 76),
	[390] = Vector3.new(287, 56, 89),
	[391] = Vector3.new(300, 56, 63),
	[392] = Vector3.new(300, 56, 76),
	[393] = Vector3.new(300, 56, 89),
	[394] = Vector3.new(313, 56, 63),
	[395] = Vector3.new(313, 56, 76),
	[396] = Vector3.new(313, 56, 89),
	[397] = Vector3.new(326, 56, 63),
	[398] = Vector3.new(326, 56, 76),
	[399] = Vector3.new(326, 56, 89),
	[400] = Vector3.new(-372, 66, -214),
	[401] = Vector3.new(-372, 66, -201),
	[402] = Vector3.new(-372, 66, -188),
	[403] = Vector3.new(-372, 66, -175),
	[404] = Vector3.new(-372, 66, -162),
	[405] = Vector3.new(-372, 66, -149),
	[406] = Vector3.new(-372, 66, -136),
	[407] = Vector3.new(-372, 66, -123),
	[408] = Vector3.new(-372, 66, -110),
	[409] = Vector3.new(-372, 66, -97),
	[410] = Vector3.new(-372, 66, -84),
	[411] = Vector3.new(-372, 66, -71),
	[412] = Vector3.new(-359, 66, -214),
	[413] = Vector3.new(-359, 66, -201),
	[414] = Vector3.new(-359, 66, -188),
	[415] = Vector3.new(-359, 66, -175),
	[416] = Vector3.new(-359, 66, -162),
	[417] = Vector3.new(-359, 66, -149),
	[418] = Vector3.new(-359, 66, -136),
	[419] = Vector3.new(-359, 66, -123),
	[420] = Vector3.new(-359, 66, -110),
	[421] = Vector3.new(-359, 66, -97),
	[422] = Vector3.new(-359, 66, -84),
	[423] = Vector3.new(-359, 66, -71),
	[424] = Vector3.new(-346, 66, -214),
	[425] = Vector3.new(-346, 66, -201),
	[426] = Vector3.new(-346, 66, -188),
	[427] = Vector3.new(-346, 66, -175),
	[428] = Vector3.new(-346, 66, -162),
	[429] = Vector3.new(-346, 66, -149),
	[430] = Vector3.new(-346, 66, -136),
	[431] = Vector3.new(-346, 66, -123),
	[432] = Vector3.new(-346, 66, -110),
	[433] = Vector3.new(-346, 66, -97),
	[434] = Vector3.new(-346, 66, -84),
	[435] = Vector3.new(-346, 66, -71),
	[436] = Vector3.new(-333, 66, -214),
	[437] = Vector3.new(-333, 66, -201),
	[438] = Vector3.new(-333, 66, -188),
	[439] = Vector3.new(-333, 66, -175),
	[440] = Vector3.new(-333, 66, -162),
	[441] = Vector3.new(-333, 66, -149),
	[442] = Vector3.new(-333, 66, -136),
	[443] = Vector3.new(-333, 66, -123),
	[444] = Vector3.new(-333, 66, -110),
	[445] = Vector3.new(-333, 66, -97),
	[446] = Vector3.new(-333, 66, -84),
	[447] = Vector3.new(-333, 66, -71),
	[448] = Vector3.new(-320, 66, -214),
	[449] = Vector3.new(-320, 66, -201),
	[450] = Vector3.new(-320, 66, -188),
	[451] = Vector3.new(-320, 66, -175),
	[452] = Vector3.new(-320, 66, -162),
	[453] = Vector3.new(-320, 66, -149),
	[454] = Vector3.new(-320, 66, -136),
	[455] = Vector3.new(-320, 66, -123),
	[456] = Vector3.new(-320, 66, -110),
	[457] = Vector3.new(-320, 66, -97),
	[458] = Vector3.new(-320, 66, -84),
	[459] = Vector3.new(-320, 66, -71),
	[460] = Vector3.new(-307, 66, -214),
	[461] = Vector3.new(-307, 66, -201),
	[462] = Vector3.new(-307, 66, -188),
	[463] = Vector3.new(-307, 66, -175),
	[464] = Vector3.new(-307, 66, -162),
	[465] = Vector3.new(-307, 66, -149),
	[466] = Vector3.new(-307, 66, -136),
	[467] = Vector3.new(-307, 66, -123),
	[468] = Vector3.new(-307, 66, -110),
	[469] = Vector3.new(-307, 66, -97),
	[470] = Vector3.new(-307, 66, -84),
	[471] = Vector3.new(-307, 66, -71),
	[472] = Vector3.new(-294, 66, -214),
	[473] = Vector3.new(-294, 66, -201),
	[474] = Vector3.new(-294, 66, -188),
	[475] = Vector3.new(-294, 66, -175),
	[476] = Vector3.new(-294, 66, -162),
	[477] = Vector3.new(-294, 66, -149),
	[478] = Vector3.new(-294, 66, -136),
	[479] = Vector3.new(-294, 66, -123),
	[480] = Vector3.new(-294, 66, -110),
	[481] = Vector3.new(-294, 66, -97),
	[482] = Vector3.new(-294, 66, -84),
	[483] = Vector3.new(-294, 66, -71),
	[484] = Vector3.new(-281, 66, -214),
	[485] = Vector3.new(-281, 66, -201),
	[486] = Vector3.new(-281, 66, -188),
	[487] = Vector3.new(-281, 66, -175),
	[488] = Vector3.new(-281, 66, -162),
	[489] = Vector3.new(-281, 66, -149),
	[490] = Vector3.new(-281, 66, -136),
	[491] = Vector3.new(-281, 66, -123),
	[492] = Vector3.new(-281, 66, -110),
	[493] = Vector3.new(-281, 66, -97),
	[494] = Vector3.new(-281, 66, -84),
	[495] = Vector3.new(-281, 66, -71),
	[496] = Vector3.new(-268, 66, -214),
	[497] = Vector3.new(-268, 66, -201),
	[498] = Vector3.new(-268, 66, -188),
	[499] = Vector3.new(-268, 66, -175),
	[500] = Vector3.new(-268, 66, -162),
	[501] = Vector3.new(-268, 66, -149),
	[502] = Vector3.new(-268, 66, -136),
	[503] = Vector3.new(-268, 66, -123),
	[504] = Vector3.new(-268, 66, -110),
	[505] = Vector3.new(-268, 66, -97),
	[506] = Vector3.new(-268, 66, -84),
	[507] = Vector3.new(-268, 66, -71),
	[509] = Vector3.new(-255, 66, -201),
	[510] = Vector3.new(-255, 66, -188),
	[511] = Vector3.new(-255, 66, -175),
	[512] = Vector3.new(-255, 66, -162),
	[514] = Vector3.new(-255, 66, -136),
	[515] = Vector3.new(-255, 66, -123),
	[516] = Vector3.new(-255, 66, -110),
	[517] = Vector3.new(-255, 66, -97),
	[518] = Vector3.new(-255, 66, -84),
	[519] = Vector3.new(-255, 66, -71),
	[520] = Vector3.new(-242, 66, -214),
	[521] = Vector3.new(-242, 66, -201),
	[522] = Vector3.new(-242, 66, -188),
	[523] = Vector3.new(-242, 66, -175),
	[524] = Vector3.new(-242, 66, -162),
	[525] = Vector3.new(-242, 66, -149),
	[526] = Vector3.new(-242, 66, -136),
	[527] = Vector3.new(-242, 66, -123),
	[528] = Vector3.new(-242, 66, -110),
	[529] = Vector3.new(-242, 66, -97),
	[530] = Vector3.new(-242, 66, -84),
	[531] = Vector3.new(-242, 66, -71),
	[532] = Vector3.new(-229, 66, -214),
	[533] = Vector3.new(-229, 66, -201),
	[534] = Vector3.new(-229, 66, -188),
	[535] = Vector3.new(-229, 66, -175),
	[536] = Vector3.new(-229, 66, -162),
	[537] = Vector3.new(-229, 66, -149),
	[538] = Vector3.new(-229, 66, -136),
	[539] = Vector3.new(-229, 66, -123),
	[540] = Vector3.new(-229, 66, -110),
	[541] = Vector3.new(-229, 66, -97),
	[542] = Vector3.new(-229, 66, -84),
	[543] = Vector3.new(-229, 66, -71),
	[544] = Vector3.new(-216, 66, -214),
	[545] = Vector3.new(-216, 66, -201),
	[546] = Vector3.new(-216, 66, -188),
	[547] = Vector3.new(-216, 66, -175),
	[548] = Vector3.new(-216, 66, -162),
	[549] = Vector3.new(-216, 66, -149),
	[550] = Vector3.new(-216, 66, -136),
	[551] = Vector3.new(-216, 66, -123),
	[552] = Vector3.new(-216, 66, -110),
	[553] = Vector3.new(-216, 66, -97),
	[554] = Vector3.new(-216, 66, -84),
	[555] = Vector3.new(-216, 66, -71),
	[556] = Vector3.new(-203, 66, -214),
	[557] = Vector3.new(-203, 66, -201),
	[558] = Vector3.new(-203, 66, -188),
	[559] = Vector3.new(-203, 66, -175),
	[560] = Vector3.new(-203, 66, -162),
	[561] = Vector3.new(-203, 66, -149),
	[562] = Vector3.new(-203, 66, -136),
	[563] = Vector3.new(-203, 66, -123),
	[564] = Vector3.new(-203, 66, -110),
	[565] = Vector3.new(-203, 66, -97),
	[566] = Vector3.new(-203, 66, -84),
	[568] = Vector3.new(-190, 66, -214),
	[569] = Vector3.new(-190, 66, -201),
	[570] = Vector3.new(-190, 66, -188),
	[571] = Vector3.new(-190, 66, -175),
	[572] = Vector3.new(-190, 66, -162),
	[573] = Vector3.new(-190, 66, -149),
	[574] = Vector3.new(-190, 66, -136),
	[575] = Vector3.new(-190, 66, -123),
	[576] = Vector3.new(-190, 66, -110),
	[577] = Vector3.new(-190, 66, -97),
	[578] = Vector3.new(-190, 66, -84),
	[579] = Vector3.new(-190, 66, -71),
	[580] = Vector3.new(-177, 66, -214),
	[581] = Vector3.new(-177, 66, -201),
	[582] = Vector3.new(-177, 66, -188),
	[583] = Vector3.new(-177, 66, -175),
	[584] = Vector3.new(-177, 66, -162),
	[585] = Vector3.new(-177, 66, -149),
	[586] = Vector3.new(-177, 66, -136),
	[587] = Vector3.new(-177, 66, -123),
	[588] = Vector3.new(-177, 66, -110),
	[589] = Vector3.new(-177, 66, -97),
	[590] = Vector3.new(-177, 66, -84),
	[591] = Vector3.new(-177, 66, -71),
	[592] = Vector3.new(-164, 66, -214),
	[593] = Vector3.new(-164, 66, -201),
	[594] = Vector3.new(-164, 66, -188),
	[595] = Vector3.new(-164, 66, -175),
	[596] = Vector3.new(-164, 66, -162),
	[597] = Vector3.new(-164, 66, -149),
	[598] = Vector3.new(-164, 66, -136),
	[599] = Vector3.new(-164, 66, -123),
	[600] = Vector3.new(-164, 66, -110),
	[601] = Vector3.new(-164, 66, -97),
	[602] = Vector3.new(-164, 66, -84),
	[603] = Vector3.new(-164, 66, -71),
	[604] = Vector3.new(-151, 66, -214),
	[605] = Vector3.new(-151, 66, -201),
	[606] = Vector3.new(-151, 66, -188),
	[607] = Vector3.new(-151, 66, -175),
	[608] = Vector3.new(-151, 66, -162),
	[609] = Vector3.new(-151, 66, -149),
	[610] = Vector3.new(-151, 66, -136),
	[611] = Vector3.new(-151, 66, -123),
	[612] = Vector3.new(-151, 66, -110),
	[613] = Vector3.new(-151, 66, -97),
	[614] = Vector3.new(-151, 66, -84),
	[615] = Vector3.new(-151, 66, -71),
	[616] = Vector3.new(-138, 66, -214),
	[617] = Vector3.new(-138, 66, -201),
	[618] = Vector3.new(-138, 66, -188),
	[619] = Vector3.new(-138, 66, -175),
	[620] = Vector3.new(-138, 66, -162),
	[621] = Vector3.new(-138, 66, -149),
	[622] = Vector3.new(-138, 66, -136),
	[623] = Vector3.new(-138, 66, -123),
	[624] = Vector3.new(-138, 66, -110),
	[625] = Vector3.new(-138, 66, -97),
	[626] = Vector3.new(-138, 66, -84),
	[627] = Vector3.new(-138, 66, -71),
	[628] = Vector3.new(-125, 66, -214),
	[629] = Vector3.new(-125, 66, -201),
	[630] = Vector3.new(-125, 66, -188),
	[631] = Vector3.new(-125, 66, -175),
	[632] = Vector3.new(-125, 66, -162),
	[633] = Vector3.new(-125, 66, -149),
	[634] = Vector3.new(-125, 66, -136),
	[635] = Vector3.new(-125, 66, -123),
	[637] = Vector3.new(-125, 66, -97),
	[638] = Vector3.new(-125, 66, -84),
	[640] = Vector3.new(108, 31, 137),
	[641] = Vector3.new(108, 31, 150),
	[642] = Vector3.new(108, 31, 163),
	[643] = Vector3.new(108, 31, 176),
	[644] = Vector3.new(108, 31, 189),
	[645] = Vector3.new(108, 31, 202),
	[646] = Vector3.new(108, 31, 215),
	[647] = Vector3.new(108, 31, 228),
	[648] = Vector3.new(108, 31, 241),
	[649] = Vector3.new(108, 31, 254),
	[650] = Vector3.new(121, 31, 137),
	[651] = Vector3.new(121, 31, 150),
	[652] = Vector3.new(121, 31, 163),
	[653] = Vector3.new(121, 31, 176),
	[654] = Vector3.new(121, 31, 189),
	[655] = Vector3.new(121, 31, 202),
	[656] = Vector3.new(121, 31, 215),
	[657] = Vector3.new(121, 31, 228),
	[658] = Vector3.new(121, 31, 241),
	[659] = Vector3.new(121, 31, 254),
	[660] = Vector3.new(134, 31, 137),
	[661] = Vector3.new(134, 31, 150),
	[662] = Vector3.new(134, 31, 163),
	[663] = Vector3.new(134, 31, 176),
	[664] = Vector3.new(134, 31, 189),
	[665] = Vector3.new(134, 31, 202),
	[666] = Vector3.new(134, 31, 215),
	[667] = Vector3.new(134, 31, 228),
	[668] = Vector3.new(134, 31, 241),
	[669] = Vector3.new(134, 31, 254),
	[670] = Vector3.new(147, 31, 137),
	[671] = Vector3.new(147, 31, 150),
	[672] = Vector3.new(147, 31, 163),
	[673] = Vector3.new(147, 31, 176),
	[674] = Vector3.new(147, 31, 189),
	[675] = Vector3.new(147, 31, 202),
	[676] = Vector3.new(147, 31, 215),
	[677] = Vector3.new(147, 31, 228),
	[678] = Vector3.new(147, 31, 241),
	[679] = Vector3.new(147, 31, 254),
	[680] = Vector3.new(160, 31, 137),
	[681] = Vector3.new(160, 31, 150),
	[682] = Vector3.new(160, 31, 163),
	[683] = Vector3.new(160, 31, 176),
	[684] = Vector3.new(160, 31, 189),
	[685] = Vector3.new(160, 31, 202),
	[686] = Vector3.new(160, 31, 215),
	[687] = Vector3.new(160, 31, 228),
	[688] = Vector3.new(160, 31, 241),
	[689] = Vector3.new(160, 31, 254),
	[690] = Vector3.new(173, 31, 137),
	[691] = Vector3.new(173, 31, 150),
	[692] = Vector3.new(173, 31, 163),
	[693] = Vector3.new(173, 31, 176),
	[694] = Vector3.new(173, 31, 189),
	[695] = Vector3.new(173, 31, 202),
	[696] = Vector3.new(173, 31, 215),
	[697] = Vector3.new(173, 31, 228),
	[698] = Vector3.new(173, 31, 241),
	[699] = Vector3.new(173, 31, 254),
	[700] = Vector3.new(186, 31, 137),
	[701] = Vector3.new(186, 31, 150),
	[702] = Vector3.new(186, 31, 163),
	[703] = Vector3.new(186, 31, 176),
	[704] = Vector3.new(186, 31, 189),
	[705] = Vector3.new(186, 31, 202),
	[706] = Vector3.new(186, 31, 215),
	[707] = Vector3.new(186, 31, 228),
	[708] = Vector3.new(186, 31, 241),
	[709] = Vector3.new(186, 31, 254),
	[710] = Vector3.new(199, 31, 137),
	[711] = Vector3.new(199, 31, 150),
	[712] = Vector3.new(199, 31, 163),
	[713] = Vector3.new(199, 31, 176),
	[714] = Vector3.new(199, 31, 189),
	[715] = Vector3.new(199, 31, 202),
	[716] = Vector3.new(199, 31, 215),
	[717] = Vector3.new(199, 31, 228),
	[718] = Vector3.new(199, 31, 241),
	[719] = Vector3.new(199, 31, 254),
	[720] = Vector3.new(212, 31, 137),
	[721] = Vector3.new(212, 31, 150),
	[722] = Vector3.new(212, 31, 163),
	[723] = Vector3.new(212, 31, 176),
	[724] = Vector3.new(212, 31, 189),
	[725] = Vector3.new(212, 31, 202),
	[726] = Vector3.new(212, 31, 215),
	[727] = Vector3.new(212, 31, 228),
	[728] = Vector3.new(212, 31, 241),
	[729] = Vector3.new(212, 31, 254),
	[730] = Vector3.new(225, 31, 137),
	[731] = Vector3.new(225, 31, 150),
	[732] = Vector3.new(225, 31, 163),
	[733] = Vector3.new(225, 31, 176),
	[734] = Vector3.new(225, 31, 189),
	[735] = Vector3.new(225, 31, 202),
	[736] = Vector3.new(225, 31, 215),
	[737] = Vector3.new(225, 31, 228),
	[738] = Vector3.new(225, 31, 241),
	[740] = Vector3.new(238, 31, 137),
	[741] = Vector3.new(238, 31, 150),
	[742] = Vector3.new(238, 31, 163),
	[743] = Vector3.new(238, 31, 176),
	[744] = Vector3.new(238, 31, 189),
	[745] = Vector3.new(238, 31, 202),
	[746] = Vector3.new(238, 31, 215),
	[747] = Vector3.new(238, 31, 228),
	[748] = Vector3.new(238, 31, 241),
	[750] = Vector3.new(251, 31, 137),
	[751] = Vector3.new(251, 31, 150),
	[752] = Vector3.new(251, 31, 163),
	[753] = Vector3.new(251, 31, 176),
	[754] = Vector3.new(251, 31, 189),
	[755] = Vector3.new(251, 31, 202),
	[756] = Vector3.new(251, 31, 215),
	[757] = Vector3.new(251, 31, 228),
	[758] = Vector3.new(251, 31, 241),
	[760] = Vector3.new(272, 31, 159),
	[761] = Vector3.new(272, 31, 172),
	[762] = Vector3.new(285, 31, 159),
	[763] = Vector3.new(285, 31, 172),
	[764] = Vector3.new(298, 31, 159),
	[765] = Vector3.new(298, 31, 172),
	[766] = Vector3.new(311, 31, 159),
	[767] = Vector3.new(311, 31, 172),
	[768] = Vector3.new(324, 31, 159),
	[769] = Vector3.new(324, 31, 172),
	[770] = Vector3.new(337, 31, 159),
	[771] = Vector3.new(337, 31, 172),
	[772] = Vector3.new(350, 31, 159),
	[773] = Vector3.new(350, 31, 172),
	[774] = Vector3.new(363, 31, 159),
	[775] = Vector3.new(363, 31, 172),
	[776] = Vector3.new(291, 49, 185),
	[777] = Vector3.new(291, 49, 198),
	[778] = Vector3.new(304, 49, 185),
	[779] = Vector3.new(304, 49, 198),
	[780] = Vector3.new(317, 49, 185),
	[781] = Vector3.new(317, 49, 198),
	[782] = Vector3.new(330, 49, 185),
	[783] = Vector3.new(330, 49, 198),
	[786] = Vector3.new(300, 59, 209),
	[787] = Vector3.new(300, 59, 222),
	[788] = Vector3.new(313, 59, 209),
	[789] = Vector3.new(313, 59, 222),
	[790] = Vector3.new(326, 59, 209),
	[791] = Vector3.new(326, 59, 222),
	[792] = Vector3.new(339, 59, 209),
	[793] = Vector3.new(339, 59, 222),
	[794] = Vector3.new(308, 71, 228),
	[795] = Vector3.new(308, 71, 241),
	[796] = Vector3.new(308, 71, 254),
	[797] = Vector3.new(321, 71, 228),
	[798] = Vector3.new(321, 71, 241),
	[799] = Vector3.new(321, 71, 254),
	[800] = Vector3.new(334, 71, 228),
	[802] = Vector3.new(334, 71, 254),
	[803] = Vector3.new(347, 71, 228),
	[804] = Vector3.new(347, 71, 241),
	[805] = Vector3.new(347, 71, 254),
	[806] = Vector3.new(-310, 69, 430),
	[807] = Vector3.new(-310, 69, 443),
	[808] = Vector3.new(-310, 69, 456),
	[809] = Vector3.new(-310, 69, 469),
	[810] = Vector3.new(-310, 69, 482),
	[811] = Vector3.new(-310, 69, 495),
	[812] = Vector3.new(-310, 69, 508),
	[813] = Vector3.new(-297, 69, 430),
	[814] = Vector3.new(-297, 69, 443),
	[815] = Vector3.new(-297, 69, 456),
	[816] = Vector3.new(-297, 69, 469),
	[817] = Vector3.new(-297, 69, 482),
	[818] = Vector3.new(-297, 69, 495),
	[819] = Vector3.new(-297, 69, 508),
	[820] = Vector3.new(-284, 69, 430),
	[821] = Vector3.new(-284, 69, 443),
	[822] = Vector3.new(-284, 69, 456),
	[823] = Vector3.new(-284, 69, 469),
	[824] = Vector3.new(-284, 69, 482),
	[825] = Vector3.new(-284, 69, 495),
	[826] = Vector3.new(-284, 69, 508),
	[827] = Vector3.new(-271, 69, 430),
	[828] = Vector3.new(-271, 69, 443),
	[829] = Vector3.new(-271, 69, 456),
	[830] = Vector3.new(-271, 69, 469),
	[831] = Vector3.new(-271, 69, 482),
	[832] = Vector3.new(-271, 69, 495),
	[833] = Vector3.new(-271, 69, 508),
	[834] = Vector3.new(-258, 69, 430),
	[835] = Vector3.new(-258, 69, 443),
	[836] = Vector3.new(-258, 69, 456),
	[837] = Vector3.new(-258, 69, 469),
	[838] = Vector3.new(-258, 69, 482),
	[839] = Vector3.new(-258, 69, 495),
	[840] = Vector3.new(-258, 69, 508),
	[841] = Vector3.new(-245, 69, 430),
	[842] = Vector3.new(-245, 69, 443),
	[843] = Vector3.new(-245, 69, 456),
	[844] = Vector3.new(-245, 69, 469),
	[845] = Vector3.new(-245, 69, 482),
	[846] = Vector3.new(-245, 69, 495),
	[847] = Vector3.new(-245, 69, 508),
	[848] = Vector3.new(-232, 69, 430),
	[849] = Vector3.new(-232, 69, 443),
	[850] = Vector3.new(-232, 69, 456),
	[851] = Vector3.new(-232, 69, 469),
	[852] = Vector3.new(-232, 69, 482),
	[853] = Vector3.new(-232, 69, 495),
	[854] = Vector3.new(-232, 69, 508),
	[855] = Vector3.new(-219, 69, 430),
	[856] = Vector3.new(-219, 69, 443),
	[857] = Vector3.new(-219, 69, 456),
	[858] = Vector3.new(-219, 69, 469),
	[859] = Vector3.new(-219, 69, 482),
	[860] = Vector3.new(-219, 69, 495),
	[861] = Vector3.new(-219, 69, 508),
	[862] = Vector3.new(-206, 69, 430),
	[863] = Vector3.new(-206, 69, 443),
	[864] = Vector3.new(-206, 69, 456),
	[865] = Vector3.new(-206, 69, 469),
	[866] = Vector3.new(-206, 69, 482),
	[867] = Vector3.new(-206, 69, 495),
	[868] = Vector3.new(-206, 69, 508),
	[869] = Vector3.new(-118, 2, 214),
	[870] = Vector3.new(-118, 2, 227),
	[871] = Vector3.new(-118, 2, 240),
	[872] = Vector3.new(-118, 2, 253),
	[873] = Vector3.new(-105, 2, 214),
	[874] = Vector3.new(-105, 2, 227),
	[875] = Vector3.new(-105, 2, 240),
	[876] = Vector3.new(-105, 2, 253),
	[877] = Vector3.new(-92, 2, 214),
	[878] = Vector3.new(-92, 2, 227),
	[879] = Vector3.new(-92, 2, 240),
	[880] = Vector3.new(-92, 2, 253),
	[881] = Vector3.new(-79, 2, 214),
	[882] = Vector3.new(-79, 2, 227),
	[883] = Vector3.new(-79, 2, 240),
	[884] = Vector3.new(-79, 2, 253),
	[885] = Vector3.new(-66, 2, 214),
	[886] = Vector3.new(-66, 2, 227),
	[887] = Vector3.new(-66, 2, 240),
	[888] = Vector3.new(-66, 2, 253),
	[889] = Vector3.new(-53, 2, 214),
	[890] = Vector3.new(-53, 2, 227),
	[891] = Vector3.new(-53, 2, 240),
	[892] = Vector3.new(-53, 2, 253),
	[893] = Vector3.new(-40, 2, 214),
	[894] = Vector3.new(-40, 2, 227),
	[895] = Vector3.new(-40, 2, 240),
	[896] = Vector3.new(-40, 2, 253),
	[897] = Vector3.new(-27, 2, 214),
	[898] = Vector3.new(-27, 2, 227),
	[899] = Vector3.new(-27, 2, 240),
	[900] = Vector3.new(-27, 2, 253),
	[901] = Vector3.new(-14, 2, 214),
	[902] = Vector3.new(-14, 2, 227),
	[903] = Vector3.new(-14, 2, 240),
	[904] = Vector3.new(-14, 2, 253),
	[905] = Vector3.new(-1, 2, 214),
	[906] = Vector3.new(-1, 2, 227),
	[907] = Vector3.new(-1, 2, 240),
	[908] = Vector3.new(-1, 2, 253),
	[909] = Vector3.new(12, 2, 214),
	[910] = Vector3.new(12, 2, 227),
	[911] = Vector3.new(12, 2, 240),
	[912] = Vector3.new(12, 2, 253),
	[913] = Vector3.new(25, 2, 214),
	[914] = Vector3.new(25, 2, 227),
	[915] = Vector3.new(25, 2, 240),
	[916] = Vector3.new(25, 2, 253),
	[917] = Vector3.new(38, 2, 214),
	[918] = Vector3.new(38, 2, 227),
	[919] = Vector3.new(38, 2, 240),
	[920] = Vector3.new(38, 2, 253),
	[921] = Vector3.new(51, 2, 214),
	[922] = Vector3.new(51, 2, 227),
	[923] = Vector3.new(51, 2, 240),
	[924] = Vector3.new(51, 2, 253),
	[925] = Vector3.new(20, 174, -241),
	[929] = Vector3.new(20, 174, -189),
	[930] = Vector3.new(20, 174, -176),
	[931] = Vector3.new(20, 174, -163),
	[932] = Vector3.new(20, 174, -150),
	[933] = Vector3.new(20, 174, -137),
	[934] = Vector3.new(20, 174, -124),
	[935] = Vector3.new(20, 174, -111),
	[936] = Vector3.new(33, 174, -241),
	[937] = Vector3.new(33, 174, -228),
	[938] = Vector3.new(33, 174, -215),
	[939] = Vector3.new(33, 174, -202),
	[940] = Vector3.new(33, 174, -189),
	[941] = Vector3.new(33, 174, -176),
	[942] = Vector3.new(33, 174, -163),
	[943] = Vector3.new(33, 174, -150),
	[944] = Vector3.new(33, 174, -137),
	[945] = Vector3.new(33, 174, -124),
	[946] = Vector3.new(33, 174, -111),
	[947] = Vector3.new(46, 174, -241),
	[948] = Vector3.new(46, 174, -228),
	[949] = Vector3.new(46, 174, -215),
	[950] = Vector3.new(46, 174, -202),
	[951] = Vector3.new(46, 174, -189),
	[952] = Vector3.new(46, 174, -176),
	[953] = Vector3.new(46, 174, -163),
	[954] = Vector3.new(46, 174, -150),
	[955] = Vector3.new(46, 174, -137),
	[956] = Vector3.new(46, 174, -124),
	[957] = Vector3.new(46, 174, -111),
	[958] = Vector3.new(59, 174, -241),
	[959] = Vector3.new(59, 174, -228),
	[960] = Vector3.new(59, 174, -215),
	[961] = Vector3.new(59, 174, -202),
	[962] = Vector3.new(59, 174, -189),
	[963] = Vector3.new(59, 174, -176),
	[964] = Vector3.new(59, 174, -163),
	[965] = Vector3.new(59, 174, -150),
	[966] = Vector3.new(59, 174, -137),
	[967] = Vector3.new(59, 174, -124),
	[968] = Vector3.new(59, 174, -111),
	[969] = Vector3.new(72, 174, -241),
	[970] = Vector3.new(72, 174, -228),
	[971] = Vector3.new(72, 174, -215),
	[972] = Vector3.new(72, 174, -202),
	[973] = Vector3.new(72, 174, -189),
	[974] = Vector3.new(72, 174, -176),
	[975] = Vector3.new(72, 174, -163),
	[976] = Vector3.new(72, 174, -150),
	[977] = Vector3.new(72, 174, -137),
	[978] = Vector3.new(72, 174, -124),
	[979] = Vector3.new(72, 174, -111),
	[980] = Vector3.new(85, 174, -241),
	[981] = Vector3.new(85, 174, -228),
	[982] = Vector3.new(85, 174, -215),
	[983] = Vector3.new(85, 174, -202),
	[984] = Vector3.new(85, 174, -189),
	[985] = Vector3.new(85, 174, -176),
	[986] = Vector3.new(85, 174, -163),
	[987] = Vector3.new(85, 174, -150),
	[988] = Vector3.new(85, 174, -137),
	[989] = Vector3.new(85, 174, -124),
	[990] = Vector3.new(85, 174, -111),
	[991] = Vector3.new(98, 174, -241),
	[992] = Vector3.new(98, 174, -228),
	[993] = Vector3.new(98, 174, -215),
	[994] = Vector3.new(98, 174, -202),
	[995] = Vector3.new(98, 174, -189),
	[996] = Vector3.new(98, 174, -176),
	[997] = Vector3.new(98, 174, -163),
	[998] = Vector3.new(98, 174, -150),
	[999] = Vector3.new(98, 174, -137),
	[1000] = Vector3.new(98, 174, -124),
	[1001] = Vector3.new(98, 174, -111),
	[1003] = Vector3.new(111, 174, -228),
	[1004] = Vector3.new(111, 174, -215),
	[1005] = Vector3.new(111, 174, -202),
	[1006] = Vector3.new(111, 174, -189),
	[1007] = Vector3.new(111, 174, -176),
	[1008] = Vector3.new(111, 174, -163),
	[1009] = Vector3.new(111, 174, -150),
	[1010] = Vector3.new(111, 174, -137),
	[1011] = Vector3.new(111, 174, -124),
	[1012] = Vector3.new(111, 174, -111),
	[1015] = Vector3.new(124, 174, -215),
	[1016] = Vector3.new(124, 174, -202),
	[1017] = Vector3.new(124, 174, -189),
	[1018] = Vector3.new(124, 174, -176),
	[1019] = Vector3.new(124, 174, -163),
	[1020] = Vector3.new(124, 174, -150),
	[1021] = Vector3.new(124, 174, -137),
	[1022] = Vector3.new(124, 174, -124),
	[1023] = Vector3.new(124, 174, -111),
	[1027] = Vector3.new(-44, 174, -129),
	[1028] = Vector3.new(-44, 174, -116),
	[1029] = Vector3.new(-44, 174, -103),
	[1030] = Vector3.new(-31, 174, -168),
	[1031] = Vector3.new(-31, 174, -155),
	[1032] = Vector3.new(-31, 174, -142),
	[1033] = Vector3.new(-31, 174, -129),
	[1034] = Vector3.new(-31, 174, -116),
	[1035] = Vector3.new(-31, 174, -103),
	[1036] = Vector3.new(-18, 174, -168),
	[1037] = Vector3.new(-18, 174, -155),
	[1038] = Vector3.new(-18, 174, -142),
	[1039] = Vector3.new(-18, 174, -129),
	[1040] = Vector3.new(-18, 174, -116),
	[1041] = Vector3.new(-18, 174, -103),
	[1048] = Vector3.new(-50, 230, -591),
	[1049] = Vector3.new(-50, 230, -578),
	[1050] = Vector3.new(-50, 230, -565),
	[1051] = Vector3.new(-50, 230, -552),
	[1052] = Vector3.new(-50, 230, -539),
	[1053] = Vector3.new(-50, 230, -526),
	[1054] = Vector3.new(-50, 230, -513),
	[1055] = Vector3.new(-50, 230, -500),
	[1056] = Vector3.new(-50, 230, -487),
	[1057] = Vector3.new(-50, 230, -474),
	[1058] = Vector3.new(-50, 230, -461),
	[1059] = Vector3.new(-37, 230, -591),
	[1060] = Vector3.new(-37, 230, -578),
	[1061] = Vector3.new(-37, 230, -565),
	[1062] = Vector3.new(-37, 230, -552),
	[1063] = Vector3.new(-37, 230, -539),
	[1064] = Vector3.new(-37, 230, -526),
	[1065] = Vector3.new(-37, 230, -513),
	[1066] = Vector3.new(-37, 230, -500),
	[1067] = Vector3.new(-37, 230, -487),
	[1068] = Vector3.new(-37, 230, -474),
	[1069] = Vector3.new(-37, 230, -461),
	[1070] = Vector3.new(-24, 230, -591),
	[1071] = Vector3.new(-24, 230, -578),
	[1072] = Vector3.new(-24, 230, -565),
	[1073] = Vector3.new(-24, 230, -552),
	[1074] = Vector3.new(-24, 230, -539),
	[1075] = Vector3.new(-24, 230, -526),
	[1076] = Vector3.new(-24, 230, -513),
	[1077] = Vector3.new(-24, 230, -500),
	[1078] = Vector3.new(-24, 230, -487),
	[1079] = Vector3.new(-24, 230, -474),
	[1080] = Vector3.new(-24, 230, -461),
	[1081] = Vector3.new(-11, 230, -591),
	[1082] = Vector3.new(-11, 230, -578),
	[1083] = Vector3.new(-11, 230, -565),
	[1084] = Vector3.new(-11, 230, -552),
	[1085] = Vector3.new(-11, 230, -539),
	[1086] = Vector3.new(-11, 230, -526),
	[1087] = Vector3.new(-11, 230, -513),
	[1088] = Vector3.new(-11, 230, -500),
	[1089] = Vector3.new(-11, 230, -487),
	[1090] = Vector3.new(-11, 230, -474),
	[1091] = Vector3.new(-11, 230, -461),
	[1092] = Vector3.new(2, 230, -591),
	[1093] = Vector3.new(2, 230, -578),
	[1094] = Vector3.new(2, 230, -565),
	[1095] = Vector3.new(2, 230, -552),
	[1096] = Vector3.new(2, 230, -539),
	[1097] = Vector3.new(2, 230, -526),
	[1098] = Vector3.new(2, 230, -513),
	[1099] = Vector3.new(2, 230, -500),
	[1100] = Vector3.new(2, 230, -487),
	[1101] = Vector3.new(2, 230, -474),
	[1102] = Vector3.new(2, 230, -461),
	[1110] = Vector3.new(15, 230, -500),
	[1111] = Vector3.new(15, 230, -487),
	[1112] = Vector3.new(15, 230, -474),
	[1113] = Vector3.new(15, 230, -461),
	[1121] = Vector3.new(28, 230, -500),
	[1122] = Vector3.new(28, 230, -487),
	[1123] = Vector3.new(28, 230, -474),
	[1124] = Vector3.new(28, 230, -461),
	[1132] = Vector3.new(41, 230, -500),
	[1133] = Vector3.new(41, 230, -487),
	[1134] = Vector3.new(41, 230, -474),
	[1135] = Vector3.new(41, 230, -461),
	[1143] = Vector3.new(54, 230, -500),
	[1144] = Vector3.new(54, 230, -487),
	[1145] = Vector3.new(54, 230, -474),
	[1146] = Vector3.new(54, 230, -461),
	[1147] = Vector3.new(67, 230, -591),
	[1148] = Vector3.new(67, 230, -578),
	[1149] = Vector3.new(67, 230, -565),
	[1150] = Vector3.new(67, 230, -552),
	[1151] = Vector3.new(67, 230, -539),
	[1152] = Vector3.new(67, 230, -526),
	[1153] = Vector3.new(67, 230, -513),
	[1154] = Vector3.new(67, 230, -500),
	[1155] = Vector3.new(67, 230, -487),
	[1156] = Vector3.new(67, 230, -474),
	[1157] = Vector3.new(67, 230, -461),
	[1158] = Vector3.new(80, 230, -591),
	[1159] = Vector3.new(80, 230, -578),
	[1160] = Vector3.new(80, 230, -565),
	[1161] = Vector3.new(80, 230, -552),
	[1162] = Vector3.new(80, 230, -539),
	[1163] = Vector3.new(80, 230, -526),
	[1164] = Vector3.new(80, 230, -513),
	[1165] = Vector3.new(80, 230, -500),
	[1166] = Vector3.new(80, 230, -487),
	[1167] = Vector3.new(80, 230, -474),
	[1168] = Vector3.new(80, 230, -461),
	[1169] = Vector3.new(93, 230, -591),
	[1170] = Vector3.new(93, 230, -578),
	[1171] = Vector3.new(93, 230, -565),
	[1172] = Vector3.new(93, 230, -552),
	[1173] = Vector3.new(93, 230, -539),
	[1174] = Vector3.new(93, 230, -526),
	[1175] = Vector3.new(93, 230, -513),
	[1176] = Vector3.new(93, 230, -500),
	[1177] = Vector3.new(93, 230, -487),
	[1178] = Vector3.new(93, 230, -474),
	[1179] = Vector3.new(93, 230, -461),
	[1180] = Vector3.new(106, 230, -591),
	[1181] = Vector3.new(106, 230, -578),
	[1182] = Vector3.new(106, 230, -565),
	[1183] = Vector3.new(106, 230, -552),
	[1184] = Vector3.new(106, 230, -539),
	[1185] = Vector3.new(106, 230, -526),
	[1186] = Vector3.new(106, 230, -513),
	[1187] = Vector3.new(106, 230, -500),
	[1188] = Vector3.new(106, 230, -487),
	[1189] = Vector3.new(106, 230, -474),
	[1190] = Vector3.new(106, 230, -461),
	[1191] = Vector3.new(119, 230, -591),
	[1192] = Vector3.new(119, 230, -578),
	[1193] = Vector3.new(119, 230, -565),
	[1194] = Vector3.new(119, 230, -552),
	[1195] = Vector3.new(119, 230, -539),
	[1196] = Vector3.new(119, 230, -526),
	[1197] = Vector3.new(119, 230, -513),
	[1198] = Vector3.new(119, 230, -500),
	[1199] = Vector3.new(119, 230, -487),
	[1200] = Vector3.new(119, 230, -474),
	[1201] = Vector3.new(119, 230, -461),
	[1202] = Vector3.new(-157, 1, 71),
	[1203] = Vector3.new(-157, 1, 84),
	[1204] = Vector3.new(-157, 1, 97),
	[1205] = Vector3.new(-157, 1, 110),
	[1206] = Vector3.new(-157, 1, 123),
	[1207] = Vector3.new(-157, 1, 136),
	[1208] = Vector3.new(-157, 1, 149),
	[1209] = Vector3.new(-157, 1, 162),
	[1210] = Vector3.new(-157, 1, 175),
	[1211] = Vector3.new(-157, 1, 188),
	[1213] = Vector3.new(-144, 1, 71),
	[1214] = Vector3.new(-144, 1, 84),
	[1215] = Vector3.new(-144, 1, 97),
	[1216] = Vector3.new(-144, 1, 110),
	[1217] = Vector3.new(-144, 1, 123),
	[1218] = Vector3.new(-144, 1, 136),
	[1219] = Vector3.new(-144, 1, 149),
	[1220] = Vector3.new(-144, 1, 162),
	[1221] = Vector3.new(-144, 1, 175),
	[1222] = Vector3.new(-144, 1, 188),
	[1223] = Vector3.new(-144, 1, 201),
	[1224] = Vector3.new(-131, 1, 71),
	[1225] = Vector3.new(-131, 1, 84),
	[1226] = Vector3.new(-131, 1, 97),
	[1227] = Vector3.new(-131, 1, 110),
	[1228] = Vector3.new(-131, 1, 123),
	[1231] = Vector3.new(-131, 1, 162),
	[1232] = Vector3.new(-131, 1, 175),
	[1233] = Vector3.new(-131, 1, 188),
	[1234] = Vector3.new(-131, 1, 201),
	[1235] = Vector3.new(-118, 1, 71),
	[1236] = Vector3.new(-118, 1, 84),
	[1237] = Vector3.new(-118, 1, 97),
	[1238] = Vector3.new(-118, 1, 110),
	[1239] = Vector3.new(-118, 1, 123),
	[1240] = Vector3.new(-118, 1, 136),
	[1241] = Vector3.new(-118, 1, 149),
	[1242] = Vector3.new(-118, 1, 162),
	[1243] = Vector3.new(-118, 1, 175),
	[1244] = Vector3.new(-118, 1, 188),
	[1245] = Vector3.new(-118, 1, 201),
	[1246] = Vector3.new(-105, 1, 71),
	[1247] = Vector3.new(-105, 1, 84),
	[1248] = Vector3.new(-105, 1, 97),
	[1249] = Vector3.new(-105, 1, 110),
	[1250] = Vector3.new(-105, 1, 123),
	[1251] = Vector3.new(-105, 1, 136),
	[1252] = Vector3.new(-105, 1, 149),
	[1253] = Vector3.new(-105, 1, 162),
	[1254] = Vector3.new(-105, 1, 175),
	[1255] = Vector3.new(-105, 1, 188),
	[1256] = Vector3.new(-105, 1, 201),
	[1257] = Vector3.new(-92, 1, 71),
	[1258] = Vector3.new(-92, 1, 84),
	[1259] = Vector3.new(-92, 1, 97),
	[1260] = Vector3.new(-92, 1, 110),
	[1261] = Vector3.new(-92, 1, 123),
	[1262] = Vector3.new(-92, 1, 136),
	[1263] = Vector3.new(-92, 1, 149),
	[1264] = Vector3.new(-92, 1, 162),
	[1265] = Vector3.new(-92, 1, 175),
	[1266] = Vector3.new(-92, 1, 188),
	[1267] = Vector3.new(-92, 1, 201),
	[1268] = Vector3.new(-79, 1, 71),
	[1269] = Vector3.new(-79, 1, 84),
	[1270] = Vector3.new(-79, 1, 97),
	[1271] = Vector3.new(-79, 1, 110),
	[1272] = Vector3.new(-79, 1, 123),
	[1273] = Vector3.new(-79, 1, 136),
	[1274] = Vector3.new(-79, 1, 149),
	[1275] = Vector3.new(-79, 1, 162),
	[1276] = Vector3.new(-79, 1, 175),
	[1277] = Vector3.new(-79, 1, 188),
	[1278] = Vector3.new(-79, 1, 201),
	[1279] = Vector3.new(-66, 1, 71),
	[1280] = Vector3.new(-66, 1, 84),
	[1281] = Vector3.new(-66, 1, 97),
	[1282] = Vector3.new(-66, 1, 110),
	[1283] = Vector3.new(-66, 1, 123),
	[1284] = Vector3.new(-66, 1, 136),
	[1285] = Vector3.new(-66, 1, 149),
	[1286] = Vector3.new(-66, 1, 162),
	[1287] = Vector3.new(-66, 1, 175),
	[1288] = Vector3.new(-66, 1, 188),
	[1289] = Vector3.new(-66, 1, 201),
	[1290] = Vector3.new(-53, 1, 71),
	[1291] = Vector3.new(-53, 1, 84),
	[1292] = Vector3.new(-53, 1, 97),
	[1294] = Vector3.new(-53, 1, 123),
	[1295] = Vector3.new(-53, 1, 136),
	[1296] = Vector3.new(-53, 1, 149),
	[1297] = Vector3.new(-53, 1, 162),
	[1298] = Vector3.new(-53, 1, 175),
	[1299] = Vector3.new(-53, 1, 188),
	[1300] = Vector3.new(-53, 1, 201),
	[1301] = Vector3.new(-40, 1, 71),
	[1302] = Vector3.new(-40, 1, 84),
	[1303] = Vector3.new(-40, 1, 97),
	[1304] = Vector3.new(-40, 1, 110),
	[1305] = Vector3.new(-40, 1, 123),
	[1306] = Vector3.new(-40, 1, 136),
	[1307] = Vector3.new(-40, 1, 149),
	[1308] = Vector3.new(-40, 1, 162),
	[1309] = Vector3.new(-40, 1, 175),
	[1310] = Vector3.new(-40, 1, 188),
	[1311] = Vector3.new(-40, 1, 201),
	[1312] = Vector3.new(-27, 1, 71),
	[1313] = Vector3.new(-27, 1, 84),
	[1314] = Vector3.new(-27, 1, 97),
	[1315] = Vector3.new(-27, 1, 110),
	[1316] = Vector3.new(-27, 1, 123),
	[1317] = Vector3.new(-27, 1, 136),
	[1318] = Vector3.new(-27, 1, 149),
	[1319] = Vector3.new(-27, 1, 162),
	[1320] = Vector3.new(-27, 1, 175),
	[1321] = Vector3.new(-27, 1, 188),
	[1322] = Vector3.new(-27, 1, 201),
	[1323] = Vector3.new(-535, 121, 470),
	[1324] = Vector3.new(-535, 121, 483),
	[1325] = Vector3.new(-535, 121, 496),
	[1326] = Vector3.new(-535, 121, 509),
	[1327] = Vector3.new(-535, 121, 522),
	[1328] = Vector3.new(-535, 121, 535),
	[1329] = Vector3.new(-535, 121, 548),
	[1330] = Vector3.new(-535, 121, 561),
	[1331] = Vector3.new(-535, 121, 574),
	[1332] = Vector3.new(-535, 121, 587),
	[1333] = Vector3.new(-535, 121, 600),
	[1334] = Vector3.new(-522, 121, 470),
	[1335] = Vector3.new(-522, 121, 483),
	[1336] = Vector3.new(-522, 121, 496),
	[1337] = Vector3.new(-522, 121, 509),
	[1338] = Vector3.new(-522, 121, 522),
	[1339] = Vector3.new(-522, 121, 535),
	[1340] = Vector3.new(-522, 121, 548),
	[1341] = Vector3.new(-522, 121, 561),
	[1342] = Vector3.new(-522, 121, 574),
	[1343] = Vector3.new(-522, 121, 587),
	[1344] = Vector3.new(-522, 121, 600),
	[1345] = Vector3.new(-509, 121, 470),
	[1346] = Vector3.new(-509, 121, 483),
	[1347] = Vector3.new(-509, 121, 496),
	[1348] = Vector3.new(-509, 121, 509),
	[1349] = Vector3.new(-509, 121, 522),
	[1350] = Vector3.new(-509, 121, 535),
	[1351] = Vector3.new(-509, 121, 548),
	[1352] = Vector3.new(-509, 121, 561),
	[1353] = Vector3.new(-509, 121, 574),
	[1354] = Vector3.new(-509, 121, 587),
	[1355] = Vector3.new(-509, 121, 600),
	[1356] = Vector3.new(-496, 121, 470),
	[1357] = Vector3.new(-496, 121, 483),
	[1358] = Vector3.new(-496, 121, 496),
	[1359] = Vector3.new(-496, 121, 509),
	[1360] = Vector3.new(-496, 121, 522),
	[1361] = Vector3.new(-496, 121, 535),
	[1362] = Vector3.new(-496, 121, 548),
	[1363] = Vector3.new(-496, 121, 561),
	[1364] = Vector3.new(-496, 121, 574),
	[1365] = Vector3.new(-496, 121, 587),
	[1366] = Vector3.new(-496, 121, 600),
	[1367] = Vector3.new(-483, 121, 470),
	[1368] = Vector3.new(-483, 121, 483),
	[1369] = Vector3.new(-483, 121, 496),
	[1370] = Vector3.new(-483, 121, 509),
	[1371] = Vector3.new(-483, 121, 522),
	[1372] = Vector3.new(-483, 121, 535),
	[1373] = Vector3.new(-483, 121, 548),
	[1374] = Vector3.new(-483, 121, 561),
	[1375] = Vector3.new(-483, 121, 574),
	[1376] = Vector3.new(-483, 121, 587),
	[1377] = Vector3.new(-483, 121, 600),
	[1378] = Vector3.new(-470, 121, 470),
	[1379] = Vector3.new(-470, 121, 483),
	[1380] = Vector3.new(-470, 121, 496),
	[1381] = Vector3.new(-470, 121, 509),
	[1382] = Vector3.new(-470, 121, 522),
	[1383] = Vector3.new(-470, 121, 535),
	[1384] = Vector3.new(-470, 121, 548),
	[1385] = Vector3.new(-470, 121, 561),
	[1386] = Vector3.new(-470, 121, 574),
	[1387] = Vector3.new(-470, 121, 587),
	[1388] = Vector3.new(-470, 121, 600),
	[1389] = Vector3.new(-457, 121, 470),
	[1390] = Vector3.new(-457, 121, 483),
	[1391] = Vector3.new(-457, 121, 496),
	[1392] = Vector3.new(-457, 121, 509),
	[1393] = Vector3.new(-457, 121, 522),
	[1394] = Vector3.new(-457, 121, 535),
	[1395] = Vector3.new(-457, 121, 548),
	[1396] = Vector3.new(-457, 121, 561),
	[1397] = Vector3.new(-457, 121, 574),
	[1398] = Vector3.new(-457, 121, 587),
	[1399] = Vector3.new(-457, 121, 600),
	[1400] = Vector3.new(-444, 121, 470),
	[1401] = Vector3.new(-444, 121, 483),
	[1402] = Vector3.new(-444, 121, 496),
	[1403] = Vector3.new(-444, 121, 509),
	[1404] = Vector3.new(-444, 121, 522),
	[1405] = Vector3.new(-444, 121, 535),
	[1406] = Vector3.new(-444, 121, 548),
	[1407] = Vector3.new(-444, 121, 561),
	[1408] = Vector3.new(-444, 121, 574),
	[1409] = Vector3.new(-444, 121, 587),
	[1410] = Vector3.new(-444, 121, 600),
	[1411] = Vector3.new(-544, 136, 369),
	[1412] = Vector3.new(-544, 136, 382),
	[1413] = Vector3.new(-544, 136, 395),
	[1414] = Vector3.new(-544, 136, 408),
	[1415] = Vector3.new(-544, 136, 421),
	[1416] = Vector3.new(-544, 136, 434),
	[1417] = Vector3.new(-544, 136, 447),
	[1418] = Vector3.new(-544, 136, 460),
	[1419] = Vector3.new(-531, 136, 369),
	[1420] = Vector3.new(-531, 136, 382),
	[1421] = Vector3.new(-531, 136, 395),
	[1422] = Vector3.new(-531, 136, 408),
	[1423] = Vector3.new(-531, 136, 421),
	[1424] = Vector3.new(-531, 136, 434),
	[1425] = Vector3.new(-531, 136, 447),
	[1426] = Vector3.new(-531, 136, 460),
	[1427] = Vector3.new(-518, 136, 369),
	[1428] = Vector3.new(-518, 136, 382),
	[1429] = Vector3.new(-518, 136, 395),
	[1430] = Vector3.new(-518, 136, 408),
	[1431] = Vector3.new(-518, 136, 421),
	[1432] = Vector3.new(-518, 136, 434),
	[1433] = Vector3.new(-518, 136, 447),
	[1434] = Vector3.new(-518, 136, 460),
	[1435] = Vector3.new(-505, 136, 369),
	[1437] = Vector3.new(-505, 136, 395),
	[1438] = Vector3.new(-505, 136, 408),
	[1439] = Vector3.new(-505, 136, 421),
	[1442] = Vector3.new(-505, 136, 460),
	[1443] = Vector3.new(-492, 136, 369),
	[1444] = Vector3.new(-492, 136, 382),
	[1445] = Vector3.new(-492, 136, 395),
	[1448] = Vector3.new(-492, 136, 434),
	[1449] = Vector3.new(-492, 136, 447),
	[1450] = Vector3.new(-492, 136, 460),
	[1451] = Vector3.new(-479, 136, 369),
	[1452] = Vector3.new(-479, 136, 382),
	[1453] = Vector3.new(-479, 136, 395),
	[1456] = Vector3.new(-479, 136, 434),
	[1457] = Vector3.new(-479, 136, 447),
	[1458] = Vector3.new(-479, 136, 460),
	[1459] = Vector3.new(-466, 136, 369),
	[1460] = Vector3.new(-466, 136, 382),
	[1461] = Vector3.new(-466, 136, 395),
	[1462] = Vector3.new(-466, 136, 408),
	[1463] = Vector3.new(-466, 136, 421),
	[1464] = Vector3.new(-466, 136, 434),
	[1465] = Vector3.new(-466, 136, 447),
	[1466] = Vector3.new(-466, 136, 460),
	[1467] = Vector3.new(-453, 136, 369),
	[1468] = Vector3.new(-453, 136, 382),
	[1469] = Vector3.new(-453, 136, 395),
	[1470] = Vector3.new(-453, 136, 408),
	[1471] = Vector3.new(-453, 136, 421),
	[1472] = Vector3.new(-453, 136, 434),
	[1473] = Vector3.new(-453, 136, 447),
	[1474] = Vector3.new(-453, 136, 460),
	[1475] = Vector3.new(-440, 136, 369),
	[1476] = Vector3.new(-440, 136, 382),
	[1477] = Vector3.new(-440, 136, 395),
	[1478] = Vector3.new(-440, 136, 408),
	[1479] = Vector3.new(-440, 136, 421),
	[1480] = Vector3.new(-440, 136, 434),
	[1481] = Vector3.new(-440, 136, 447),
	[1482] = Vector3.new(-440, 136, 460),
	[1483] = Vector3.new(-372, 66, -252),
	[1484] = Vector3.new(-372, 66, -239),
	[1485] = Vector3.new(-372, 66, -226),
	[1486] = Vector3.new(-359, 66, -252),
	[1487] = Vector3.new(-359, 66, -239),
	[1488] = Vector3.new(-359, 66, -226),
	[1489] = Vector3.new(-346, 66, -252),
	[1490] = Vector3.new(-346, 66, -239),
	[1491] = Vector3.new(-346, 66, -226),
	[1492] = Vector3.new(-333, 66, -252),
	[1493] = Vector3.new(-333, 66, -239),
	[1494] = Vector3.new(-333, 66, -226),
	[1495] = Vector3.new(-320, 66, -252),
	[1496] = Vector3.new(-320, 66, -239),
	[1497] = Vector3.new(-320, 66, -226),
	[1498] = Vector3.new(-307, 66, -252),
	[1499] = Vector3.new(-307, 66, -239),
	[1500] = Vector3.new(-307, 66, -226),
	[1501] = Vector3.new(-294, 66, -252),
	[1502] = Vector3.new(-294, 66, -239),
	[1503] = Vector3.new(-294, 66, -226),
	[1504] = Vector3.new(-281, 66, -252),
	[1505] = Vector3.new(-281, 66, -239),
	[1506] = Vector3.new(-281, 66, -226),
	[1507] = Vector3.new(-268, 66, -252),
	[1508] = Vector3.new(-268, 66, -239),
	[1509] = Vector3.new(-268, 66, -226),
	[1510] = Vector3.new(-255, 66, -252),
	[1511] = Vector3.new(-255, 66, -239),
	[1512] = Vector3.new(-255, 66, -226),
	[1513] = Vector3.new(-242, 66, -252),
	[1514] = Vector3.new(-242, 66, -239),
	[1515] = Vector3.new(-242, 66, -226),
	[1517] = Vector3.new(-435, 66, -48),
	[1518] = Vector3.new(-435, 66, -35),
	[1519] = Vector3.new(-435, 66, -22),
	[1520] = Vector3.new(-435, 66, -9),
	[1521] = Vector3.new(-435, 66, 4),
	[1522] = Vector3.new(-435, 66, 17),
	[1523] = Vector3.new(-435, 66, 30),
	[1526] = Vector3.new(-422, 66, -61),
	[1527] = Vector3.new(-422, 66, -48),
	[1528] = Vector3.new(-422, 66, -35),
	[1529] = Vector3.new(-422, 66, -22),
	[1530] = Vector3.new(-422, 66, -9),
	[1531] = Vector3.new(-422, 66, 4),
	[1532] = Vector3.new(-422, 66, 17),
	[1533] = Vector3.new(-422, 66, 30),
	[1534] = Vector3.new(-422, 66, 43),
	[1536] = Vector3.new(-409, 66, -61),
	[1537] = Vector3.new(-409, 66, -48),
	[1538] = Vector3.new(-409, 66, -35),
	[1539] = Vector3.new(-409, 66, -22),
	[1540] = Vector3.new(-409, 66, -9),
	[1541] = Vector3.new(-409, 66, 4),
	[1542] = Vector3.new(-409, 66, 17),
	[1543] = Vector3.new(-409, 66, 30),
	[1544] = Vector3.new(-409, 66, 43),
	[1545] = Vector3.new(-409, 66, 56),
	[1546] = Vector3.new(-396, 66, -61),
	[1547] = Vector3.new(-396, 66, -48),
	[1548] = Vector3.new(-396, 66, -35),
	[1549] = Vector3.new(-396, 66, -22),
	[1550] = Vector3.new(-396, 66, -9),
	[1551] = Vector3.new(-396, 66, 4),
	[1552] = Vector3.new(-396, 66, 17),
	[1553] = Vector3.new(-396, 66, 30),
	[1554] = Vector3.new(-396, 66, 43),
	[1555] = Vector3.new(-396, 66, 56),
	[1556] = Vector3.new(-383, 66, -61),
	[1557] = Vector3.new(-383, 66, -48),
	[1558] = Vector3.new(-383, 66, -35),
	[1559] = Vector3.new(-383, 66, -22),
	[1560] = Vector3.new(-383, 66, -9),
	[1561] = Vector3.new(-383, 66, 4),
	[1562] = Vector3.new(-383, 66, 17),
	[1563] = Vector3.new(-383, 66, 30),
	[1564] = Vector3.new(-383, 66, 43),
	[1565] = Vector3.new(-383, 66, 56),
	[1566] = Vector3.new(-474, 66, -110),
	[1567] = Vector3.new(-474, 66, -97),
	[1568] = Vector3.new(-474, 66, -84),
	[1569] = Vector3.new(-461, 66, -110),
	[1570] = Vector3.new(-461, 66, -97),
	[1571] = Vector3.new(-461, 66, -84),
	[1573] = Vector3.new(-448, 66, -97),
	[1574] = Vector3.new(-448, 66, -84),
	[1576] = Vector3.new(-435, 66, -97),
	[1577] = Vector3.new(-435, 66, -84),
	[1580] = Vector3.new(-422, 66, -84),
	[1583] = Vector3.new(-409, 66, -84),
	[1585] = Vector3.new(-396, 66, -97),
	[1586] = Vector3.new(-396, 66, -84),
	[1587] = Vector3.new(-383, 66, -110),
	[1588] = Vector3.new(-383, 66, -97),
	[1589] = Vector3.new(-383, 66, -84),
	[1590] = Vector3.new(-474, 88, -129),
	[1591] = Vector3.new(-474, 88, -116),
	[1592] = Vector3.new(-461, 88, -129),
	[1593] = Vector3.new(-461, 88, -116),
	[1594] = Vector3.new(-448, 88, -129),
	[1595] = Vector3.new(-448, 88, -116),
	[1596] = Vector3.new(-435, 88, -129),
	[1597] = Vector3.new(-435, 88, -116),
	[1598] = Vector3.new(-422, 88, -129),
	[1599] = Vector3.new(-422, 88, -116),
	[1600] = Vector3.new(-409, 88, -129),
	[1601] = Vector3.new(-409, 88, -116),
	[1602] = Vector3.new(-396, 88, -129),
	[1603] = Vector3.new(-396, 88, -116),
	[1604] = Vector3.new(-383, 88, -129),
	[1605] = Vector3.new(-383, 88, -116),
	[1606] = Vector3.new(-396, 88, -245),
	[1607] = Vector3.new(-396, 88, -232),
	[1608] = Vector3.new(-396, 88, -219),
	[1609] = Vector3.new(-396, 88, -206),
	[1610] = Vector3.new(-396, 88, -193),
	[1611] = Vector3.new(-396, 88, -180),
	[1612] = Vector3.new(-396, 88, -167),
	[1613] = Vector3.new(-396, 88, -154),
	[1614] = Vector3.new(-396, 88, -141),
	[1615] = Vector3.new(-383, 88, -245),
	[1616] = Vector3.new(-383, 88, -232),
	[1617] = Vector3.new(-383, 88, -219),
	[1618] = Vector3.new(-383, 88, -206),
	[1619] = Vector3.new(-383, 88, -193),
	[1620] = Vector3.new(-383, 88, -180),
	[1621] = Vector3.new(-383, 88, -167),
	[1622] = Vector3.new(-383, 88, -154),
	[1623] = Vector3.new(-383, 88, -141),
	[1624] = Vector3.new(-472, 102, -247),
	[1625] = Vector3.new(-472, 102, -234),
	[1626] = Vector3.new(-472, 102, -221),
	[1627] = Vector3.new(-472, 102, -208),
	[1628] = Vector3.new(-459, 102, -247),
	[1629] = Vector3.new(-459, 102, -234),
	[1630] = Vector3.new(-459, 102, -221),
	[1631] = Vector3.new(-459, 102, -208),
	[1632] = Vector3.new(-446, 102, -247),
	[1633] = Vector3.new(-446, 102, -234),
	[1634] = Vector3.new(-446, 102, -221),
	[1635] = Vector3.new(-446, 102, -208),
	[1636] = Vector3.new(-470, 109, -188),
	[1637] = Vector3.new(-470, 109, -175),
	[1638] = Vector3.new(-470, 109, -162),
	[1639] = Vector3.new(-470, 109, -149),
	[1640] = Vector3.new(-470, 109, -136),
	[1641] = Vector3.new(-457, 109, -188),
	[1644] = Vector3.new(-457, 109, -149),
	[1645] = Vector3.new(-457, 109, -136),
	[1646] = Vector3.new(-444, 109, -188),
	[1649] = Vector3.new(-444, 109, -149),
	[1650] = Vector3.new(-444, 109, -136),
	[1651] = Vector3.new(-431, 109, -188),
	[1652] = Vector3.new(-431, 109, -175),
	[1655] = Vector3.new(-431, 109, -136),
	[1656] = Vector3.new(-418, 109, -188),
	[1657] = Vector3.new(-418, 109, -175),
	[1658] = Vector3.new(-418, 109, -162),
	[1659] = Vector3.new(-418, 109, -149),
	[1660] = Vector3.new(-418, 109, -136),
	[1661] = Vector3.new(-405, 109, -188),
	[1662] = Vector3.new(-405, 109, -175),
	[1663] = Vector3.new(-405, 109, -162),
	[1664] = Vector3.new(-405, 109, -149),
	[1665] = Vector3.new(-405, 109, -136),
	[1667] = Vector3.new(-531, 66, -10),
	[1668] = Vector3.new(-531, 66, 3),
	[1669] = Vector3.new(-531, 66, 16),
	[1671] = Vector3.new(-518, 66, -23),
	[1675] = Vector3.new(-518, 66, 29),
	[1676] = Vector3.new(-505, 66, -23),
	[1680] = Vector3.new(-505, 66, 29),
	[1681] = Vector3.new(-492, 66, -23),
	[1682] = Vector3.new(-492, 66, -10),
	[1683] = Vector3.new(-492, 66, 3),
	[1684] = Vector3.new(-492, 66, 16),
	[1685] = Vector3.new(-492, 66, 29),
	[1686] = Vector3.new(-479, 66, -23),
	[1687] = Vector3.new(-479, 66, -10),
	[1688] = Vector3.new(-479, 66, 3),
	[1689] = Vector3.new(-479, 66, 16),
	[1690] = Vector3.new(-479, 66, 29),
	[1691] = Vector3.new(-466, 66, -23),
	[1692] = Vector3.new(-466, 66, -10),
	[1693] = Vector3.new(-466, 66, 3),
	[1694] = Vector3.new(-466, 66, 16),
	[1695] = Vector3.new(-466, 66, 29),
	[1696] = Vector3.new(197, 66, -247),
	[1697] = Vector3.new(197, 66, -234),
	[1698] = Vector3.new(197, 66, -221),
	[1699] = Vector3.new(197, 66, -208),
	[1700] = Vector3.new(197, 66, -195),
	[1701] = Vector3.new(197, 66, -182),
	[1702] = Vector3.new(197, 66, -169),
	[1703] = Vector3.new(210, 66, -247),
	[1704] = Vector3.new(210, 66, -234),
	[1705] = Vector3.new(210, 66, -221),
	[1706] = Vector3.new(210, 66, -208),
	[1707] = Vector3.new(210, 66, -195),
	[1708] = Vector3.new(210, 66, -182),
	[1709] = Vector3.new(210, 66, -169),
	[1710] = Vector3.new(223, 66, -247),
	[1711] = Vector3.new(223, 66, -234),
	[1712] = Vector3.new(223, 66, -221),
	[1713] = Vector3.new(223, 66, -208),
	[1714] = Vector3.new(223, 66, -195),
	[1715] = Vector3.new(223, 66, -182),
	[1716] = Vector3.new(223, 66, -169),
	[1717] = Vector3.new(236, 66, -247),
	[1718] = Vector3.new(236, 66, -234),
	[1719] = Vector3.new(236, 66, -221),
	[1720] = Vector3.new(236, 66, -208),
	[1721] = Vector3.new(236, 66, -195),
	[1722] = Vector3.new(236, 66, -182),
	[1723] = Vector3.new(236, 66, -169),
	[1724] = Vector3.new(249, 66, -247),
	[1725] = Vector3.new(249, 66, -234),
	[1726] = Vector3.new(249, 66, -221),
	[1727] = Vector3.new(249, 66, -208),
	[1728] = Vector3.new(249, 66, -195),
	[1729] = Vector3.new(249, 66, -182),
	[1730] = Vector3.new(249, 66, -169),
	[1731] = Vector3.new(262, 66, -247),
	[1732] = Vector3.new(262, 66, -234),
	[1733] = Vector3.new(262, 66, -221),
	[1734] = Vector3.new(262, 66, -208),
	[1735] = Vector3.new(262, 66, -195),
	[1736] = Vector3.new(262, 66, -182),
	[1737] = Vector3.new(262, 66, -169),
	[1738] = Vector3.new(275, 66, -247),
	[1739] = Vector3.new(275, 66, -234),
	[1740] = Vector3.new(275, 66, -221),
	[1741] = Vector3.new(275, 66, -208),
	[1742] = Vector3.new(275, 66, -195),
	[1743] = Vector3.new(275, 66, -182),
	[1744] = Vector3.new(275, 66, -169),
	[1745] = Vector3.new(288, 66, -247),
	[1746] = Vector3.new(288, 66, -234),
	[1747] = Vector3.new(288, 66, -221),
	[1748] = Vector3.new(288, 66, -208),
	[1749] = Vector3.new(288, 66, -195),
	[1750] = Vector3.new(288, 66, -182),
	[1751] = Vector3.new(288, 66, -169),
	[1752] = Vector3.new(301, 66, -247),
	[1753] = Vector3.new(301, 66, -234),
	[1754] = Vector3.new(301, 66, -221),
	[1755] = Vector3.new(301, 66, -208),
	[1756] = Vector3.new(301, 66, -195),
	[1757] = Vector3.new(301, 66, -182),
	[1758] = Vector3.new(301, 66, -169),
	[1759] = Vector3.new(314, 66, -247),
	[1760] = Vector3.new(314, 66, -234),
	[1761] = Vector3.new(314, 66, -221),
	[1762] = Vector3.new(314, 66, -208),
	[1763] = Vector3.new(314, 66, -195),
	[1764] = Vector3.new(314, 66, -182),
	[1765] = Vector3.new(314, 66, -169),
	[1766] = Vector3.new(130, 66, -139),
	[1767] = Vector3.new(130, 66, -126),
	[1768] = Vector3.new(130, 66, -113),
	[1769] = Vector3.new(130, 66, -100),
	[1770] = Vector3.new(130, 66, -87),
	[1771] = Vector3.new(143, 66, -139),
	[1772] = Vector3.new(143, 66, -126),
	[1773] = Vector3.new(143, 66, -113),
	[1774] = Vector3.new(143, 66, -100),
	[1775] = Vector3.new(143, 66, -87),
	[1776] = Vector3.new(156, 66, -139),
	[1777] = Vector3.new(156, 66, -126),
	[1778] = Vector3.new(156, 66, -113),
	[1779] = Vector3.new(156, 66, -100),
	[1780] = Vector3.new(156, 66, -87),
	[1781] = Vector3.new(169, 66, -139),
	[1782] = Vector3.new(169, 66, -126),
	[1783] = Vector3.new(169, 66, -113),
	[1784] = Vector3.new(169, 66, -100),
	[1785] = Vector3.new(169, 66, -87),
	[1786] = Vector3.new(182, 66, -139),
	[1787] = Vector3.new(182, 66, -126),
	[1788] = Vector3.new(182, 66, -113),
	[1789] = Vector3.new(182, 66, -100),
	[1790] = Vector3.new(182, 66, -87),
	[1792] = Vector3.new(195, 66, -126),
	[1793] = Vector3.new(195, 66, -113),
	[1794] = Vector3.new(195, 66, -100),
	[1795] = Vector3.new(195, 66, -87),
	[1797] = Vector3.new(208, 66, -126),
	[1798] = Vector3.new(208, 66, -113),
	[1799] = Vector3.new(208, 66, -100),
	[1800] = Vector3.new(208, 66, -87),
	[1801] = Vector3.new(221, 66, -139),
	[1802] = Vector3.new(221, 66, -126),
	[1803] = Vector3.new(221, 66, -113),
	[1804] = Vector3.new(221, 66, -100),
	[1805] = Vector3.new(221, 66, -87),
	[1806] = Vector3.new(234, 66, -139),
	[1807] = Vector3.new(234, 66, -126),
	[1808] = Vector3.new(234, 66, -113),
	[1809] = Vector3.new(234, 66, -100),
	[1810] = Vector3.new(234, 66, -87),
	[1811] = Vector3.new(247, 66, -139),
	[1812] = Vector3.new(247, 66, -126),
	[1813] = Vector3.new(247, 66, -113),
	[1814] = Vector3.new(247, 66, -100),
	[1815] = Vector3.new(247, 66, -87),
	[1816] = Vector3.new(260, 66, -139),
	[1817] = Vector3.new(260, 66, -126),
	[1818] = Vector3.new(260, 66, -113),
	[1819] = Vector3.new(260, 66, -100),
	[1820] = Vector3.new(260, 66, -87),
	[1821] = Vector3.new(273, 66, -139),
	[1822] = Vector3.new(273, 66, -126),
	[1823] = Vector3.new(273, 66, -113),
	[1824] = Vector3.new(273, 66, -100),
	[1825] = Vector3.new(273, 66, -87),
	[1826] = Vector3.new(286, 66, -139),
	[1827] = Vector3.new(286, 66, -126),
	[1828] = Vector3.new(286, 66, -113),
	[1829] = Vector3.new(286, 66, -100),
	[1830] = Vector3.new(286, 66, -87),
	[1831] = Vector3.new(-389, 18, 90),
	[1832] = Vector3.new(-389, 18, 103),
	[1833] = Vector3.new(-389, 18, 116),
	[1838] = Vector3.new(-376, 18, 90),
	[1839] = Vector3.new(-376, 18, 103),
	[1840] = Vector3.new(-376, 18, 116),
	[1841] = Vector3.new(-376, 18, 129),
	[1842] = Vector3.new(-376, 18, 142),
	[1843] = Vector3.new(-376, 18, 155),
	[1844] = Vector3.new(-376, 18, 168),
	[1845] = Vector3.new(-363, 18, 90),
	[1846] = Vector3.new(-363, 18, 103),
	[1847] = Vector3.new(-363, 18, 116),
	[1848] = Vector3.new(-363, 18, 129),
	[1849] = Vector3.new(-363, 18, 142),
	[1850] = Vector3.new(-363, 18, 155),
	[1851] = Vector3.new(-363, 18, 168),
	[1852] = Vector3.new(-350, 18, 90),
	[1853] = Vector3.new(-350, 18, 103),
	[1854] = Vector3.new(-350, 18, 116),
	[1855] = Vector3.new(-350, 18, 129),
	[1856] = Vector3.new(-350, 18, 142),
	[1857] = Vector3.new(-350, 18, 155),
	[1858] = Vector3.new(-350, 18, 168),
	[1859] = Vector3.new(-337, 18, 90),
	[1860] = Vector3.new(-337, 18, 103),
	[1861] = Vector3.new(-337, 18, 116),
	[1862] = Vector3.new(-337, 18, 129),
	[1863] = Vector3.new(-337, 18, 142),
	[1864] = Vector3.new(-337, 18, 155),
	[1865] = Vector3.new(-337, 18, 168),
	[1866] = Vector3.new(-324, 18, 90),
	[1867] = Vector3.new(-324, 18, 103),
	[1868] = Vector3.new(-324, 18, 116),
	[1869] = Vector3.new(-324, 18, 129),
	[1870] = Vector3.new(-324, 18, 142),
	[1871] = Vector3.new(-324, 18, 155),
	[1872] = Vector3.new(-324, 18, 168),
	[1873] = Vector3.new(-311, 18, 90),
	[1874] = Vector3.new(-311, 18, 103),
	[1875] = Vector3.new(-311, 18, 116),
	[1876] = Vector3.new(-311, 18, 129),
	[1877] = Vector3.new(-311, 18, 142),
	[1878] = Vector3.new(-311, 18, 155),
	[1879] = Vector3.new(-311, 18, 168),
	[1880] = Vector3.new(-298, 18, 90),
	[1881] = Vector3.new(-298, 18, 103),
	[1882] = Vector3.new(-298, 18, 116),
	[1883] = Vector3.new(-298, 18, 129),
	[1884] = Vector3.new(-298, 18, 142),
	[1885] = Vector3.new(-298, 18, 155),
	[1886] = Vector3.new(-298, 18, 168),
	[1887] = Vector3.new(-285, 18, 90),
	[1888] = Vector3.new(-285, 18, 103),
	[1889] = Vector3.new(-285, 18, 116),
	[1890] = Vector3.new(-285, 18, 129),
	[1891] = Vector3.new(-285, 18, 142),
	[1892] = Vector3.new(-285, 18, 155),
	[1893] = Vector3.new(-285, 18, 168),
	[1894] = Vector3.new(-272, 18, 90),
	[1895] = Vector3.new(-272, 18, 103),
	[1896] = Vector3.new(-272, 18, 116),
	[1897] = Vector3.new(-272, 18, 129),
	[1898] = Vector3.new(-272, 18, 142),
	[1899] = Vector3.new(-272, 18, 155),
	[1900] = Vector3.new(-272, 18, 168),
	[1906] = Vector3.new(-379, 18, 188),
	[1907] = Vector3.new(-379, 18, 201),
	[1908] = Vector3.new(-379, 18, 214),
	[1909] = Vector3.new(-379, 18, 227),
	[1910] = Vector3.new(-379, 18, 240),
	[1911] = Vector3.new(-366, 18, 188),
	[1912] = Vector3.new(-366, 18, 201),
	[1913] = Vector3.new(-366, 18, 214),
	[1914] = Vector3.new(-366, 18, 227),
	[1915] = Vector3.new(-366, 18, 240),
	[1916] = Vector3.new(-353, 18, 188),
	[1917] = Vector3.new(-353, 18, 201),
	[1918] = Vector3.new(-353, 18, 214),
	[1919] = Vector3.new(-353, 18, 227),
	[1920] = Vector3.new(-353, 18, 240),
	[1921] = Vector3.new(-340, 18, 188),
	[1922] = Vector3.new(-340, 18, 201),
	[1923] = Vector3.new(-340, 18, 214),
	[1924] = Vector3.new(-340, 18, 227),
	[1925] = Vector3.new(-340, 18, 240),
	[1926] = Vector3.new(-327, 18, 188),
	[1927] = Vector3.new(-327, 18, 201),
	[1928] = Vector3.new(-327, 18, 214),
	[1929] = Vector3.new(-327, 18, 227),
	[1930] = Vector3.new(-327, 18, 240),
	[1931] = Vector3.new(-314, 18, 188),
	[1932] = Vector3.new(-314, 18, 201),
	[1933] = Vector3.new(-314, 18, 214),
	[1934] = Vector3.new(-314, 18, 227),
	[1935] = Vector3.new(-314, 18, 240),
	[1936] = Vector3.new(-423, 44, 264),
	[1937] = Vector3.new(-423, 44, 277),
	[1938] = Vector3.new(-423, 44, 290),
	[1939] = Vector3.new(-423, 44, 303),
	[1940] = Vector3.new(-410, 44, 264),
	[1943] = Vector3.new(-410, 44, 303),
	[1944] = Vector3.new(-397, 44, 264),
	[1945] = Vector3.new(-397, 44, 277),
	[1946] = Vector3.new(-397, 44, 290),
	[1947] = Vector3.new(-397, 44, 303),
	[1948] = Vector3.new(-384, 44, 264),
	[1949] = Vector3.new(-384, 44, 277),
	[1950] = Vector3.new(-384, 44, 290),
	[1951] = Vector3.new(-384, 44, 303),
	[1952] = Vector3.new(-371, 44, 264),
	[1953] = Vector3.new(-371, 44, 277),
	[1954] = Vector3.new(-371, 44, 290),
	[1955] = Vector3.new(-371, 44, 303),
	[1956] = Vector3.new(-358, 44, 264),
	[1957] = Vector3.new(-358, 44, 277),
	[1958] = Vector3.new(-358, 44, 290),
	[1959] = Vector3.new(-358, 44, 303),
	[1961] = Vector3.new(-345, 44, 277),
	[1962] = Vector3.new(-345, 44, 290),
	[1963] = Vector3.new(-345, 44, 303),
	[1965] = Vector3.new(-332, 44, 277),
	[1966] = Vector3.new(-332, 44, 290),
	[1967] = Vector3.new(-332, 44, 303),
	[1969] = Vector3.new(-319, 44, 277),
	[1970] = Vector3.new(-319, 44, 290),
	[1971] = Vector3.new(-319, 44, 303),
	[1973] = Vector3.new(-306, 44, 277),
	[1974] = Vector3.new(-306, 44, 290),
	[1975] = Vector3.new(-306, 44, 303),
	[1977] = Vector3.new(-293, 44, 277),
	[1978] = Vector3.new(-293, 44, 290),
	[1979] = Vector3.new(-293, 44, 303),
	[1980] = Vector3.new(-385, 18, 317),
	[1981] = Vector3.new(-385, 18, 330),
	[1982] = Vector3.new(-372, 18, 317),
	[1984] = Vector3.new(-359, 18, 317),
	[1985] = Vector3.new(-359, 18, 330),
	[1986] = Vector3.new(-346, 18, 317),
	[1987] = Vector3.new(-346, 18, 330),
	[1988] = Vector3.new(-333, 18, 317),
	[1989] = Vector3.new(-333, 18, 330),
	[1990] = Vector3.new(-320, 18, 317),
	[1991] = Vector3.new(-320, 18, 330),
	[1992] = Vector3.new(-307, 18, 317),
	[1993] = Vector3.new(-307, 18, 330),
	[1994] = Vector3.new(-294, 18, 317),
	[1995] = Vector3.new(-294, 18, 330),
	[1996] = Vector3.new(-281, 18, 317),
	[1997] = Vector3.new(-281, 18, 330),
	[1998] = Vector3.new(-382, 66, 175),
	[1999] = Vector3.new(-382, 66, 188),
	[2005] = Vector3.new(-369, 66, 175),
	[2006] = Vector3.new(-369, 66, 188),
	[2010] = Vector3.new(-369, 66, 240),
	[2011] = Vector3.new(-369, 66, 253),
	[2012] = Vector3.new(-356, 66, 175),
	[2013] = Vector3.new(-356, 66, 188),
	[2017] = Vector3.new(-356, 66, 240),
	[2018] = Vector3.new(-356, 66, 253),
	[2019] = Vector3.new(-343, 66, 175),
	[2020] = Vector3.new(-343, 66, 188),
	[2021] = Vector3.new(-343, 66, 201),
	[2022] = Vector3.new(-343, 66, 214),
	[2023] = Vector3.new(-343, 66, 227),
	[2024] = Vector3.new(-343, 66, 240),
	[2026] = Vector3.new(-330, 66, 175),
	[2027] = Vector3.new(-330, 66, 188),
	[2028] = Vector3.new(-330, 66, 201),
	[2029] = Vector3.new(-330, 66, 214),
	[2030] = Vector3.new(-330, 66, 227),
	[2031] = Vector3.new(-330, 66, 240),
	[2033] = Vector3.new(-317, 66, 175),
	[2034] = Vector3.new(-317, 66, 188),
	[2035] = Vector3.new(-317, 66, 201),
	[2036] = Vector3.new(-317, 66, 214),
	[2037] = Vector3.new(-317, 66, 227),
	[2038] = Vector3.new(-317, 66, 240),
	[2039] = Vector3.new(-317, 66, 253),
	[2040] = Vector3.new(-304, 66, 175),
	[2041] = Vector3.new(-304, 66, 188),
	[2042] = Vector3.new(-304, 66, 201),
	[2043] = Vector3.new(-304, 66, 214),
	[2044] = Vector3.new(-304, 66, 227),
	[2045] = Vector3.new(-304, 66, 240),
	[2046] = Vector3.new(-304, 66, 253),
	[2047] = Vector3.new(-379, 48, 359),
	[2048] = Vector3.new(-379, 48, 372),
	[2049] = Vector3.new(-379, 48, 385),
	[2050] = Vector3.new(-379, 48, 398),
	[2051] = Vector3.new(-366, 48, 359),
	[2052] = Vector3.new(-366, 48, 372),
	[2053] = Vector3.new(-366, 48, 385),
	[2054] = Vector3.new(-366, 48, 398),
	[2055] = Vector3.new(-353, 48, 359),
	[2056] = Vector3.new(-353, 48, 372),
	[2057] = Vector3.new(-353, 48, 385),
	[2059] = Vector3.new(-340, 48, 359),
	[2060] = Vector3.new(-340, 48, 372),
	[2061] = Vector3.new(-340, 48, 385),
	[2062] = Vector3.new(-340, 48, 398),
	[2063] = Vector3.new(-327, 48, 359),
	[2064] = Vector3.new(-327, 48, 372),
	[2065] = Vector3.new(-327, 48, 385),
	[2066] = Vector3.new(-327, 48, 398),
	[2067] = Vector3.new(-314, 48, 359),
	[2068] = Vector3.new(-314, 48, 372),
	[2069] = Vector3.new(-314, 48, 385),
	[2070] = Vector3.new(-314, 48, 398),
	[2071] = Vector3.new(-301, 48, 359),
	[2072] = Vector3.new(-301, 48, 372),
	[2073] = Vector3.new(-301, 48, 385),
	[2074] = Vector3.new(-301, 48, 398),
	[2075] = Vector3.new(-523, 48, 384),
	[2076] = Vector3.new(-523, 48, 397),
	[2077] = Vector3.new(-523, 48, 410),
	[2078] = Vector3.new(-510, 48, 384),
	[2079] = Vector3.new(-510, 48, 397),
	[2080] = Vector3.new(-510, 48, 410),
	[2081] = Vector3.new(-497, 48, 384),
	[2082] = Vector3.new(-497, 48, 397),
	[2084] = Vector3.new(-484, 48, 384),
	[2085] = Vector3.new(-484, 48, 397),
	[2087] = Vector3.new(-471, 48, 384),
	[2088] = Vector3.new(-471, 48, 397),
	[2090] = Vector3.new(-458, 48, 384),
	[2091] = Vector3.new(-458, 48, 397),
	[2093] = Vector3.new(-445, 48, 384),
	[2094] = Vector3.new(-445, 48, 397),
	[2096] = Vector3.new(-432, 48, 384),
	[2097] = Vector3.new(-432, 48, 397),
	[2099] = Vector3.new(-419, 48, 384),
	[2100] = Vector3.new(-419, 48, 397),
	[2103] = Vector3.new(-406, 48, 397),
	[2105] = Vector3.new(-393, 48, 384),
	[2106] = Vector3.new(-393, 48, 397),
	[2107] = Vector3.new(-393, 48, 410),
	[2120] = Vector3.new(-496, 48, 427),
	[2121] = Vector3.new(-496, 48, 440),
	[2122] = Vector3.new(-496, 48, 453),
	[2123] = Vector3.new(-496, 48, 466),
	[2124] = Vector3.new(-496, 48, 479),
	[2125] = Vector3.new(-496, 48, 492),
	[2126] = Vector3.new(-496, 48, 505),
	[2127] = Vector3.new(-496, 48, 518),
	[2128] = Vector3.new(-496, 48, 531),
	[2129] = Vector3.new(-496, 48, 544),
	[2130] = Vector3.new(-496, 48, 557),
	[2131] = Vector3.new(-496, 48, 570),
	[2144] = Vector3.new(-432, 70, 426),
	[2145] = Vector3.new(-432, 70, 439),
	[2146] = Vector3.new(-432, 70, 452),
	[2147] = Vector3.new(-432, 70, 465),
	[2148] = Vector3.new(-419, 70, 426),
	[2149] = Vector3.new(-419, 70, 439),
	[2150] = Vector3.new(-419, 70, 452),
	[2151] = Vector3.new(-419, 70, 465),
	[2152] = Vector3.new(-406, 70, 426),
	[2153] = Vector3.new(-406, 70, 439),
	[2154] = Vector3.new(-406, 70, 452),
	[2155] = Vector3.new(-406, 70, 465),
	[2156] = Vector3.new(-393, 70, 426),
	[2157] = Vector3.new(-393, 70, 439),
	[2158] = Vector3.new(-393, 70, 452),
	[2159] = Vector3.new(-393, 70, 465),
	[2168] = Vector3.new(-358, 80, 449),
	[2169] = Vector3.new(-358, 80, 462),
	[2170] = Vector3.new(-345, 80, 436),
	[2171] = Vector3.new(-345, 80, 449),
	[2172] = Vector3.new(-345, 80, 462),
	[2173] = Vector3.new(-332, 80, 436),
	[2174] = Vector3.new(-332, 80, 449),
	[2175] = Vector3.new(-332, 80, 462),
	[2176] = Vector3.new(-319, 80, 436),
	[2177] = Vector3.new(-319, 80, 449),
	[2178] = Vector3.new(-319, 80, 462),
	[2179] = Vector3.new(-14, 2, 162),
	[2180] = Vector3.new(-14, 2, 175),
	[2181] = Vector3.new(-14, 2, 188),
	[2182] = Vector3.new(-14, 2, 201),
	[2183] = Vector3.new(-1, 2, 162),
	[2184] = Vector3.new(-1, 2, 175),
	[2185] = Vector3.new(-1, 2, 188),
	[2186] = Vector3.new(-1, 2, 201),
	[2187] = Vector3.new(12, 2, 162),
	[2188] = Vector3.new(12, 2, 175),
	[2189] = Vector3.new(12, 2, 188),
	[2190] = Vector3.new(12, 2, 201),
	[2191] = Vector3.new(25, 2, 162),
	[2192] = Vector3.new(25, 2, 175),
	[2193] = Vector3.new(25, 2, 188),
	[2194] = Vector3.new(25, 2, 201),
	[2195] = Vector3.new(38, 2, 162),
	[2196] = Vector3.new(38, 2, 175),
	[2197] = Vector3.new(38, 2, 188),
	[2198] = Vector3.new(38, 2, 201),
	[2199] = Vector3.new(51, 2, 162),
	[2200] = Vector3.new(51, 2, 175),
	[2201] = Vector3.new(51, 2, 188),
	[2202] = Vector3.new(51, 2, 201),
	[2203] = Vector3.new(-196, 2, 267),
	[2204] = Vector3.new(-196, 2, 280),
	[2205] = Vector3.new(-196, 2, 293),
	[2206] = Vector3.new(-196, 2, 306),
	[2207] = Vector3.new(-196, 2, 319),
	[2208] = Vector3.new(-196, 2, 332),
	[2210] = Vector3.new(-183, 2, 267),
	[2211] = Vector3.new(-183, 2, 280),
	[2212] = Vector3.new(-183, 2, 293),
	[2213] = Vector3.new(-183, 2, 306),
	[2214] = Vector3.new(-183, 2, 319),
	[2215] = Vector3.new(-183, 2, 332),
	[2217] = Vector3.new(-170, 2, 267),
	[2218] = Vector3.new(-170, 2, 280),
	[2219] = Vector3.new(-170, 2, 293),
	[2220] = Vector3.new(-170, 2, 306),
	[2221] = Vector3.new(-170, 2, 319),
	[2222] = Vector3.new(-170, 2, 332),
	[2224] = Vector3.new(-157, 2, 267),
	[2225] = Vector3.new(-157, 2, 280),
	[2226] = Vector3.new(-157, 2, 293),
	[2227] = Vector3.new(-157, 2, 306),
	[2228] = Vector3.new(-157, 2, 319),
	[2229] = Vector3.new(-157, 2, 332),
	[2231] = Vector3.new(-144, 2, 267),
	[2232] = Vector3.new(-144, 2, 280),
	[2233] = Vector3.new(-144, 2, 293),
	[2234] = Vector3.new(-144, 2, 306),
	[2235] = Vector3.new(-144, 2, 319),
	[2236] = Vector3.new(-144, 2, 332),
	[2238] = Vector3.new(-131, 2, 267),
	[2239] = Vector3.new(-131, 2, 280),
	[2240] = Vector3.new(-131, 2, 293),
	[2241] = Vector3.new(-131, 2, 306),
	[2242] = Vector3.new(-131, 2, 319),
	[2243] = Vector3.new(-131, 2, 332),
	[2245] = Vector3.new(-118, 2, 267),
	[2246] = Vector3.new(-118, 2, 280),
	[2247] = Vector3.new(-118, 2, 293),
	[2248] = Vector3.new(-118, 2, 306),
	[2249] = Vector3.new(-118, 2, 319),
	[2250] = Vector3.new(-118, 2, 332),
	[2252] = Vector3.new(-105, 2, 267),
	[2253] = Vector3.new(-105, 2, 280),
	[2254] = Vector3.new(-105, 2, 293),
	[2255] = Vector3.new(-105, 2, 306),
	[2256] = Vector3.new(-105, 2, 319),
	[2257] = Vector3.new(-105, 2, 332),
	[2259] = Vector3.new(-92, 2, 267),
	[2260] = Vector3.new(-92, 2, 280),
	[2261] = Vector3.new(-92, 2, 293),
	[2262] = Vector3.new(-92, 2, 306),
	[2263] = Vector3.new(-92, 2, 319),
	[2264] = Vector3.new(-92, 2, 332),
	[2267] = Vector3.new(-79, 2, 280),
	[2268] = Vector3.new(-79, 2, 293),
	[2269] = Vector3.new(-79, 2, 306),
	[2270] = Vector3.new(-79, 2, 319),
	[2271] = Vector3.new(-79, 2, 332),
	[2273] = Vector3.new(-66, 2, 267),
	[2274] = Vector3.new(-66, 2, 280),
	[2275] = Vector3.new(-66, 2, 293),
	[2276] = Vector3.new(-66, 2, 306),
	[2277] = Vector3.new(-66, 2, 319),
	[2278] = Vector3.new(-66, 2, 332),
	[2280] = Vector3.new(-53, 2, 267),
	[2282] = Vector3.new(-53, 2, 293),
	[2283] = Vector3.new(-53, 2, 306),
	[2284] = Vector3.new(-53, 2, 319),
	[2285] = Vector3.new(-53, 2, 332),
	[2287] = Vector3.new(-40, 2, 267),
	[2289] = Vector3.new(-40, 2, 293),
	[2290] = Vector3.new(-40, 2, 306),
	[2291] = Vector3.new(-40, 2, 319),
	[2292] = Vector3.new(-40, 2, 332),
	[2294] = Vector3.new(-27, 2, 267),
	[2295] = Vector3.new(-27, 2, 280),
	[2296] = Vector3.new(-27, 2, 293),
	[2297] = Vector3.new(-27, 2, 306),
	[2298] = Vector3.new(-27, 2, 319),
	[2299] = Vector3.new(-27, 2, 332),
	[2302] = Vector3.new(-14, 2, 280),
	[2303] = Vector3.new(-14, 2, 293),
	[2304] = Vector3.new(-14, 2, 306),
	[2305] = Vector3.new(-14, 2, 319),
	[2306] = Vector3.new(-14, 2, 332),
	[2309] = Vector3.new(-1, 2, 280),
	[2310] = Vector3.new(-1, 2, 293),
	[2311] = Vector3.new(-1, 2, 306),
	[2312] = Vector3.new(-1, 2, 319),
	[2313] = Vector3.new(-1, 2, 332),
	[2315] = Vector3.new(12, 2, 267),
	[2316] = Vector3.new(12, 2, 280),
	[2317] = Vector3.new(12, 2, 293),
	[2318] = Vector3.new(12, 2, 306),
	[2319] = Vector3.new(12, 2, 319),
	[2320] = Vector3.new(12, 2, 332),
	[2321] = Vector3.new(12, 2, 345),
	[2322] = Vector3.new(25, 2, 267),
	[2323] = Vector3.new(25, 2, 280),
	[2324] = Vector3.new(25, 2, 293),
	[2325] = Vector3.new(25, 2, 306),
	[2326] = Vector3.new(25, 2, 319),
	[2329] = Vector3.new(38, 2, 267),
	[2330] = Vector3.new(38, 2, 280),
	[2331] = Vector3.new(38, 2, 293),
	[2332] = Vector3.new(38, 2, 306),
	[2333] = Vector3.new(38, 2, 319),
	[2336] = Vector3.new(51, 2, 267),
	[2337] = Vector3.new(51, 2, 280),
	[2338] = Vector3.new(51, 2, 293),
	[2339] = Vector3.new(51, 2, 306),
	[2340] = Vector3.new(51, 2, 319),
	[2343] = Vector3.new(-273, 2, 288),
	[2344] = Vector3.new(-273, 2, 301),
	[2346] = Vector3.new(-260, 2, 288),
	[2347] = Vector3.new(-260, 2, 301),
	[2348] = Vector3.new(-260, 2, 314),
	[2349] = Vector3.new(-247, 2, 288),
	[2350] = Vector3.new(-247, 2, 301),
	[2351] = Vector3.new(-247, 2, 314),
	[2352] = Vector3.new(-234, 2, 288),
	[2353] = Vector3.new(-234, 2, 301),
	[2354] = Vector3.new(-234, 2, 314),
	[2355] = Vector3.new(-221, 2, 288),
	[2356] = Vector3.new(-221, 2, 301),
	[2357] = Vector3.new(-221, 2, 314),
	[2358] = Vector3.new(-208, 2, 288),
	[2359] = Vector3.new(-208, 2, 301),
	[2360] = Vector3.new(-208, 2, 314),
	[2361] = Vector3.new(25, 2, 133),
	[2362] = Vector3.new(25, 2, 146),
	[2363] = Vector3.new(38, 2, 133),
	[2364] = Vector3.new(38, 2, 146),
	[2366] = Vector3.new(51, 2, 146),
	[2367] = Vector3.new(67, 17, 167),
	[2368] = Vector3.new(67, 17, 180),
	[2369] = Vector3.new(67, 17, 193),
	[2370] = Vector3.new(67, 17, 206),
	[2371] = Vector3.new(67, 17, 219),
	[2372] = Vector3.new(67, 17, 232),
	[2373] = Vector3.new(67, 17, 245),
	[2374] = Vector3.new(80, 17, 167),
	[2375] = Vector3.new(80, 17, 180),
	[2376] = Vector3.new(80, 17, 193),
	[2377] = Vector3.new(80, 17, 206),
	[2378] = Vector3.new(80, 17, 219),
	[2379] = Vector3.new(80, 17, 232),
	[2380] = Vector3.new(80, 17, 245),
	[2381] = Vector3.new(93, 17, 167),
	[2382] = Vector3.new(93, 17, 180),
	[2383] = Vector3.new(93, 17, 193),
	[2384] = Vector3.new(93, 17, 206),
	[2385] = Vector3.new(93, 17, 219),
	[2386] = Vector3.new(93, 17, 232),
	[2388] = Vector3.new(-94, 18, -61),
	[2389] = Vector3.new(-94, 18, -48),
	[2390] = Vector3.new(-94, 18, -35),
	[2391] = Vector3.new(-94, 18, -22),
	[2392] = Vector3.new(-94, 18, -9),
	[2393] = Vector3.new(-94, 18, 4),
	[2394] = Vector3.new(-94, 18, 17),
	[2395] = Vector3.new(-94, 18, 30),
	[2396] = Vector3.new(-94, 18, 43),
	[2397] = Vector3.new(-81, 18, -61),
	[2398] = Vector3.new(-81, 18, -48),
	[2399] = Vector3.new(-81, 18, -35),
	[2400] = Vector3.new(-81, 18, -22),
	[2401] = Vector3.new(-81, 18, -9),
	[2402] = Vector3.new(-81, 18, 4),
	[2403] = Vector3.new(-81, 18, 17),
	[2404] = Vector3.new(-81, 18, 30),
	[2405] = Vector3.new(-81, 18, 43),
	[2406] = Vector3.new(-68, 18, -61),
	[2407] = Vector3.new(-68, 18, -48),
	[2408] = Vector3.new(-68, 18, -35),
	[2409] = Vector3.new(-68, 18, -22),
	[2410] = Vector3.new(-68, 18, -9),
	[2411] = Vector3.new(-68, 18, 4),
	[2412] = Vector3.new(-68, 18, 17),
	[2413] = Vector3.new(-68, 18, 30),
	[2414] = Vector3.new(-68, 18, 43),
	[2415] = Vector3.new(-55, 18, -61),
	[2416] = Vector3.new(-55, 18, -48),
	[2417] = Vector3.new(-55, 18, -35),
	[2418] = Vector3.new(-55, 18, -22),
	[2419] = Vector3.new(-55, 18, -9),
	[2420] = Vector3.new(-55, 18, 4),
	[2421] = Vector3.new(-55, 18, 17),
	[2422] = Vector3.new(-55, 18, 30),
	[2423] = Vector3.new(-55, 18, 43),
	[2424] = Vector3.new(-42, 18, -61),
	[2425] = Vector3.new(-42, 18, -48),
	[2426] = Vector3.new(-42, 18, -35),
	[2427] = Vector3.new(-42, 18, -22),
	[2428] = Vector3.new(-42, 18, -9),
	[2429] = Vector3.new(-42, 18, 4),
	[2430] = Vector3.new(-42, 18, 17),
	[2431] = Vector3.new(-42, 18, 30),
	[2432] = Vector3.new(-42, 18, 43),
	[2433] = Vector3.new(-29, 18, -61),
	[2434] = Vector3.new(-29, 18, -48),
	[2435] = Vector3.new(-29, 18, -35),
	[2436] = Vector3.new(-29, 18, -22),
	[2437] = Vector3.new(-29, 18, -9),
	[2438] = Vector3.new(-29, 18, 4),
	[2439] = Vector3.new(-29, 18, 17),
	[2440] = Vector3.new(-29, 18, 30),
	[2441] = Vector3.new(-29, 18, 43),
	[2442] = Vector3.new(-16, 18, -61),
	[2443] = Vector3.new(-16, 18, -48),
	[2444] = Vector3.new(-16, 18, -35),
	[2445] = Vector3.new(-16, 18, -22),
	[2446] = Vector3.new(-16, 18, -9),
	[2447] = Vector3.new(-16, 18, 4),
	[2448] = Vector3.new(-16, 18, 17),
	[2449] = Vector3.new(-16, 18, 30),
	[2450] = Vector3.new(-16, 18, 43),
	[2451] = Vector3.new(-3, 18, -61),
	[2452] = Vector3.new(-3, 18, -48),
	[2453] = Vector3.new(-3, 18, -35),
	[2454] = Vector3.new(-3, 18, -22),
	[2455] = Vector3.new(-3, 18, -9),
	[2456] = Vector3.new(-3, 18, 4),
	[2457] = Vector3.new(-3, 18, 17),
	[2458] = Vector3.new(-3, 18, 30),
	[2459] = Vector3.new(-3, 18, 43),
	[2460] = Vector3.new(10, 18, -61),
	[2461] = Vector3.new(10, 18, -48),
	[2462] = Vector3.new(10, 18, -35),
	[2463] = Vector3.new(10, 18, -22),
	[2464] = Vector3.new(10, 18, -9),
	[2465] = Vector3.new(10, 18, 4),
	[2466] = Vector3.new(10, 18, 17),
	[2467] = Vector3.new(10, 18, 30),
	[2468] = Vector3.new(10, 18, 43),
	[2470] = Vector3.new(64, 63, 272),
	[2471] = Vector3.new(64, 63, 285),
	[2473] = Vector3.new(64, 63, 311),
	[2474] = Vector3.new(64, 63, 324),
	[2475] = Vector3.new(77, 63, 259),
	[2476] = Vector3.new(77, 63, 272),
	[2477] = Vector3.new(77, 63, 285),
	[2478] = Vector3.new(77, 63, 298),
	[2479] = Vector3.new(77, 63, 311),
	[2480] = Vector3.new(77, 63, 324),
	[2481] = Vector3.new(90, 63, 259),
	[2482] = Vector3.new(90, 63, 272),
	[2483] = Vector3.new(90, 63, 285),
	[2484] = Vector3.new(90, 63, 298),
	[2485] = Vector3.new(90, 63, 311),
	[2486] = Vector3.new(90, 63, 324),
	[2487] = Vector3.new(103, 63, 259),
	[2488] = Vector3.new(103, 63, 272),
	[2489] = Vector3.new(103, 63, 285),
	[2490] = Vector3.new(103, 63, 298),
	[2491] = Vector3.new(103, 63, 311),
	[2493] = Vector3.new(-218, 18, -61),
	[2494] = Vector3.new(-218, 18, -48),
	[2495] = Vector3.new(-218, 18, -35),
	[2496] = Vector3.new(-218, 18, -22),
	[2497] = Vector3.new(-218, 18, -9),
	[2498] = Vector3.new(-218, 18, 4),
	[2499] = Vector3.new(-218, 18, 17),
	[2500] = Vector3.new(-218, 18, 30),
	[2501] = Vector3.new(-218, 18, 43),
	[2502] = Vector3.new(-205, 18, -61),
	[2503] = Vector3.new(-205, 18, -48),
	[2504] = Vector3.new(-205, 18, -35),
	[2505] = Vector3.new(-205, 18, -22),
	[2506] = Vector3.new(-205, 18, -9),
	[2507] = Vector3.new(-205, 18, 4),
	[2508] = Vector3.new(-205, 18, 17),
	[2509] = Vector3.new(-205, 18, 30),
	[2510] = Vector3.new(-205, 18, 43),
	[2511] = Vector3.new(-192, 18, -61),
	[2512] = Vector3.new(-192, 18, -48),
	[2513] = Vector3.new(-192, 18, -35),
	[2514] = Vector3.new(-192, 18, -22),
	[2515] = Vector3.new(-192, 18, -9),
	[2516] = Vector3.new(-192, 18, 4),
	[2517] = Vector3.new(-192, 18, 17),
	[2518] = Vector3.new(-192, 18, 30),
	[2519] = Vector3.new(-192, 18, 43),
	[2520] = Vector3.new(-179, 18, -61),
	[2521] = Vector3.new(-179, 18, -48),
	[2522] = Vector3.new(-179, 18, -35),
	[2523] = Vector3.new(-179, 18, -22),
	[2524] = Vector3.new(-179, 18, -9),
	[2525] = Vector3.new(-179, 18, 4),
	[2526] = Vector3.new(-179, 18, 17),
	[2527] = Vector3.new(-179, 18, 30),
	[2528] = Vector3.new(-179, 18, 43),
	[2529] = Vector3.new(-166, 18, -61),
	[2530] = Vector3.new(-166, 18, -48),
	[2531] = Vector3.new(-166, 18, -35),
	[2532] = Vector3.new(-166, 18, -22),
	[2533] = Vector3.new(-166, 18, -9),
	[2534] = Vector3.new(-166, 18, 4),
	[2535] = Vector3.new(-166, 18, 17),
	[2536] = Vector3.new(-166, 18, 30),
	[2537] = Vector3.new(-166, 18, 43),
	[2538] = Vector3.new(-153, 18, -61),
	[2539] = Vector3.new(-153, 18, -48),
	[2540] = Vector3.new(-153, 18, -35),
	[2541] = Vector3.new(-153, 18, -22),
	[2542] = Vector3.new(-153, 18, -9),
	[2543] = Vector3.new(-153, 18, 4),
	[2544] = Vector3.new(-153, 18, 17),
	[2545] = Vector3.new(-153, 18, 30),
	[2546] = Vector3.new(-153, 18, 43),
	[2547] = Vector3.new(-140, 18, -61),
	[2548] = Vector3.new(-140, 18, -48),
	[2549] = Vector3.new(-140, 18, -35),
	[2550] = Vector3.new(-140, 18, -22),
	[2551] = Vector3.new(-140, 18, -9),
	[2552] = Vector3.new(-140, 18, 4),
	[2553] = Vector3.new(-140, 18, 17),
	[2554] = Vector3.new(-140, 18, 30),
	[2555] = Vector3.new(-140, 18, 43),
	[2556] = Vector3.new(378, 94, -221),
	[2557] = Vector3.new(378, 94, -208),
	[2558] = Vector3.new(378, 94, -195),
	[2559] = Vector3.new(378, 94, -182),
	[2560] = Vector3.new(378, 94, -169),
	[2561] = Vector3.new(378, 94, -156),
	[2562] = Vector3.new(378, 94, -143),
	[2563] = Vector3.new(378, 94, -130),
	[2564] = Vector3.new(391, 94, -221),
	[2565] = Vector3.new(391, 94, -208),
	[2566] = Vector3.new(391, 94, -195),
	[2567] = Vector3.new(391, 94, -182),
	[2568] = Vector3.new(391, 94, -169),
	[2569] = Vector3.new(391, 94, -156),
	[2570] = Vector3.new(391, 94, -143),
	[2571] = Vector3.new(391, 94, -130),
	[2572] = Vector3.new(404, 94, -221),
	[2573] = Vector3.new(404, 94, -208),
	[2574] = Vector3.new(404, 94, -195),
	[2575] = Vector3.new(404, 94, -182),
	[2576] = Vector3.new(404, 94, -169),
	[2577] = Vector3.new(404, 94, -156),
	[2578] = Vector3.new(404, 94, -143),
	[2579] = Vector3.new(404, 94, -130),
	[2580] = Vector3.new(417, 94, -221),
	[2581] = Vector3.new(417, 94, -208),
	[2582] = Vector3.new(417, 94, -195),
	[2583] = Vector3.new(417, 94, -182),
	[2584] = Vector3.new(417, 94, -169),
	[2585] = Vector3.new(417, 94, -156),
	[2586] = Vector3.new(417, 94, -143),
	[2587] = Vector3.new(417, 94, -130),
	[2588] = Vector3.new(430, 94, -221),
	[2589] = Vector3.new(430, 94, -208),
	[2590] = Vector3.new(430, 94, -195),
	[2591] = Vector3.new(430, 94, -182),
	[2592] = Vector3.new(430, 94, -169),
	[2593] = Vector3.new(430, 94, -156),
	[2594] = Vector3.new(430, 94, -143),
	[2595] = Vector3.new(430, 94, -130),
	[2596] = Vector3.new(443, 94, -221),
	[2597] = Vector3.new(443, 94, -208),
	[2598] = Vector3.new(443, 94, -195),
	[2599] = Vector3.new(443, 94, -182),
	[2600] = Vector3.new(443, 94, -169),
	[2601] = Vector3.new(443, 94, -156),
	[2602] = Vector3.new(443, 94, -143),
	[2603] = Vector3.new(443, 94, -130),
	[2604] = Vector3.new(456, 94, -221),
	[2605] = Vector3.new(456, 94, -208),
	[2606] = Vector3.new(456, 94, -195),
	[2607] = Vector3.new(456, 94, -182),
	[2608] = Vector3.new(456, 94, -169),
	[2609] = Vector3.new(456, 94, -156),
	[2610] = Vector3.new(456, 94, -143),
	[2611] = Vector3.new(456, 94, -130),
	[2612] = Vector3.new(469, 94, -221),
	[2613] = Vector3.new(469, 94, -208),
	[2614] = Vector3.new(469, 94, -195),
	[2615] = Vector3.new(469, 94, -182),
	[2616] = Vector3.new(469, 94, -169),
	[2617] = Vector3.new(469, 94, -156),
	[2618] = Vector3.new(469, 94, -143),
	[2619] = Vector3.new(469, 94, -130),
	[2620] = Vector3.new(-246, 2, 71),
	[2621] = Vector3.new(-246, 2, 84),
	[2622] = Vector3.new(-246, 2, 97),
	[2623] = Vector3.new(-246, 2, 110),
	[2624] = Vector3.new(-246, 2, 123),
	[2625] = Vector3.new(-246, 2, 136),
	[2626] = Vector3.new(-246, 2, 149),
	[2627] = Vector3.new(-246, 2, 162),
	[2628] = Vector3.new(-246, 2, 175),
	[2629] = Vector3.new(-246, 2, 188),
	[2630] = Vector3.new(-246, 2, 201),
	[2631] = Vector3.new(-246, 2, 214),
	[2632] = Vector3.new(-246, 2, 227),
	[2633] = Vector3.new(-246, 2, 240),
	[2635] = Vector3.new(-233, 2, 71),
	[2636] = Vector3.new(-233, 2, 84),
	[2637] = Vector3.new(-233, 2, 97),
	[2638] = Vector3.new(-233, 2, 110),
	[2639] = Vector3.new(-233, 2, 123),
	[2640] = Vector3.new(-233, 2, 136),
	[2641] = Vector3.new(-233, 2, 149),
	[2642] = Vector3.new(-233, 2, 162),
	[2643] = Vector3.new(-233, 2, 175),
	[2644] = Vector3.new(-233, 2, 188),
	[2645] = Vector3.new(-233, 2, 201),
	[2646] = Vector3.new(-233, 2, 214),
	[2647] = Vector3.new(-233, 2, 227),
	[2648] = Vector3.new(-233, 2, 240),
	[2649] = Vector3.new(-233, 2, 253),
	[2650] = Vector3.new(-220, 2, 71),
	[2651] = Vector3.new(-220, 2, 84),
	[2652] = Vector3.new(-220, 2, 97),
	[2653] = Vector3.new(-220, 2, 110),
	[2654] = Vector3.new(-220, 2, 123),
	[2655] = Vector3.new(-220, 2, 136),
	[2656] = Vector3.new(-220, 2, 149),
	[2657] = Vector3.new(-220, 2, 162),
	[2658] = Vector3.new(-220, 2, 175),
	[2659] = Vector3.new(-220, 2, 188),
	[2660] = Vector3.new(-220, 2, 201),
	[2661] = Vector3.new(-220, 2, 214),
	[2662] = Vector3.new(-220, 2, 227),
	[2663] = Vector3.new(-220, 2, 240),
	[2664] = Vector3.new(-220, 2, 253),
	[2665] = Vector3.new(-207, 2, 71),
	[2666] = Vector3.new(-207, 2, 84),
	[2667] = Vector3.new(-207, 2, 97),
	[2668] = Vector3.new(-207, 2, 110),
	[2669] = Vector3.new(-207, 2, 123),
	[2670] = Vector3.new(-207, 2, 136),
	[2671] = Vector3.new(-207, 2, 149),
	[2672] = Vector3.new(-207, 2, 162),
	[2673] = Vector3.new(-207, 2, 175),
	[2674] = Vector3.new(-207, 2, 188),
	[2675] = Vector3.new(-207, 2, 201),
	[2676] = Vector3.new(-207, 2, 214),
	[2677] = Vector3.new(-207, 2, 227),
	[2678] = Vector3.new(-207, 2, 240),
	[2679] = Vector3.new(-207, 2, 253),
	[2680] = Vector3.new(-194, 2, 71),
	[2681] = Vector3.new(-194, 2, 84),
	[2682] = Vector3.new(-194, 2, 97),
	[2683] = Vector3.new(-194, 2, 110),
	[2684] = Vector3.new(-194, 2, 123),
	[2685] = Vector3.new(-194, 2, 136),
	[2686] = Vector3.new(-194, 2, 149),
	[2687] = Vector3.new(-194, 2, 162),
	[2688] = Vector3.new(-194, 2, 175),
	[2689] = Vector3.new(-194, 2, 188),
	[2690] = Vector3.new(-194, 2, 201),
	[2691] = Vector3.new(-194, 2, 214),
	[2692] = Vector3.new(-194, 2, 227),
	[2693] = Vector3.new(-194, 2, 240),
	[2694] = Vector3.new(-194, 2, 253),
	[2695] = Vector3.new(-181, 2, 71),
	[2696] = Vector3.new(-181, 2, 84),
	[2697] = Vector3.new(-181, 2, 97),
	[2698] = Vector3.new(-181, 2, 110),
	[2699] = Vector3.new(-181, 2, 123),
	[2700] = Vector3.new(-181, 2, 136),
	[2701] = Vector3.new(-181, 2, 149),
	[2702] = Vector3.new(-181, 2, 162),
	[2703] = Vector3.new(-181, 2, 175),
	[2704] = Vector3.new(-181, 2, 188),
	[2705] = Vector3.new(-181, 2, 201),
	[2706] = Vector3.new(-181, 2, 214),
	[2707] = Vector3.new(-181, 2, 227),
	[2708] = Vector3.new(-181, 2, 240),
	[2709] = Vector3.new(-181, 2, 253),
	[2710] = Vector3.new(-168, 2, 71),
	[2711] = Vector3.new(-168, 2, 84),
	[2712] = Vector3.new(-168, 2, 97),
	[2713] = Vector3.new(-168, 2, 110),
	[2714] = Vector3.new(-168, 2, 123),
	[2715] = Vector3.new(-168, 2, 136),
	[2716] = Vector3.new(-168, 2, 149),
	[2717] = Vector3.new(-168, 2, 162),
	[2718] = Vector3.new(-168, 2, 175),
	[2719] = Vector3.new(-168, 2, 188),
	[2720] = Vector3.new(-168, 2, 201),
	[2721] = Vector3.new(-168, 2, 214),
	[2722] = Vector3.new(-168, 2, 227),
	[2723] = Vector3.new(-168, 2, 240),
	[2724] = Vector3.new(-168, 2, 253),
	[2725] = Vector3.new(-283, 17, 380),
	[2726] = Vector3.new(314, 134, 20),
	[2727] = Vector3.new(219, 2, 150),
	[2728] = Vector3.new(123, 2, 140),
	[2729] = Vector3.new(34, 6, 336),
	[2730] = Vector3.new(31, 14, 350),
	[2731] = Vector3.new(18, 14, 360),
	[2732] = Vector3.new(87, 12, 332),
	[2733] = Vector3.new(69, 12, 335),
	[2734] = Vector3.new(59, 14, 343),
	[2735] = Vector3.new(61, 14, 357),
	[2736] = Vector3.new(50, 14, 373),
	[2737] = Vector3.new(27, 14, 397),
	[2738] = Vector3.new(5, 14, 406),
	[2739] = Vector3.new(29, 14, 374),
	[2740] = Vector3.new(82, 25, 348),
	[2741] = Vector3.new(74, 26, 367),
	[2742] = Vector3.new(63, 25, 384),
	[2743] = Vector3.new(40, 33, 426),
	[2744] = Vector3.new(3, 32, 418),
	[2745] = Vector3.new(52, 32, 458),
	[2746] = Vector3.new(68, 32, 452),
	[2747] = Vector3.new(226, 45, 481),
	[2748] = Vector3.new(206, 45, 464),
	[2749] = Vector3.new(186, 45, 445),
	[2750] = Vector3.new(152, 45, 443),
	[2751] = Vector3.new(169, 45, 461),
	[2752] = Vector3.new(190, 45, 484),
	[2753] = Vector3.new(169, 45, 503),
	[2754] = Vector3.new(148, 45, 480),
	[2755] = Vector3.new(131, 45, 462),
	[2756] = Vector3.new(140, 32, 405),
	[2757] = Vector3.new(151, 32, 417),
	[2758] = Vector3.new(129, 33, 437),
	[2759] = Vector3.new(114, 33, 426),
	[2760] = Vector3.new(96, 32, 440),
	[2761] = Vector3.new(107, 32, 457),
	[2762] = Vector3.new(95, 32, 468),
	[2763] = Vector3.new(96, 32, 488),
	[2764] = Vector3.new(121, 33, 495),
	[2765] = Vector3.new(137, 33, 512),
	[2766] = Vector3.new(119, 43, 468),
	[2767] = Vector3.new(81, 32, 447),
	[2768] = Vector3.new(76, 32, 466),
	[2769] = Vector3.new(165, 32, 521),
	[2770] = Vector3.new(176, 32, 545),
	[2771] = Vector3.new(170, 32, 573),
	[2772] = Vector3.new(166, 32, 706),
	[2773] = Vector3.new(107, 32, 701),
	[2774] = Vector3.new(19, 32, 692),
	[2775] = Vector3.new(16, 50, 627),
	[2776] = Vector3.new(14, 66, 554),
	[2777] = Vector3.new(14, 66, 535),
	[2778] = Vector3.new(14, 72, 515),
	[2779] = Vector3.new(14, 73, 484),
	[2780] = Vector3.new(8, 72, 461),
	[2781] = Vector3.new(-7, 63, 460),
	[2782] = Vector3.new(32, 72, 492),
	[2783] = Vector3.new(146, 32, 527),
	[2784] = Vector3.new(150, 32, 557),
	[2785] = Vector3.new(166, 32, 558),
	[2786] = Vector3.new(135, 32, 557),
	[2787] = Vector3.new(123, 32, 556),
	[2788] = Vector3.new(122, 32, 544),
	[2789] = Vector3.new(133, 32, 544),
	[2790] = Vector3.new(122, 33, 530),
	[2791] = Vector3.new(132, 32, 530),
	[2792] = Vector3.new(33, 22, 414),
	[2793] = Vector3.new(27, 11, 348),
	[2794] = Vector3.new(16, 11, 353),
	[2795] = Vector3.new(75, 5, 293),
	[2796] = Vector3.new(-213, 13, 341),
	[2797] = Vector3.new(-222, 17, 351),
	[2798] = Vector3.new(-233, 18, 349),
	[2799] = Vector3.new(-237, 18, 339),
	[2800] = Vector3.new(-247, 18, 341),
	[2801] = Vector3.new(-245, 18, 351),
	[2802] = Vector3.new(-233, 17, 365),
	[2803] = Vector3.new(-233, 18, 387),
	[2804] = Vector3.new(-261, 17, 326),
	[2805] = Vector3.new(-232, 4, 278),
	[2806] = Vector3.new(-233, 4, 265),
	[2807] = Vector3.new(-222, 4, 270),
	[2808] = Vector3.new(-209, 4, 267),
	[2809] = Vector3.new(-131, 5, 254),
	[2810] = Vector3.new(-131, 5, 239),
	[2811] = Vector3.new(-131, 5, 227),
	[2812] = Vector3.new(-144, 5, 253),
	[2813] = Vector3.new(-144, 5, 238),
	[2814] = Vector3.new(-157, 4, 253),
	[2815] = Vector3.new(-155, 5, 238),
	[2816] = Vector3.new(-152, 4, 219),
	[2817] = Vector3.new(-141, 5, 223),
	[2818] = Vector3.new(11, 8, 146),
	[2819] = Vector3.new(-1, 8, 146),
	[2820] = Vector3.new(-14, 8, 146),
	[2821] = Vector3.new(11, 11, 132),
	[2822] = Vector3.new(-1, 11, 132),
	[2823] = Vector3.new(-14, 11, 132),
	[2824] = Vector3.new(11, 14, 117),
	[2825] = Vector3.new(-1, 14, 117),
	[2826] = Vector3.new(-14, 14, 117),
	[2827] = Vector3.new(11, 17, 102),
	[2828] = Vector3.new(-1, 17, 102),
	[2829] = Vector3.new(-14, 17, 102),
	[2830] = Vector3.new(11, 20, 87),
	[2831] = Vector3.new(-1, 20, 87),
	[2832] = Vector3.new(-14, 20, 87),
	[2833] = Vector3.new(11, 20, 72),
	[2834] = Vector3.new(-1, 20, 72),
	[2835] = Vector3.new(-11, 20, 75),
	[2836] = Vector3.new(10, 20, 58),
	[2837] = Vector3.new(-2, 20, 57),
	[2838] = Vector3.new(-21, 20, 70),
	[2839] = Vector3.new(-15, 20, 57),
	[2840] = Vector3.new(-281, 17, 362),
	[2841] = Vector3.new(-290, 19, 351),
	[2842] = Vector3.new(-281, 19, 343),
	[2843] = Vector3.new(-261, 17, 364),
	[2844] = Vector3.new(-259, 17, 342),
	[2845] = Vector3.new(-238, 17, 356),
	[2846] = Vector3.new(-200, 6, 337),
	[2847] = Vector3.new(-47, 5, 287),
	[2848] = Vector3.new(-52, 5, 278),
	[2849] = Vector3.new(-42, 5, 278),
	[2850] = Vector3.new(-221, 14, 343),
	[2851] = Vector3.new(-225, 4, 319),
	[2852] = Vector3.new(-256, 17, 337),
	[2853] = Vector3.new(-265, 17, 343),
	[2854] = Vector3.new(55, 2, 128),
	[2855] = Vector3.new(-206, 5, 323),
	[2856] = Vector3.new(-202, 3, 328),
	[2857] = Vector3.new(-221, 15, 348),
	[2858] = Vector3.new(-216, 4, 319),
	[2859] = Vector3.new(56, 5, 218),
	[2860] = Vector3.new(104, 34, 180),
	[2861] = Vector3.new(78, 23, 149),
	[2862] = Vector3.new(256, 34, 156),
	[2863] = Vector3.new(259, 33, 184),
	[2864] = Vector3.new(282, 33, 183),
	[2865] = Vector3.new(261, 45, 252),
	[2866] = Vector3.new(261, 45, 240),
	[2867] = Vector3.new(261, 45, 227),
	[2868] = Vector3.new(261, 45, 215),
	[2869] = Vector3.new(261, 40, 202),
	[2870] = Vector3.new(278, 45, 252),
	[2871] = Vector3.new(278, 46, 240),
	[2872] = Vector3.new(278, 46, 227),
	[2873] = Vector3.new(282, 40, 204),
	[2874] = Vector3.new(292, 48, 219),
	[2875] = Vector3.new(102, 19, 173),
	[2876] = Vector3.new(102, 19, 186),
	[2877] = Vector3.new(60, 4, 218),
	[2878] = Vector3.new(288, 47, 202),
	[2879] = Vector3.new(247, 4, 107),
	[2880] = Vector3.new(247, 4, 94),
	[2881] = Vector3.new(262, 4, 94),
	[2882] = Vector3.new(262, 4, 107),
	[2883] = Vector3.new(279, 4, 133),
	[2884] = Vector3.new(291, 4, 133),
	[2885] = Vector3.new(304, 4, 133),
	[2886] = Vector3.new(345, 4, 77),
	[2887] = Vector3.new(331, 4, 66),
	[2888] = Vector3.new(345, 13, 101),
	[2889] = Vector3.new(344, 24, 131),
	[2890] = Vector3.new(289, 48, 132),
	[2891] = Vector3.new(266, 58, 131),
	[2892] = Vector3.new(268, 58, 118),
	[2893] = Vector3.new(319, 58, 133),
	[2894] = Vector3.new(286, 58, 112),
	[2895] = Vector3.new(304, 62, 105),
	[2896] = Vector3.new(273, 58, 85),
	[2897] = Vector3.new(256, 58, 77),
	[2898] = Vector3.new(256, 58, 91),
	[2899] = Vector3.new(256, 58, 115),
	[2900] = Vector3.new(256, 58, 131),
	[2901] = Vector3.new(247, 49, 103),
	[2902] = Vector3.new(-76, 20, 56),
	[2903] = Vector3.new(-95, 20, 56),
	[2904] = Vector3.new(167, 20, 51),
	[2905] = Vector3.new(205, 28, 6),
	[2906] = Vector3.new(206, 36, 32),
	[2907] = Vector3.new(209, 41, 51),
	[2908] = Vector3.new(217, 41, 49),
	[2909] = Vector3.new(216, 41, 55),
	[2910] = Vector3.new(234, 41, 55),
	[2911] = Vector3.new(217, 48, 27),
	[2912] = Vector3.new(217, 54, 9),
	[2913] = Vector3.new(217, 61, -14),
	[2914] = Vector3.new(217, 68, -37),
	[2915] = Vector3.new(217, 68, -60),
	[2916] = Vector3.new(236, 49, 27),
	[2917] = Vector3.new(237, 54, 8),
	[2918] = Vector3.new(238, 62, -16),
	[2919] = Vector3.new(239, 68, -38),
	[2920] = Vector3.new(241, 68, -63),
	[2921] = Vector3.new(217, 68, -81),
	[2922] = Vector3.new(250, 68, -36),
	[2923] = Vector3.new(251, 68, -15),
	[2924] = Vector3.new(251, 68, 14),
	[2925] = Vector3.new(251, 75, 24),
	[2926] = Vector3.new(251, 71, 35),
	[2927] = Vector3.new(256, 67, 52),
	[2928] = Vector3.new(250, 64, 62),
	[2929] = Vector3.new(262, 70, 66),
	[2930] = Vector3.new(275, 70, 66),
	[2931] = Vector3.new(289, 70, 66),
	[2932] = Vector3.new(303, 70, 66),
	[2933] = Vector3.new(317, 70, 66),
	[2934] = Vector3.new(317, 84, 80),
	[2935] = Vector3.new(303, 83, 80),
	[2936] = Vector3.new(289, 83, 80),
	[2937] = Vector3.new(275, 83, 80),
	[2938] = Vector3.new(262, 83, 80),
	[2939] = Vector3.new(275, 92, 93),
	[2940] = Vector3.new(289, 92, 93),
	[2941] = Vector3.new(303, 92, 93),
	[2942] = Vector3.new(317, 92, 93),
	[2943] = Vector3.new(317, 92, 116),
	[2944] = Vector3.new(303, 92, 116),
	[2945] = Vector3.new(289, 92, 116),
	[2946] = Vector3.new(275, 92, 116),
	[2947] = Vector3.new(262, 83, 128),
	[2948] = Vector3.new(275, 83, 128),
	[2949] = Vector3.new(289, 83, 128),
	[2950] = Vector3.new(303, 83, 128),
	[2951] = Vector3.new(317, 83, 128),
	[2952] = Vector3.new(317, 70, 142),
	[2953] = Vector3.new(303, 70, 142),
	[2954] = Vector3.new(289, 70, 142),
	[2955] = Vector3.new(275, 70, 142),
	[2956] = Vector3.new(251, 20, 61),
	[2957] = Vector3.new(252, 20, 49),
	[2958] = Vector3.new(254, 20, 37),
	[2959] = Vector3.new(258, 29, 36),
	[2960] = Vector3.new(266, 29, 37),
	[2961] = Vector3.new(266, 29, 49),
	[2962] = Vector3.new(279, 29, 49),
	[2963] = Vector3.new(279, 29, 37),
	[2964] = Vector3.new(294, 37, 49),
	[2965] = Vector3.new(294, 37, 37),
	[2966] = Vector3.new(314, 37, 49),
	[2967] = Vector3.new(314, 37, 37),
	[2968] = Vector3.new(-124, 20, 20),
	[2969] = Vector3.new(-106, 33, -23),
	[2970] = Vector3.new(-115, 33, -23),
	[2971] = Vector3.new(-122, 33, -23),
	[2972] = Vector3.new(-130, 33, -23),
	[2973] = Vector3.new(-129, 33, -34),
	[2974] = Vector3.new(-122, 33, -34),
	[2975] = Vector3.new(-115, 33, -34),
	[2976] = Vector3.new(-106, 33, -34),
	[2977] = Vector3.new(-129, 28, -13),
	[2978] = Vector3.new(-118, 26, -14),
	[2979] = Vector3.new(-112, 25, -13),
	[2980] = Vector3.new(-113, 20, -4),
	[2981] = Vector3.new(163, 20, 50),
	[2982] = Vector3.new(107, 22, -64),
	[2983] = Vector3.new(69, 19, 48),
	[2984] = Vector3.new(62, 19, 52),
	[2985] = Vector3.new(66, 19, 62),
	[2986] = Vector3.new(52, 19, 56),
	[2987] = Vector3.new(72, 19, 61),
	[2988] = Vector3.new(37, 19, 59),
	[2989] = Vector3.new(31, 19, 53),
	[2990] = Vector3.new(284, 66, -72),
	[2991] = Vector3.new(284, 88, -51),
	[2992] = Vector3.new(284, 88, -46),
	[2993] = Vector3.new(284, 6, -46),
	[2994] = Vector3.new(403, 6, -37),
	[2995] = Vector3.new(166, 67, -158),
	[2996] = Vector3.new(166, 66, -68),
	[2997] = Vector3.new(148, 66, -68),
	[2998] = Vector3.new(223, 66, -154),
	[2999] = Vector3.new(234, 66, -154),
	[3000] = Vector3.new(247, 66, -154),
	[3001] = Vector3.new(260, 66, -154),
	[3002] = Vector3.new(273, 66, -154),
	[3003] = Vector3.new(286, 66, -154),
	[3004] = Vector3.new(299, 66, -154),
	[3005] = Vector3.new(312, 66, -154),
	[3006] = Vector3.new(325, 66, -154),
	[3007] = Vector3.new(338, 66, -154),
	[3008] = Vector3.new(310, 66, -142),
	[3009] = Vector3.new(326, 66, -142),
	[3010] = Vector3.new(342, 66, -142),
	[3011] = Vector3.new(296, 66, -133),
	[3012] = Vector3.new(296, 66, -120),
	[3013] = Vector3.new(296, 66, -107),
	[3014] = Vector3.new(296, 66, -94),
	[3015] = Vector3.new(296, 66, -81),
	[3016] = Vector3.new(296, 66, -72),
	[3017] = Vector3.new(272, 66, -72),
	[3018] = Vector3.new(272, 66, -62),
	[3019] = Vector3.new(279, 66, -62),
	[3020] = Vector3.new(302, 66, -35),
	[3021] = Vector3.new(283, 66, -35),
	[3022] = Vector3.new(261, 66, -36),
	[3023] = Vector3.new(261, 66, -53),
	[3024] = Vector3.new(302, 66, -62),
	[3025] = Vector3.new(293, 82, -45),
	[3026] = Vector3.new(270, 82, -45),
	[3027] = Vector3.new(342, 66, -126),
	[3028] = Vector3.new(342, 66, -112),
	[3029] = Vector3.new(359, 66, -126),
	[3030] = Vector3.new(359, 66, -112),
	[3031] = Vector3.new(374, 66, -106),
	[3032] = Vector3.new(374, 66, -84),
	[3033] = Vector3.new(395, 66, -71),
	[3034] = Vector3.new(418, 66, -74),
	[3035] = Vector3.new(431, 70, -81),
	[3036] = Vector3.new(310, 74, -120),
	[3037] = Vector3.new(326, 74, -120),
	[3038] = Vector3.new(326, 79, -104),
	[3039] = Vector3.new(310, 79, -104),
	[3040] = Vector3.new(310, 84, -90),
	[3041] = Vector3.new(326, 84, -90),
	[3042] = Vector3.new(326, 89, -75),
	[3043] = Vector3.new(310, 89, -75),
	[3044] = Vector3.new(310, 94, -60),
	[3045] = Vector3.new(326, 94, -60),
	[3046] = Vector3.new(326, 99, -45),
	[3047] = Vector3.new(310, 99, -45),
	[3048] = Vector3.new(310, 103, -28),
	[3049] = Vector3.new(326, 103, -28),
	[3050] = Vector3.new(336, 91, -76),
	[3051] = Vector3.new(336, 91, -90),
	[3052] = Vector3.new(349, 92, -84),
	[3053] = Vector3.new(364, 91, -76),
	[3054] = Vector3.new(363, 92, -90),
	[3055] = Vector3.new(349, 91, -98),
	[3056] = Vector3.new(326, 103, -18),
	[3057] = Vector3.new(310, 103, -18),
	[3058] = Vector3.new(310, 103, -5),
	[3059] = Vector3.new(326, 103, -5),
	[3060] = Vector3.new(287, 103, -25),
	[3061] = Vector3.new(287, 103, -14),
	[3062] = Vector3.new(287, 103, -2),
	[3063] = Vector3.new(275, 103, 0),
	[3064] = Vector3.new(263, 103, 0),
	[3065] = Vector3.new(285, 103, 12),
	[3066] = Vector3.new(275, 103, 12),
	[3067] = Vector3.new(263, 103, 12),
	[3068] = Vector3.new(284, 103, 26),
	[3069] = Vector3.new(275, 103, 26),
	[3070] = Vector3.new(263, 103, 26),
	[3071] = Vector3.new(275, 109, -10),
	[3072] = Vector3.new(275, 110, -30),
	[3073] = Vector3.new(264, 110, -30),
	[3074] = Vector3.new(265, 109, -11),
	[3075] = Vector3.new(264, 110, -21),
	[3076] = Vector3.new(314, 133, 4),
	[3077] = Vector3.new(314, 135, 31),
	[3078] = Vector3.new(296, 122, 12),
	[3079] = Vector3.new(296, 122, 39),
	[3080] = Vector3.new(329, 69, -184),
	[3081] = Vector3.new(329, 72, -199),
	[3082] = Vector3.new(365, 93, -215),
	[3083] = Vector3.new(370, 85, -240),
	[3084] = Vector3.new(372, 88, -250),
	[3085] = Vector3.new(374, 88, -269),
	[3086] = Vector3.new(392, 88, -271),
	[3087] = Vector3.new(411, 88, -273),
	[3088] = Vector3.new(430, 88, -275),
	[3089] = Vector3.new(447, 88, -276),
	[3090] = Vector3.new(394, 88, -259),
	[3091] = Vector3.new(413, 88, -259),
	[3092] = Vector3.new(436, 88, -259),
	[3093] = Vector3.new(478, 88, -253),
	[3094] = Vector3.new(487, 88, -240),
	[3095] = Vector3.new(443, 101, -288),
	[3096] = Vector3.new(421, 101, -286),
	[3097] = Vector3.new(400, 101, -284),
	[3098] = Vector3.new(387, 101, -283),
	[3099] = Vector3.new(402, 101, -302),
	[3100] = Vector3.new(384, 101, -323),
	[3101] = Vector3.new(404, 117, -316),
	[3102] = Vector3.new(389, 116, -331),
	[3103] = Vector3.new(384, 115, -340),
	[3104] = Vector3.new(401, 116, -358),
	[3105] = Vector3.new(417, 117, -374),
	[3106] = Vector3.new(432, 117, -389),
	[3107] = Vector3.new(448, 117, -405),
	[3108] = Vector3.new(455, 123, -413),
	[3109] = Vector3.new(461, 130, -408),
	[3110] = Vector3.new(462, 130, -381),
	[3111] = Vector3.new(402, 130, -334),
	[3112] = Vector3.new(417, 130, -353),
	[3113] = Vector3.new(432, 130, -372),
	[3114] = Vector3.new(447, 130, -391),
	[3115] = Vector3.new(417, 130, -323),
	[3116] = Vector3.new(423, 131, -333),
	[3117] = Vector3.new(431, 130, -314),
	[3118] = Vector3.new(485, 130, -406),
	[3119] = Vector3.new(457, 130, -356),
	[3120] = Vector3.new(445, 133, -303),
	[3121] = Vector3.new(444, 130, -338),
	[3122] = Vector3.new(447, 130, -332),
	[3123] = Vector3.new(460, 137, -320),
	[3124] = Vector3.new(461, 137, -313),
	[3125] = Vector3.new(494, 138, -345),
	[3126] = Vector3.new(504, 138, -324),
	[3127] = Vector3.new(496, 138, -365),
	[3128] = Vector3.new(523, 138, -316),
	[3129] = Vector3.new(554, 142, -363),
	[3130] = Vector3.new(535, 138, -384),
	[3131] = Vector3.new(464, 130, -295),
	[3132] = Vector3.new(475, 130, -289),
	[3133] = Vector3.new(514, 130, -276),
	[3134] = Vector3.new(562, 130, -300),
	[3135] = Vector3.new(609, 130, -324),
	[3136] = Vector3.new(613, 123, -332),
	[3137] = Vector3.new(609, 112, -340),
	[3138] = Vector3.new(600, 104, -352),
	[3139] = Vector3.new(599, 104, -362),
	[3140] = Vector3.new(617, 104, -372),
	[3141] = Vector3.new(603, 104, -382),
	[3142] = Vector3.new(-304, 66, -65),
	[3143] = Vector3.new(-396, 66, -107),
	[3144] = Vector3.new(-402, 66, -96),
	[3145] = Vector3.new(-447, 68, -103),
	[3146] = Vector3.new(-422, 68, -91),
	[3147] = Vector3.new(-405, 79, -110),
	[3148] = Vector3.new(-411, 79, -110),
	[3149] = Vector3.new(-424, 79, -110),
	[3150] = Vector3.new(-437, 79, -110),
	[3151] = Vector3.new(-416, 79, -102),
	[3152] = Vector3.new(-407, 88, -206),
	[3153] = Vector3.new(-418, 88, -206),
	[3154] = Vector3.new(-407, 88, -219),
	[3155] = Vector3.new(-418, 88, -219),
	[3156] = Vector3.new(-428, 89, -225),
	[3157] = Vector3.new(-417, 89, -233),
	[3158] = Vector3.new(-415, 89, -246),
	[3159] = Vector3.new(-423, 96, -247),
	[3160] = Vector3.new(-424, 96, -235),
	[3161] = Vector3.new(-431, 96, -236),
	[3162] = Vector3.new(-433, 96, -245),
	[3163] = Vector3.new(-441, 103, -233),
	[3164] = Vector3.new(-436, 103, -206),
	[3165] = Vector3.new(-432, 110, -196),
	[3166] = Vector3.new(-406, 110, -196),
	[3167] = Vector3.new(-194, 87, -224),
	[3168] = Vector3.new(-141, 110, -224),
	[3169] = Vector3.new(-116, 118, -224),
	[3170] = Vector3.new(-117, 118, -186),
	[3171] = Vector3.new(-117, 118, -169),
	[3172] = Vector3.new(-95, 118, -166),
	[3173] = Vector3.new(-87, 118, -147),
	[3174] = Vector3.new(-87, 118, -95),
	[3175] = Vector3.new(-79, 118, -86),
	[3176] = Vector3.new(-103, 119, -81),
	[3177] = Vector3.new(17, 148, -83),
	[3178] = Vector3.new(84, 176, -81),
	[3179] = Vector3.new(99, 177, -71),
	[3180] = Vector3.new(45, 161, -71),
	[3181] = Vector3.new(17, 148, -71),
	[3182] = Vector3.new(-34, 125, -71),
	[3183] = Vector3.new(17, 148, -60),
	[3184] = Vector3.new(17, 88, -60),
	[3185] = Vector3.new(-88, 118, -125),
	[3186] = Vector3.new(-97, 127, -103),
	[3187] = Vector3.new(-97, 127, -122),
	[3188] = Vector3.new(-105, 128, -114),
	[3189] = Vector3.new(-118, 127, -114),
	[3190] = Vector3.new(-113, 119, -81),
	[3191] = Vector3.new(-113, 119, -71),
	[3192] = Vector3.new(-103, 119, -71),
	[3193] = Vector3.new(-454, 66, -8),
	[3194] = Vector3.new(-454, 66, 6),
	[3195] = Vector3.new(-365, 68, -66),
	[3196] = Vector3.new(-360, 68, -55),
	[3197] = Vector3.new(-358, 68, 55),
	[3198] = Vector3.new(-358, 68, 73),
	[3199] = Vector3.new(-378, 68, 70),
	[3200] = Vector3.new(-414, 63, 81),
	[3201] = Vector3.new(-327, 68, -70),
	[3202] = Vector3.new(-351, 68, -69),
	[3203] = Vector3.new(-317, 68, -65),
	[3204] = Vector3.new(-328, 54, -26),
	[3205] = Vector3.new(-328, 36, 21),
	[3206] = Vector3.new(-328, 20, 77),
	[3207] = Vector3.new(-350, 54, -26),
	[3208] = Vector3.new(-350, 36, 21),
	[3209] = Vector3.new(-350, 20, 77),
	[3210] = Vector3.new(-445, 42, 111),
	[3211] = Vector3.new(-392, 20, 111),
	[3212] = Vector3.new(-392, 20, 97),
	[3213] = Vector3.new(-419, 25, 103),
	[3214] = Vector3.new(-420, 23, 154),
	[3215] = Vector3.new(-420, 25, 140),
	[3216] = Vector3.new(-435, 41, 131),
	[3217] = Vector3.new(-436, 37, 157),
	[3218] = Vector3.new(-460, 41, 132),
	[3219] = Vector3.new(-472, 47, 130),
	[3220] = Vector3.new(-474, 60, 112),
	[3221] = Vector3.new(-449, 41, 143),
	[3222] = Vector3.new(-477, 48, 143),
	[3223] = Vector3.new(-446, 37, 160),
	[3224] = Vector3.new(-462, 37, 158),
	[3225] = Vector3.new(-483, 37, 162),
	[3226] = Vector3.new(-446, 30, 172),
	[3227] = Vector3.new(-464, 30, 168),
	[3228] = Vector3.new(-491, 30, 172),
	[3229] = Vector3.new(-456, 30, 165),
	[3230] = Vector3.new(-429, 30, 95),
	[3231] = Vector3.new(-439, 37, 91),
	[3232] = Vector3.new(-450, 37, 86),
	[3233] = Vector3.new(-464, 37, 86),
	[3234] = Vector3.new(-483, 37, 83),
	[3235] = Vector3.new(-426, 30, 85),
	[3236] = Vector3.new(-414, 26, 90),
	[3237] = Vector3.new(-407, 26, 126),
	[3238] = Vector3.new(-438, 30, 79),
	[3239] = Vector3.new(-458, 30, 81),
	[3240] = Vector3.new(-468, 30, 81),
	[3241] = Vector3.new(-263, 18, 159),
	[3242] = Vector3.new(-263, 18, 174),
	[3243] = Vector3.new(-278, 18, 174),
	[3244] = Vector3.new(-263, 18, 189),
	[3245] = Vector3.new(-278, 18, 189),
	[3246] = Vector3.new(-263, 18, 204),
	[3247] = Vector3.new(-278, 18, 204),
	[3248] = Vector3.new(-263, 18, 219),
	[3249] = Vector3.new(-278, 18, 219),
	[3250] = Vector3.new(-263, 18, 234),
	[3251] = Vector3.new(-278, 18, 234),
	[3252] = Vector3.new(-285, 18, 189),
	[3253] = Vector3.new(-285, 18, 204),
	[3254] = Vector3.new(-285, 18, 221),
	[3255] = Vector3.new(-268, 18, 247),
	[3256] = Vector3.new(-262, 18, 245),
	[3257] = Vector3.new(-268, 27, 262),
	[3258] = Vector3.new(-249, 27, 270),
	[3259] = Vector3.new(-251, 27, 253),
	[3260] = Vector3.new(-282, 20, 245),
	[3261] = Vector3.new(-263, 30, 134),
	[3262] = Vector3.new(-263, 50, 88),
	[3263] = Vector3.new(-238, 34, 77),
	[3264] = Vector3.new(-206, 34, 77),
	[3265] = Vector3.new(-194, 29, 63),
	[3266] = Vector3.new(-269, 51, 70),
	[3267] = Vector3.new(-275, 51, 58),
	[3268] = Vector3.new(-293, 51, 52),
	[3269] = Vector3.new(-312, 51, 52),
	[3270] = Vector3.new(-312, 69, 36),
	[3271] = Vector3.new(-315, 68, 5),
	[3272] = Vector3.new(-308, 68, 5),
	[3273] = Vector3.new(-280, 74, 0),
	[3274] = Vector3.new(-268, 74, 0),
	[3275] = Vector3.new(-251, 55, -1),
	[3276] = Vector3.new(-228, 55, -1),
	[3277] = Vector3.new(-260, 45, -52),
	[3278] = Vector3.new(-260, 45, -23),
	[3279] = Vector3.new(-260, 45, 3),
	[3280] = Vector3.new(-259, 45, 23),
	[3281] = Vector3.new(-267, 51, 81),
	[3282] = Vector3.new(-276, 51, 74),
	[3283] = Vector3.new(-287, 51, 73),
	[3284] = Vector3.new(-298, 51, 80),
	[3285] = Vector3.new(-311, 51, 80),
	[3286] = Vector3.new(-306, 68, -13),
	[3287] = Vector3.new(-298, 74, 4),
	[3288] = Vector3.new(-285, 74, 22),
	[3289] = Vector3.new(-317, 68, -26),
	[3290] = Vector3.new(-339, 44, 271),
	[3291] = Vector3.new(-321, 44, 271),
	[3292] = Vector3.new(-339, 66, 253),
	[3293] = Vector3.new(-397, 28, 128),
	[3294] = Vector3.new(-353, 73, 222),
	[3295] = Vector3.new(-353, 73, 213),
	[3296] = Vector3.new(-353, 73, 204),
	[3297] = Vector3.new(-184, 28, 53),
	[3298] = Vector3.new(-229, 35, 50),
	[3299] = Vector3.new(-227, 68, -54),
	[3300] = Vector3.new(-318, 51, 45),
	[3301] = Vector3.new(-307, 51, 44),
	[3302] = Vector3.new(-304, 52, 52),
	[3303] = Vector3.new(-340, 46, 256),
	[3304] = Vector3.new(-331, 46, 259),
	[3305] = Vector3.new(-350, 46, 259),
	[3306] = Vector3.new(-467, 47, 125),
	[3307] = Vector3.new(-471, 47, 125),
	[3308] = Vector3.new(-483, 47, 125),
	[3309] = Vector3.new(-483, 47, 130),
	[3310] = Vector3.new(-477, 47, 133),
	[3311] = Vector3.new(-468, 47, 134),
	[3312] = Vector3.new(-471, 116, -71),
	[3313] = Vector3.new(-456, 116, -71),
	[3314] = Vector3.new(-441, 116, -71),
	[3315] = Vector3.new(-426, 116, -71),
	[3316] = Vector3.new(-411, 116, -71),
	[3317] = Vector3.new(-396, 116, -71),
	[3320] = Vector3.new(-471, 116, -56),
	[3321] = Vector3.new(-456, 116, -56),
	[3322] = Vector3.new(-441, 116, -56),
	[3323] = Vector3.new(-426, 116, -56),
	[3324] = Vector3.new(-411, 116, -56),
	[3325] = Vector3.new(-396, 116, -56),
	[3326] = Vector3.new(-381, 116, -56),
	[3328] = Vector3.new(-471, 116, -41),
	[3329] = Vector3.new(-456, 116, -41),
	[3330] = Vector3.new(-441, 116, -41),
	[3331] = Vector3.new(-426, 116, -41),
	[3332] = Vector3.new(-411, 116, -41),
	[3333] = Vector3.new(-396, 116, -41),
	[3334] = Vector3.new(-381, 116, -41),
	[3335] = Vector3.new(-366, 116, -41),
	[3336] = Vector3.new(-471, 116, -26),
	[3337] = Vector3.new(-456, 116, -26),
	[3338] = Vector3.new(-441, 116, -26),
	[3339] = Vector3.new(-426, 116, -26),
	[3340] = Vector3.new(-411, 116, -26),
	[3341] = Vector3.new(-396, 116, -26),
	[3342] = Vector3.new(-381, 116, -26),
	[3343] = Vector3.new(-366, 116, -26),
	[3344] = Vector3.new(-471, 116, -11),
	[3345] = Vector3.new(-456, 116, -11),
	[3346] = Vector3.new(-441, 116, -11),
	[3347] = Vector3.new(-426, 116, -11),
	[3348] = Vector3.new(-411, 116, -11),
	[3349] = Vector3.new(-396, 116, -11),
	[3350] = Vector3.new(-381, 116, -11),
	[3351] = Vector3.new(-366, 116, -11),
	[3352] = Vector3.new(-471, 116, 4),
	[3353] = Vector3.new(-456, 116, 4),
	[3354] = Vector3.new(-441, 116, 4),
	[3355] = Vector3.new(-426, 116, 4),
	[3356] = Vector3.new(-411, 116, 4),
	[3357] = Vector3.new(-396, 116, 4),
	[3358] = Vector3.new(-381, 116, 4),
	[3359] = Vector3.new(-366, 116, 4),
	[3360] = Vector3.new(-471, 116, 19),
	[3361] = Vector3.new(-456, 116, 19),
	[3362] = Vector3.new(-441, 116, 19),
	[3363] = Vector3.new(-426, 116, 19),
	[3364] = Vector3.new(-411, 116, 19),
	[3365] = Vector3.new(-396, 116, 19),
	[3366] = Vector3.new(-381, 116, 19),
	[3367] = Vector3.new(-366, 116, 19),
	[3368] = Vector3.new(-471, 116, 34),
	[3370] = Vector3.new(-441, 116, 34),
	[3371] = Vector3.new(-426, 116, 34),
	[3372] = Vector3.new(-411, 116, 34),
	[3373] = Vector3.new(-396, 116, 34),
	[3374] = Vector3.new(-381, 116, 34),
	[3375] = Vector3.new(-366, 116, 34),
	[3376] = Vector3.new(-471, 116, 49),
	[3377] = Vector3.new(-456, 116, 49),
	[3378] = Vector3.new(-441, 116, 49),
	[3379] = Vector3.new(-426, 116, 49),
	[3380] = Vector3.new(-411, 116, 49),
	[3381] = Vector3.new(-396, 116, 49),
	[3382] = Vector3.new(-381, 116, 49),
	[3383] = Vector3.new(-366, 116, 49),
	[3384] = Vector3.new(-471, 116, 64),
	[3385] = Vector3.new(-456, 116, 64),
	[3386] = Vector3.new(-441, 116, 64),
	[3387] = Vector3.new(-426, 116, 64),
	[3388] = Vector3.new(-411, 116, 64),
	[3389] = Vector3.new(-396, 116, 64),
	[3390] = Vector3.new(-381, 116, 64),
	[3392] = Vector3.new(-463, 116, 40),
	[3393] = Vector3.new(-451, 116, 28),
	[3394] = Vector3.new(-457, 116, 33),
	[3395] = Vector3.new(16, 176, -88),
	[3396] = Vector3.new(-17, 176, -179),
	[3397] = Vector3.new(-39, 177, -189),
	[3398] = Vector3.new(-4, 176, -189),
	[3399] = Vector3.new(-51, 184, -210),
	[3400] = Vector3.new(-29, 184, -210),
	[3401] = Vector3.new(-2, 184, -210),
	[3402] = Vector3.new(-2, 184, -224),
	[3403] = Vector3.new(-34, 184, -227),
	[3404] = Vector3.new(-11, 184, -238),
	[3405] = Vector3.new(-39, 194, -241),
	[3406] = Vector3.new(-38, 206, -250),
	[3407] = Vector3.new(-130, 232, -250),
	[3408] = Vector3.new(-340, 134, -250),
	[3409] = Vector3.new(-340, 132, -265),
	[3410] = Vector3.new(-340, 132, -292),
	[3411] = Vector3.new(-340, 132, -301),
	[3412] = Vector3.new(-340, 132, -338),
	[3413] = Vector3.new(-340, 132, -349),
	[3414] = Vector3.new(-340, 132, -380),
	[3415] = Vector3.new(-20, 176, -188),
	[3416] = Vector3.new(-25, 176, -198),
	[3417] = Vector3.new(10, 179, -232),
	[3418] = Vector3.new(10, 179, -208),
	[3419] = Vector3.new(142, 182, -219),
	[3420] = Vector3.new(125, 182, -232),
	[3421] = Vector3.new(201, 162, -199),
	[3422] = Vector3.new(132, 170, -179),
	[3423] = Vector3.new(132, 170, -187),
	[3424] = Vector3.new(144, 169, -182),
	[3425] = Vector3.new(153, 160, -185),
	[3426] = Vector3.new(163, 160, -154),
	[3427] = Vector3.new(200, 160, -162),
	[3428] = Vector3.new(225, 160, -196),
	[3429] = Vector3.new(147, 160, -162),
	[3430] = Vector3.new(49, 229, -408),
	[3431] = Vector3.new(44, 232, -418),
	[3432] = Vector3.new(23, 229, -409),
	[3433] = Vector3.new(21, 232, -418),
	[3434] = Vector3.new(94, 229, -424),
	[3435] = Vector3.new(140, 229, -455),
	[3436] = Vector3.new(152, 231, -450),
	[3437] = Vector3.new(163, 231, -444),
	[3438] = Vector3.new(173, 241, -429),
	[3439] = Vector3.new(182, 241, -422),
	[3440] = Vector3.new(187, 248, -398),
	[3441] = Vector3.new(187, 248, -387),
	[3442] = Vector3.new(186, 256, -368),
	[3443] = Vector3.new(185, 256, -354),
	[3444] = Vector3.new(184, 263, -340),
	[3445] = Vector3.new(179, 263, -329),
	[3446] = Vector3.new(172, 273, -318),
	[3447] = Vector3.new(163, 273, -309),
	[3448] = Vector3.new(154, 279, -295),
	[3449] = Vector3.new(144, 279, -289),
	[3450] = Vector3.new(131, 285, -277),
	[3451] = Vector3.new(119, 285, -278),
	[3452] = Vector3.new(90, 310, -284),
	[3453] = Vector3.new(34, 304, -298),
	[3454] = Vector3.new(-18, 310, -283),
	[3455] = Vector3.new(-17, 313, -270),
	[3456] = Vector3.new(34, 304, -325),
	[3457] = Vector3.new(35, 199, -330),
	[3458] = Vector3.new(21, 192, -300),
	[3459] = Vector3.new(11, 195, -301),
	[3460] = Vector3.new(-46, 195, -303),
	[3461] = Vector3.new(-86, 183, -323),
	[3462] = Vector3.new(-92, 183, -296),
	[3463] = Vector3.new(-60, 183, -305),
	[3464] = Vector3.new(33, 236, -512),
	[3465] = Vector3.new(-494, 52, 410),
	[3466] = Vector3.new(-300, 17, 343),
	[3467] = Vector3.new(-324, 33, 349),
	[3468] = Vector3.new(-413, 50, 412),
	[3469] = Vector3.new(-434, 50, 407),
	[3470] = Vector3.new(-380, 72, 458),
	[3471] = Vector3.new(-381, 72, 446),
	[3472] = Vector3.new(-406, 50, 387),
	[3473] = Vector3.new(-320, 95, 471),
	[3474] = Vector3.new(-320, 95, 481),
	[3475] = Vector3.new(-320, 95, 491),
	[3476] = Vector3.new(-320, 95, 501),
	[3477] = Vector3.new(-320, 95, 511),
	[3478] = Vector3.new(-328, 95, 471),
	[3479] = Vector3.new(-328, 95, 481),
	[3480] = Vector3.new(-328, 95, 491),
	[3481] = Vector3.new(-328, 95, 501),
	[3482] = Vector3.new(-328, 95, 511),
	[3483] = Vector3.new(-328, 95, 521),
	[3484] = Vector3.new(-336, 95, 471),
	[3485] = Vector3.new(-336, 95, 481),
	[3486] = Vector3.new(-336, 95, 491),
	[3487] = Vector3.new(-336, 95, 501),
	[3488] = Vector3.new(-336, 95, 511),
	[3489] = Vector3.new(-336, 95, 521),
	[3490] = Vector3.new(-344, 95, 471),
	[3491] = Vector3.new(-344, 95, 481),
	[3492] = Vector3.new(-344, 95, 491),
	[3493] = Vector3.new(-344, 95, 501),
	[3494] = Vector3.new(-344, 95, 511),
	[3495] = Vector3.new(-344, 95, 521),
	[3496] = Vector3.new(-352, 95, 471),
	[3497] = Vector3.new(-352, 95, 481),
	[3498] = Vector3.new(-352, 95, 491),
	[3499] = Vector3.new(-352, 95, 501),
	[3500] = Vector3.new(-352, 95, 511),
	[3501] = Vector3.new(-352, 95, 521),
	[3502] = Vector3.new(-360, 95, 471),
	[3503] = Vector3.new(-360, 95, 481),
	[3504] = Vector3.new(-360, 95, 491),
	[3505] = Vector3.new(-360, 95, 501),
	[3506] = Vector3.new(-360, 95, 511),
	[3507] = Vector3.new(-360, 95, 521),
	[3508] = Vector3.new(-368, 95, 471),
	[3509] = Vector3.new(-368, 95, 481),
	[3510] = Vector3.new(-368, 95, 491),
	[3511] = Vector3.new(-368, 95, 501),
	[3512] = Vector3.new(-368, 95, 511),
	[3513] = Vector3.new(-376, 95, 471),
	[3514] = Vector3.new(-376, 95, 481),
	[3515] = Vector3.new(-376, 95, 491),
	[3516] = Vector3.new(-376, 95, 501),
	[3517] = Vector3.new(-376, 95, 511),
	[3518] = Vector3.new(-384, 95, 471),
	[3519] = Vector3.new(-384, 95, 481),
	[3520] = Vector3.new(-384, 95, 491),
	[3521] = Vector3.new(-384, 95, 501),
	[3522] = Vector3.new(-392, 95, 471),
	[3523] = Vector3.new(-392, 95, 481),
	[3524] = Vector3.new(-392, 95, 491),
	[3525] = Vector3.new(-392, 95, 501),
	[3526] = Vector3.new(-400, 95, 471),
	[3527] = Vector3.new(-400, 95, 481),
	[3528] = Vector3.new(-400, 95, 491),
	[3529] = Vector3.new(-400, 95, 501),
	[3530] = Vector3.new(-408, 95, 471),
	[3531] = Vector3.new(-408, 95, 481),
	[3532] = Vector3.new(-408, 95, 491),
	[3533] = Vector3.new(-416, 95, 471),
	[3534] = Vector3.new(-416, 95, 481),
	[3535] = Vector3.new(-416, 95, 491),
	[3536] = Vector3.new(-424, 95, 471),
	[3537] = Vector3.new(-424, 95, 481),
	[3538] = Vector3.new(-432, 95, 471),
	[3539] = Vector3.new(-432, 95, 481),
	[3540] = Vector3.new(-344, 95, 528),
	[3541] = Vector3.new(-433, 109, 604),
	[3542] = Vector3.new(-433, 109, 594),
	[3543] = Vector3.new(-433, 109, 584),
	[3544] = Vector3.new(-433, 109, 574),
	[3545] = Vector3.new(-433, 109, 564),
	[3546] = Vector3.new(-433, 109, 554),
	[3547] = Vector3.new(-433, 109, 544),
	[3548] = Vector3.new(-433, 109, 534),
	[3549] = Vector3.new(-433, 109, 524),
	[3550] = Vector3.new(-433, 109, 514),
	[3551] = Vector3.new(-433, 109, 504),
	[3552] = Vector3.new(-433, 109, 494),
	[3553] = Vector3.new(-423, 109, 604),
	[3554] = Vector3.new(-423, 109, 594),
	[3555] = Vector3.new(-423, 109, 584),
	[3556] = Vector3.new(-423, 109, 574),
	[3557] = Vector3.new(-423, 109, 564),
	[3558] = Vector3.new(-423, 109, 554),
	[3559] = Vector3.new(-423, 109, 544),
	[3560] = Vector3.new(-423, 109, 534),
	[3561] = Vector3.new(-423, 109, 524),
	[3562] = Vector3.new(-423, 109, 514),
	[3563] = Vector3.new(-423, 109, 504),
	[3564] = Vector3.new(-413, 109, 594),
	[3565] = Vector3.new(-413, 109, 584),
	[3566] = Vector3.new(-413, 109, 574),
	[3568] = Vector3.new(-413, 109, 554),
	[3569] = Vector3.new(-413, 109, 544),
	[3570] = Vector3.new(-413, 109, 534),
	[3571] = Vector3.new(-413, 109, 524),
	[3572] = Vector3.new(-413, 109, 514),
	[3573] = Vector3.new(-403, 109, 584),
	[3574] = Vector3.new(-403, 109, 574),
	[3576] = Vector3.new(-403, 109, 554),
	[3577] = Vector3.new(-403, 109, 544),
	[3578] = Vector3.new(-403, 109, 534),
	[3579] = Vector3.new(-403, 109, 524),
	[3580] = Vector3.new(-403, 109, 514),
	[3581] = Vector3.new(-393, 109, 574),
	[3583] = Vector3.new(-393, 109, 554),
	[3584] = Vector3.new(-393, 109, 544),
	[3585] = Vector3.new(-393, 109, 534),
	[3586] = Vector3.new(-393, 109, 524),
	[3587] = Vector3.new(-393, 109, 514),
	[3588] = Vector3.new(-383, 109, 564),
	[3589] = Vector3.new(-383, 109, 554),
	[3590] = Vector3.new(-383, 109, 544),
	[3591] = Vector3.new(-383, 109, 534),
	[3592] = Vector3.new(-383, 109, 524),
	[3593] = Vector3.new(-373, 109, 554),
	[3594] = Vector3.new(-373, 109, 544),
	[3595] = Vector3.new(-373, 109, 534),
	[3596] = Vector3.new(-373, 109, 524),
	[3597] = Vector3.new(-363, 109, 544),
	[3598] = Vector3.new(-363, 109, 534),
	[3599] = Vector3.new(-353, 109, 534),
	[3600] = Vector3.new(-413, 109, 504),
	[3601] = Vector3.new(-184, 72, 509),
	[3602] = Vector3.new(-138, 72, 499),
	[3603] = Vector3.new(-178, 73, 533),
	[3604] = Vector3.new(-368, 81, 459),
	[3605] = Vector3.new(-368, 81, 449),
	[3606] = Vector3.new(-483, 142, 411),
	[3607] = Vector3.new(-543, 123, 462),
	[3608] = Vector3.new(-534, 123, 462),
	[3609] = Vector3.new(-525, 123, 462),
	[3610] = Vector3.new(-516, 123, 462),
	[3611] = Vector3.new(-507, 123, 462),
	[3612] = Vector3.new(-498, 123, 462),
	[3613] = Vector3.new(-489, 123, 462),
	[3614] = Vector3.new(-480, 123, 462),
	[3615] = Vector3.new(-471, 123, 462),
	[3616] = Vector3.new(-462, 123, 462),
	[3617] = Vector3.new(-453, 123, 462),
	[3618] = Vector3.new(-444, 123, 462),
	[3619] = Vector3.new(-204, 17, 370),
	[3620] = Vector3.new(-315, 82, 415),
	[3621] = Vector3.new(-285, 79, 416),
	[3622] = Vector3.new(-370, 88, 436),
	[3623] = Vector3.new(-352, 89, 431),
	[3624] = Vector3.new(-334, 89, 423),
	[3625] = Vector3.new(-335, 88, 406),
	[3626] = Vector3.new(-350, 88, 411),
	[3627] = Vector3.new(-371, 87, 420),
	[3628] = Vector3.new(-378, 81, 410),
	[3629] = Vector3.new(-387, 81, 395),
	[3630] = Vector3.new(-393, 81, 374),
	[3631] = Vector3.new(-398, 92, 361),
	[3632] = Vector3.new(-410, 101, 349),
	[3633] = Vector3.new(-394, 91, 348),
	[3634] = Vector3.new(-394, 90, 308),
	[3635] = Vector3.new(-353, 46, 350),
	[3636] = Vector3.new(-458, 122, 347),
	[3637] = Vector3.new(131, 65, 281),
	[3638] = Vector3.new(142, 65, 270),
	[3639] = Vector3.new(114, 65, 296),
	[3640] = Vector3.new(152, 65, 259),
	[3641] = Vector3.new(121, 65, 259),
	[3642] = Vector3.new(127, 65, 311),
	[3643] = Vector3.new(146, 65, 297),
	[3644] = Vector3.new(129, 65, 335),
	[3645] = Vector3.new(173, 66, 309),
	[3646] = Vector3.new(175, 65, 329),
	[3647] = Vector3.new(157, 65, 345),
	[3648] = Vector3.new(165, 71, 353),
	[3649] = Vector3.new(182, 71, 338),
	[3650] = Vector3.new(192, 71, 351),
	[3651] = Vector3.new(177, 71, 364),
	[3652] = Vector3.new(197, 77, 357),
	[3653] = Vector3.new(183, 77, 370),
	[3654] = Vector3.new(204, 77, 391),
	[3655] = Vector3.new(216, 77, 381),
	[3656] = Vector3.new(221, 84, 387),
	[3657] = Vector3.new(209, 84, 397),
	[3658] = Vector3.new(236, 84, 407),
	[3659] = Vector3.new(228, 84, 414),
	[3660] = Vector3.new(242, 89, 414),
	[3661] = Vector3.new(234, 89, 420),
	[3662] = Vector3.new(252, 91, 435),
	[3663] = Vector3.new(158, 65, 327),
	[3664] = Vector3.new(276, 25251, -715),
	[3665] = Vector3.new(284, 25253, -723),
	[3666] = Vector3.new(277, 25255, -730),
	[3667] = Vector3.new(271, 25257, -725),
	[3668] = Vector3.new(263, 25255, -730),
	[3669] = Vector3.new(256, 25253, -723),
	[3670] = Vector3.new(264, 25251, -714),
	[3671] = Vector3.new(271, 25283, -837),
	[3672] = Vector3.new(271, 25292, -844),
	[3673] = Vector3.new(258, 25285, -846),
	[3674] = Vector3.new(263, 25292, -848),
	[3675] = Vector3.new(285, 25285, -846),
	[3676] = Vector3.new(280, 25292, -848),
	[3677] = Vector3.new(286, 25290, -866),
	[3678] = Vector3.new(258, 25290, -866),
	[3679] = Vector3.new(271, 25292, -866),
}
end a.a8=function()local ab=a.cache.a8 if not ab then ab={c=aa()}a.cache.a8=ab end return ab.c end end do local function aa()a.b()

const ac = a.a7()

const ad= a.a8()
local ae

const af= {
	workspace.Map,
	workspace.Gates,
	workspace:FindFirstChild"Leaderboards",
}

for ag, ah in workspace.Decorations:GetDescendants() do
	if ah:IsA"Model"then
		table.insert(af, ah)
	end
end

const ag = RaycastParams.new()
ag.FilterDescendantsInstances = af
ag.FilterType = Enum.RaycastFilterType.Include

const ah = 100
const ai = ah * ah

const function aj(
	ak,
	b,
	c,
	d
)	
if c == ad then
		const e = ae or ac(ad)
		ae = e

		const f = e(ak, ah, ag, d)
		return f, if f and b then e(b, nil, nil, d) else nil
	end

	local e	
local f = ai

	local g	
local h = math.huge

	for i, j in c do
		if d and d[i] then
			continue
		end

		const k = j - ak
		const l = k:Dot(k)

		if l < f and not workspace:Raycast(ak, k, ag) then
			e = i
			f = l
		end

		if b then
			const m = b - j
			const n = m:Dot(m)

			if n < h then
				g = i
				h = n
			end
		end
	end

	return e, g
end

return aj
end a.a9=function()local ab=a.cache.a9 if not ab then ab={c=aa()}a.cache.a9=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.a()
.LocalPlayer

const ad = a.d()
.Button
const ae = a.C().WalkTo

return function(af)	const ag = ab.Humanoid
	const ah = ab.Root

	const ai = workspace.Toys:FindFirstChild(af)
	const aj = if ai then ai:FindFirstChild"Platform"else nil

	if not ai or not aj or not aj:IsA"BasePart"then
		return false
	end

	const ak = aj.Position
	const b = ah.Position - ak

	if b:Dot(b) > 144 and not ae(ag, ah, ak, 8, true) then
		return false
	end
local c, d =ad("Toys", true, ac, ai)
	if d == "Red" then
		return false
	end

	ad("Toys", nil, ac, ai)
	task.wait(if af == "Red Cannon" then 0.1 else 1)
	return true
end
end a.ba=function()local ab=a.cache.ba if not ab then ab={c=aa()}a.cache.ba=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.a()
.WaitWhile
const ad = a.ba()

const ae = a.C()const af = ae.HorizontalDistanceSquared
const ag = ae.Stopped
const ah = ae.MoveTowardFor
const ai = ae.WaitUntilLanded

return function(aj, ak, b)	
if not ad"Red Cannon"then
		return false
	end

	const c = ab.Character
	const d = ab.Humanoid
	const e = ab.Root

	if b == 0 then
		
		ac(function()
			return af(e.Position, aj) > 16
				and not ag(d)
		end, ak)
	else
		task.wait(ak)

		if ag(d) then
			return false
		end

		d.Jump = true
		d.Jump = false
		d.Jump = true
		d.Jump = false

		if not ah(d, e, aj, b) then
			return false
		end

		d.Jump = true
	end

	return ai(c, d)
end
end a.bb=function()local ab=a.cache.bb if not ab then ab={c=aa()}a.cache.bb=ab end return ab.c end end do local function aa()
const ab = a.f()

const ac = a.C()
const ad = ac.Stopped
const ae = ac.WalkTo
const af = ac.Jump

const ag = Vector3.new(219, 4, 125)
const ah = Vector3.new(227, 4, 120)
const ai = Vector3.new(219, 18, 132)

return function(aj)	
const ak, b = ab.Humanoid, ab.Root
	const c = workspace.Decorations.Misc:FindFirstChild"Blue Flower 5"
	
if not ae(ak, b, if c then ah else ag, 2) then
		return false
	end

	
	task.wait(0.35)
	if ad(ak) then return false end
	af()
	

	if c and not ae(ak, b, ai, 2) then
		return false
	end

	return ae(ak, b, aj, 2)
end
end a.bc=function()local ab=a.cache.bc if not ab then ab={c=aa()}a.cache.bc=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.a()
const ad = ac.RunService.Heartbeat

const ae = a.C()
const af = ae.Stopped

const ag = a.D()
const ah = ag.ShiftLock

const ai = Vector3.new(1, 0, 0)
const aj = Vector3.new(0, 1, -0.5)
const ak = Vector3.new(0, -1, -0.5)
const b = Vector3.new(-340, 132, -378)

const function c(d, e)	
const f, g, h = ab.Character, ab.Humanoid, ab.Root
	task.wait(0.3)

	const i = os.clock() + 1
	while not f:FindFirstChild"Glider"and not af(g) and os.clock() < i do
		g.Jump = true
		ad:Wait()
		g.Jump = false
		ad:Wait()
	end

	if f:FindFirstChild"Glider"then
		if not ae.MoveTowardFor(g, h, d, e) then
			return false
		end

		g.Jump = true
		g.Jump = false
		return ae.WaitUntilLanded(f, g)
	end

	return false
end

const function d(e, f)	
const g = ab.Humanoid
	const h = workspace.CurrentCamera

	if ah(true) then
		h.CFrame = CFrame.fromMatrix(h.CFrame.Position, ai, f)
		task.wait(0.2)

		if not af(g) and ah(false) then
			return c(e, 0.8)
		end
	end

	return false
end

return {
	DiamondGlider = function(e)		
return c(e, 2.6)
	end,
	Diamond1 = function(e)		
return d(e, aj)
	end,
	Diamond2 = function(e)		
return ae.WalkTo(ab.Humanoid, ab.Root, b, 5) and d(e, ak)
	end,
	Diamond3 = function(e)		
return d(e, ak)
	end,
}
end a.bd=function()local ab=a.cache.bd if not ab then ab={c=aa()}a.cache.bd=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = Vector3.new(0, 0, 2)

const ad = a.C()
const ae = ad.Stopped
const af = ad.MoveTowardFor
const ag = ad.Jump
const ah = ad.WaitUntilLanded

const function ai(aj)	
task.wait(0.5)
	return ah(ab.Character, ab.Humanoid)
end

const function aj(ak)	
task.wait(0.2)
	const b, c = ab.Humanoid, ab.Root
	return af(b, c, ak, 0.2) and af(b, c, ak + ac, 0.2)
end

const function ak(b)	
const c, d, e = ab.Character, ab.Humanoid, ab.Root
	task.wait(0.25)

	if ae(d) then
		return false
	end

	ag()
	return af(d, e, b, 1) and ah(c, d)
end

return {
	DropWait = ai,
	TunnelBearDrop = aj,
	Night = ak,
}
end a.be=function()local ab=a.cache.be if not ab then ab={c=aa()}a.cache.be=ab end return ab.c end end do local function aa()
const ab = a.f()

const ac = a.a()
const ad = ac.RunService
const ae = ac.LocalPlayer

const af = a.C()
const ag = af.Stopped
const ah = af.Jump

const function ai(aj)	
ab.Humanoid.Health = 0
	ae.CharacterAdded:Wait()

	task.wait(1)
	return not ag(ab.Humanoid)
end

const function aj(ak, b)	
const c, d = ab.Humanoid, ab.Root
	const e, f, g = ak.X, ak.Y, ak.Z + (if b then 10 else 0)
	const h = os.clock() + 2

	while not ag(c) and os.clock() < h do
		const i = d.Position
		const j = math.abs(i.Y - f)

		const k = e - i.X
		const l = g - i.Z
		const m = k * k + l * l

		if
			b and j < 2 and c:GetState() == Enum.HumanoidStateType.Landed
			or not b and m < 16
		then
			return true
		end

		if b or j > 2 then
			ah()
		end

		c:Move(Vector3.new(k, 0, l).Unit, false)
		ad.PreRender:Wait()
	end

	return false
end

const function ak(b)	
return aj(b, false)
end

const function b(c)	
return aj(c, true)
end

return {
	Reset = ai,
	MultiJump = ak,
	CoconutJump = b,
}
end a.bf=function()local ab=a.cache.bf if not ab then ab={c=aa()}a.cache.bf=ab end return ab.c end end do local function aa()
const ab = a.bb()
const ac = a.ba()




const ad= {
	KingBeetle = a.bc(),
}

const ae = {
a.bd(),
a.be(),
a.bf(),
}

for af, ag in ae do
	for ah, ai in ag do
		ad[ah] = ai
	end
end

const af= {
	BluePortal = "Blue Portal",
	RedPortal = "Red Portal",
	BlueCannon = "Blue Cannon",
	YellowCannon = "Yellow Cannon",
	Slingshot = "Slingshot",
}

const ag= {
	["20BeeGate"] = { Delay = 0.6, Duration = 5 },
	["Badge Guild"] = { Delay = 0.95, Duration = 4.7 },
	["Bamboo Field"] = { Delay = 1.25, Duration = 2 },
	["Blue Flower Field"] = { Delay = 0.7, Duration = 3.3 },
	["Blue HQ"] = { Delay = 0.4, Duration = 4.4 },
	["Brown Bear"] = { Delay = 1.4, Duration = 6 },
	["Cactus Field"] = { Delay = 0.95, Duration = 2.7 },
	["Clover Field"] = { Delay = 0.5, Duration = 4 },
	["Honey Bee"] = { Delay = 1.15, Duration = 6 },
	["Mountain Top Field"] = { Delay = 2.25, Duration = 0 },
	["Mythic Meteor Shower"] = { Delay = 0.95, Duration = 6 },
	["Pine Tree Forest"] = { Delay = 0.925, Duration = 5 },
	["Pineapple Patch"] = { Delay = 1.85, Duration = 3 },
	["Polar Bear"] = { Delay = 1.2, Duration = 1.4 },
	["Pumpkin Patch"] = { Delay = 0.95, Duration = 3.5 },
	["Rose Field"] = { Delay = 0.55, Duration = 3 },
	["Spider Field"] = { Delay = 0.9, Duration = 0.3 },
	["Star Hall"] = { Delay = 0.75, Duration = 4.15 },
	["Strawberry Field"] = { Delay = 0.7, Duration = 1.8 },
	["Stump Field"] = { Delay = 1.85, Duration = 5.4 },
	["Treat Dispenser"] = { Delay = 1.6, Duration = 2.3 },
}



return function(ah, ai)	
const aj = ad[ah]
	if aj then
		return aj(ai)
	end

	const ak = ag[ah]
	if ak then
		return ab(ai, ak.Delay, ak.Duration)
	end

	const b = af[ah]
	if b then
		return ac(b)
	end

	return nil
end
end a.bg=function()local ab=a.cache.bg if not ab then ab={c=aa()}a.cache.bg=ab end return ab.c end end do local function aa()
return {
	{ [8] = "", [2] = "", [2745] = "", [9] = "" },
	{ "", [3] = "", [9] = "", [8] = "", [10] = "" },
	{ [10] = "", [2] = "", [11] = "", [9] = "", [4] = "" },
	{ [12] = "", [10] = "", [11] = "", [5] = "", [3] = "" },
	{ [6] = "", [13] = "", [11] = "", [12] = "", [4] = "" },
	{ [7] = "", [13] = "", [12] = "", [5] = "", [14] = "" },
	{ [6] = "", [14] = "", [13] = "" },
	{ "", "", [9] = "", [15] = "", [2768] = "", [2745] = "", [16] = "" },
	{ "", "", "", [17] = "", [15] = "", [8] = "", [10] = "", [16] = "" },
	{ [17] = "", [9] = "", [16] = "", [2] = "", [3] = "", [11] = "", [18] = "", [4] = "" },
	{ [10] = "", [17] = "", [5] = "", [12] = "", [19] = "", [3] = "", [18] = "", [4] = "" },
	{ [6] = "", [18] = "", [13] = "", [20] = "", [19] = "", [11] = "", [5] = "", [4] = "" },
	{ [12] = "", [19] = "", [7] = "", [14] = "", [21] = "", [20] = "", [5] = "", [6] = "" },
	{ [6] = "", [13] = "", [21] = "", [20] = "", [7] = "" },
	{ [9] = "", [23] = "", [2768] = "", [8] = "", [2745] = "", [22] = "", [16] = "" },
	{ [17] = "", [9] = "", [23] = "", [15] = "", [8] = "", [10] = "", [22] = "", [24] = "" },
	{ [10] = "", [9] = "", [23] = "", [24] = "", [25] = "", [11] = "", [18] = "", [16] = "" },
	{ [17] = "", [24] = "", [12] = "", [25] = "", [19] = "", [11] = "", [26] = "", [10] = "" },
	{ [12] = "", [20] = "", [13] = "", [25] = "", [26] = "", [11] = "", [18] = "", [27] = "" },
	{ [12] = "", [26] = "", [13] = "", [21] = "", [19] = "", [28] = "", [14] = "", [27] = "" },
	{ [28] = "", [13] = "", [20] = "", [14] = "", [27] = "" },
	{ [2763] = "", [15] = "", [2768] = "", [23] = "", [2762] = "", [16] = "" },
	{ [17] = "", [31] = "", [2763] = "", [15] = "", [24] = "", [22] = "", [16] = "" },
	{ [17] = "", [23] = "", [25] = "", [18] = "", [32] = "", [31] = "", [16] = "" },
	{ [32] = "", [31] = "", [19] = "", [24] = "", [26] = "", [33] = "", [18] = "", [17] = "" },
	{ [32] = "", [34] = "", [19] = "", [25] = "", [33] = "", [20] = "", [18] = "", [27] = "" },
	{ [28] = "", [34] = "", [33] = "", [35] = "", [26] = "", [20] = "", [21] = "", [19] = "" },
	{ [34] = "", [35] = "", [21] = "", [20] = "", [27] = "" },
	[31] = { [32] = "", [23] = "", [25] = "", [38] = "", [39] = "", [2763] = "", [24] = "" },
	[32] = { [38] = "", [40] = "", [26] = "", [24] = "", [33] = "", [39] = "", [31] = "", [25] = "" },
	[33] = { [32] = "", [40] = "", [34] = "", [25] = "", [26] = "", [39] = "", [41] = "", [27] = "" },
	[34] = { [28] = "", [42] = "", [40] = "", [35] = "", [33] = "", [26] = "", [41] = "", [27] = "" },
	[35] = { [28] = "", [42] = "", [34] = "", [41] = "", [27] = "" },
	[38] = { [2764] = "", [2765] = "", [2763] = "", [2790] = "", [32] = "", [39] = "", [31] = "", [2791] = "" },
	[39] = { [32] = "", [40] = "", [2790] = "", [33] = "", [38] = "", [2765] = "", [31] = "", [2791] = "" },
	[40] = { [32] = "", [34] = "", [2790] = "", [2788] = "", [33] = "", [39] = "", [41] = "", [2765] = "" },
	[41] = { [2790] = "", [40] = "", [2787] = "", [35] = "", [33] = "", [2788] = "", [34] = "", [42] = "" },
	[42] = { [34] = "", [2787] = "", [35] = "", [41] = "", [2788] = "" },
	[43] = { [50] = "", [49] = "", [44] = "" },
	[44] = { [45] = "", [43] = "", [51] = "", [139] = "", [130] = "", [50] = "", [140] = "" },
	[45] = { [52] = "", [44] = "", [140] = "", [139] = "", [51] = "", [130] = "", [46] = "", [141] = "", [50] = "" },
	[46] = { [45] = "", [51] = "", [53] = "", [142] = "", [47] = "", [52] = "", [141] = "", [140] = "" },
	[47] = { [143] = "", [142] = "", [53] = "", [48] = "", [52] = "", [46] = "", [141] = "", [54] = "" },
	[48] = { [53] = "", [54] = "", [47] = "", [144] = "", [143] = "", [142] = "" },
	[49] = { [43] = "", [56] = "", [2982] = "", [50] = "" },
	[50] = { [43] = "", [56] = "", [51] = "", [45] = "", [57] = "", [49] = "", [44] = "" },
	[51] = { [57] = "", [56] = "", [46] = "", [58] = "", [52] = "", [50] = "", [44] = "", [45] = "" },
	[52] = { [58] = "", [57] = "", [51] = "", [59] = "", [47] = "", [46] = "", [53] = "", [45] = "" },
	[53] = { [59] = "", [60] = "", [58] = "", [54] = "", [47] = "", [52] = "", [48] = "", [46] = "" },
	[54] = { [59] = "", [142] = "", [144] = "", [60] = "", [53] = "", [143] = "", [47] = "", [48] = "" },
	[55] = { [56] = "", [62] = "", [61] = "" },
	[56] = { [57] = "", [55] = "", [51] = "", [62] = "", [63] = "", [50] = "", [49] = "", [61] = "" },
	[57] = { [58] = "", [56] = "", [51] = "", [63] = "", [62] = "", [50] = "", [52] = "", [64] = "" },
	[58] = { [57] = "", [64] = "", [51] = "", [63] = "", [53] = "", [52] = "", [65] = "", [59] = "" },
	[59] = { [58] = "", [60] = "", [53] = "", [54] = "", [66] = "", [65] = "", [64] = "", [52] = "" },
	[60] = { [59] = "", [53] = "", [54] = "", [66] = "", [65] = "" },
	[61] = { [56] = "", [62] = "", [67] = "", [55] = "", [68] = "" },
	[62] = { [57] = "", [56] = "", [69] = "", [68] = "", [63] = "", [67] = "", [55] = "", [61] = "" },
	[63] = { [57] = "", [56] = "", [69] = "", [62] = "", [70] = "", [68] = "", [58] = "", [64] = "" },
	[64] = { [57] = "", [59] = "", [69] = "", [63] = "", [70] = "", [65] = "", [71] = "", [58] = "" },
	[65] = { [58] = "", [64] = "", [70] = "", [60] = "", [71] = "", [72] = "", [66] = "", [59] = "" },
	[66] = { [72] = "", [60] = "", [71] = "", [65] = "", [59] = "" },
	[67] = { [68] = "", [62] = "", [73] = "", [74] = "", [61] = "" },
	[68] = { [73] = "", [63] = "", [69] = "", [62] = "", [75] = "", [67] = "", [74] = "", [61] = "" },
	[69] = { [68] = "", [64] = "", [75] = "", [62] = "", [70] = "", [63] = "", [76] = "", [74] = "" },
	[70] = { [75] = "", [64] = "", [69] = "", [63] = "", [71] = "", [65] = "", [76] = "", [77] = "" },
	[71] = { [72] = "", [64] = "", [76] = "", [66] = "", [70] = "", [65] = "", [77] = "", [78] = "" },
	[72] = { [78] = "", [71] = "", [65] = "", [77] = "", [66] = "" },
	[73] = { [80] = "", [79] = "", [67] = "", [68] = "", [74] = "" },
	[74] = { [81] = "", [69] = "", [75] = "", [68] = "", [79] = "", [73] = "", [80] = "", [67] = "" },
	[75] = { [81] = "", [80] = "", [69] = "", [68] = "", [70] = "", [82] = "", [76] = "", [74] = "" },
	[76] = { [81] = "", [83] = "", [69] = "", [71] = "", [70] = "", [75] = "", [77] = "", [82] = "" },
	[77] = { [78] = "", [83] = "", [71] = "", [72] = "", [70] = "", [84] = "", [76] = "", [82] = "" },
	[78] = { [72] = "", [83] = "", [71] = "", [163] = "", [77] = "", [84] = "" },
	[79] = { [85] = "", [80] = "", [73] = "", [86] = "", [74] = "" },
	[80] = { [81] = "", [85] = "", [75] = "", [87] = "", [79] = "", [73] = "", [86] = "", [74] = "" },
	[81] = { [86] = "", [82] = "", [75] = "", [80] = "", [87] = "", [88] = "", [76] = "", [74] = "" },
	[82] = { [81] = "", [83] = "", [75] = "", [87] = "", [89] = "", [77] = "", [76] = "", [88] = "" },
	[83] = { [78] = "", [90] = "", [88] = "", [84] = "", [89] = "", [76] = "", [77] = "", [82] = "" },
	[84] = { [78] = "", [83] = "", [167] = "", [90] = "", [163] = "", [77] = "", [89] = "" },
	[85] = { [80] = "", [79] = "", [91] = "", [86] = "" },
	[86] = { [85] = "", [93] = "", [81] = "", [80] = "", [79] = "", [87] = "", [92] = "" },
	[87] = { [81] = "", [92] = "", [88] = "", [80] = "", [82] = "", [94] = "", [86] = "", [93] = "" },
	[88] = { [81] = "", [83] = "", [93] = "", [95] = "", [87] = "", [94] = "", [89] = "", [82] = "" },
	[89] = { [94] = "", [83] = "", [88] = "", [96] = "", [90] = "", [95] = "", [84] = "", [82] = "" },
	[90] = { [83] = "", [96] = "", [167] = "", [163] = "", [89] = "", [95] = "", [84] = "", [171] = "" },
	[91] = { [85] = "", [97] = "", [92] = "" },
	[92] = { [99] = "", [98] = "", [87] = "", [91] = "", [86] = "", [93] = "" },
	[93] = { [98] = "", [100] = "", [88] = "", [94] = "", [87] = "", [99] = "", [86] = "", [92] = "" },
	[94] = { [99] = "", [101] = "", [88] = "", [89] = "", [87] = "", [95] = "", [100] = "", [93] = "" },
	[95] = { [102] = "", [101] = "", [88] = "", [96] = "", [89] = "", [94] = "", [90] = "", [100] = "" },
	[96] = { [102] = "", [101] = "", [90] = "", [89] = "", [95] = "", [167] = "", [171] = "" },
	[97] = { [91] = "", [98] = "" },
	[98] = { [97] = "", [93] = "", [99] = "", [92] = "" },
	[99] = { [98] = "", [100] = "", [94] = "", [93] = "", [92] = "" },
	[100] = { [101] = "", [94] = "", [95] = "", [99] = "", [2905] = "", [93] = "" },
	[101] = { [102] = "", [96] = "", [95] = "", [94] = "", [100] = "" },
	[102] = { [96] = "", [95] = "", [101] = "", [171] = "" },
	[103] = { [2462] = "", [112] = "", [104] = "", [113] = "", [2461] = "", [2460] = "" },
	[104] = { [2462] = "", [103] = "", [2461] = "", [113] = "", [105] = "", [114] = "", [112] = "", [2463] = "" },
	[105] = { [2462] = "", [106] = "", [104] = "", [114] = "", [113] = "", [2463] = "", [2464] = "", [115] = "" },
	[106] = { [2465] = "", [114] = "", [2463] = "", [107] = "", [105] = "", [116] = "", [2464] = "", [115] = "" },
	[107] = { [2466] = "", [106] = "", [117] = "", [115] = "", [2465] = "", [116] = "", [2464] = "", [108] = "" },
	[108] = { [2467] = "", [2466] = "", [117] = "", [107] = "", [118] = "", [116] = "", [109] = "", [2465] = "" },
	[109] = { [2468] = "", [119] = "", [110] = "", [2467] = "", [118] = "", [2466] = "", [117] = "", [108] = "" },
	[110] = { [2468] = "", [119] = "", [2467] = "", [118] = "", [2989] = "", [109] = "" },
	[112] = { [122] = "", [104] = "", [113] = "", [121] = "", [103] = "" },
	[113] = { [121] = "", [112] = "", [104] = "", [114] = "", [123] = "", [105] = "", [122] = "", [103] = "" },
	[114] = { [122] = "", [106] = "", [104] = "", [113] = "", [123] = "", [124] = "", [105] = "", [115] = "" },
	[115] = { [125] = "", [106] = "", [123] = "", [114] = "", [124] = "", [116] = "", [107] = "", [105] = "" },
	[116] = { [125] = "", [106] = "", [117] = "", [107] = "", [124] = "", [108] = "", [126] = "", [115] = "" },
	[117] = { [125] = "", [126] = "", [127] = "", [107] = "", [118] = "", [116] = "", [109] = "", [108] = "" },
	[118] = { [126] = "", [119] = "", [117] = "", [110] = "", [128] = "", [127] = "", [109] = "", [108] = "" },
	[119] = { [127] = "", [110] = "", [118] = "", [128] = "", [109] = "" },
	[121] = { [112] = "", [131] = "", [113] = "", [130] = "", [122] = "" },
	[122] = { [123] = "", [112] = "", [132] = "", [113] = "", [121] = "", [114] = "", [130] = "", [131] = "" },
	[123] = { [131] = "", [122] = "", [132] = "", [113] = "", [124] = "", [114] = "", [133] = "", [115] = "" },
	[124] = { [125] = "", [134] = "", [132] = "", [114] = "", [133] = "", [116] = "", [123] = "", [115] = "" },
	[125] = { [133] = "", [126] = "", [117] = "", [134] = "", [124] = "", [116] = "", [135] = "", [115] = "" },
	[126] = { [125] = "", [135] = "", [117] = "", [134] = "", [118] = "", [116] = "", [136] = "", [127] = "" },
	[127] = { [135] = "", [126] = "", [136] = "", [119] = "", [118] = "", [128] = "", [137] = "", [117] = "" },
	[128] = { [136] = "", [119] = "", [127] = "", [118] = "", [137] = "" },
	[130] = { [139] = "", [122] = "", [45] = "", [131] = "", [121] = "", [44] = "", [140] = "" },
	[131] = { [139] = "", [122] = "", [132] = "", [123] = "", [121] = "", [141] = "", [130] = "", [140] = "" },
	[132] = { [133] = "", [122] = "", [124] = "", [131] = "", [123] = "", [142] = "", [141] = "", [140] = "" },
	[133] = { [125] = "", [134] = "", [132] = "", [142] = "", [123] = "", [143] = "", [141] = "", [124] = "" },
	[134] = { [125] = "", [135] = "", [142] = "", [143] = "", [133] = "", [144] = "", [126] = "", [124] = "" },
	[135] = { [125] = "", [126] = "", [136] = "", [134] = "", [143] = "", [144] = "", [127] = "" },
	[136] = { [135] = "", [126] = "", [127] = "", [128] = "", [144] = "", [137] = "" },
	[137] = { [127] = "", [128] = "", [136] = "" },
	[139] = { [131] = "", [45] = "", [44] = "", [130] = "", [140] = "" },
	[140] = { [139] = "", [44] = "", [132] = "", [131] = "", [45] = "", [46] = "", [130] = "", [141] = "" },
	[141] = { [45] = "", [47] = "", [132] = "", [131] = "", [133] = "", [46] = "", [142] = "", [140] = "" },
	[142] = { [132] = "", [134] = "", [133] = "", [54] = "", [143] = "", [47] = "", [46] = "", [141] = "", [48] = "" },
	[143] = { [54] = "", [135] = "", [48] = "", [134] = "", [133] = "", [144] = "", [47] = "", [142] = "" },
	[144] = { [48] = "", [135] = "", [136] = "", [134] = "", [54] = "", [143] = "" },
	[146] = { [147] = "", [2983] = "", [2987] = "" },
	[147] = { [290] = "", [295] = "", [146] = "", [2987] = "", [2983] = "", [300] = "" },
	[148] = { [2551] = "", [2553] = "", [2980] = "", [149] = "", [153] = "", [2552] = "", [154] = "" },
	[149] = { [2552] = "", [2968] = "", [2554] = "", [2553] = "", [148] = "", [153] = "", [154] = "" },
	[151] = { [152] = "", [2555] = "", [156] = "", [157] = "", [2546] = "" },
	[152] = { [3297] = "", [1224] = "", [2555] = "", [151] = "", [156] = "", [1213] = "", [157] = "", [2546] = "" },
	[153] = {
		[2552] = "",
		[2393] = "",
		[148] = "",
		[2551] = "",
		[158] = "",
		[2980] = "",
		[149] = "",
		[2553] = "",
		[159] = "",
		[154] = "",
	},
	[154] = { [155] = "", [158] = "", [2968] = "", [159] = "", [149] = "", [153] = "", [148] = "", [160] = "" },
	[155] = { [159] = "", [2968] = "", [156] = "", [161] = "", [160] = "", [154] = "" },
	[156] = { [155] = "", [162] = "", [152] = "", [151] = "", [161] = "", [157] = "", [160] = "" },
	[157] = {
		[1224] = "",
		[151] = "",
		[156] = "",
		[162] = "",
		[152] = "",
		[161] = "",
		[1246] = "",
		[2555] = "",
		[1235] = "",
	},
	[158] = { [159] = "", [2393] = "", [2980] = "", [2392] = "", [153] = "", [2394] = "", [154] = "" },
	[159] = { [155] = "", [158] = "", [2393] = "", [160] = "", [2394] = "", [153] = "", [2395] = "", [154] = "" },
	[160] = { [159] = "", [155] = "", [2396] = "", [2394] = "", [161] = "", [156] = "", [2395] = "", [154] = "" },
	[161] = {
		[155] = "",
		[2405] = "",
		[156] = "",
		[157] = "",
		[160] = "",
		[162] = "",
		[2396] = "",
		[2903] = "",
		[2395] = "",
	},
	[162] = { [2903] = "", [1257] = "", [2396] = "", [1246] = "", [161] = "", [156] = "", [157] = "", [1235] = "" },
	[163] = { [78] = "", [168] = "", [90] = "", [84] = "", [167] = "", [164] = "" },
	[164] = { [163] = "", [169] = "", [168] = "", [165] = "", [167] = "" },
	[165] = { [164] = "", [166] = "", [2904] = "", [168] = "", [169] = "" },
	[166] = {
		[334] = "",
		[169] = "",
		[340] = "",
		[339] = "",
		[335] = "",
		[2904] = "",
		[329] = "",
		[330] = "",
		[345] = "",
		[165] = "",
	},
	[167] = { [164] = "", [163] = "", [96] = "", [168] = "", [90] = "", [172] = "", [84] = "", [171] = "" },
	[168] = { [164] = "", [172] = "", [169] = "", [171] = "", [163] = "", [165] = "", [167] = "", [173] = "" },
	[169] = { [164] = "", [166] = "", [2904] = "", [168] = "", [172] = "", [165] = "", [174] = "", [173] = "" },
	[171] = { [102] = "", [172] = "", [168] = "", [90] = "", [167] = "", [96] = "" },
	[172] = { [169] = "", [168] = "", [173] = "", [167] = "", [171] = "" },
	[173] = { [172] = "", [169] = "", [168] = "", [174] = "" },
	[174] = {
		[169] = "",
		[350] = "",
		[344] = "",
		[173] = "",
		[339] = "",
		[349] = "",
		[335] = "",
		[345] = "",
		[340] = "",
	},
	[176] = { [177] = "", [135] = "", [146] = "", [180] = "", [181] = "" },
	[177] = {
		[147] = "",
		[290] = "",
		[178] = "",
		[146] = "",
		[176] = "",
		[182] = "",
		[137] = "",
		[181] = "",
		[180] = "",
	},
	[178] = { [147] = "", [310] = "", [295] = "", [300] = "", [177] = "", [305] = "", [181] = "", [182] = "" },
	[179] = { [48] = "", [54] = "", [183] = "", [180] = "", [184] = "" },
	[180] = { [177] = "", [179] = "", [176] = "", [183] = "", [185] = "", [181] = "", [184] = "" },
	[181] = { [177] = "", [184] = "", [178] = "", [182] = "", [185] = "", [176] = "", [180] = "", [186] = "" },
	[182] = { [177] = "", [310] = "", [178] = "", [315] = "", [185] = "", [305] = "", [181] = "", [186] = "" },
	[183] = { [179] = "", [188] = "", [54] = "", [66] = "", [60] = "", [180] = "", [184] = "" },
	[184] = { [179] = "", [188] = "", [183] = "", [185] = "", [181] = "", [180] = "", [189] = "" },
	[185] = { [190] = "", [182] = "", [188] = "", [186] = "", [189] = "", [180] = "", [181] = "", [184] = "" },
	[186] = { [315] = "", [310] = "", [182] = "", [189] = "", [190] = "", [185] = "", [181] = "", [320] = "" },
	[188] = { [185] = "", [193] = "", [183] = "", [189] = "", [192] = "", [184] = "" },
	[189] = { [193] = "", [194] = "", [188] = "", [186] = "", [185] = "", [190] = "", [192] = "", [184] = "" },
	[190] = { [185] = "", [194] = "", [193] = "", [320] = "", [189] = "", [325] = "", [315] = "", [186] = "" },
	[192] = { [189] = "", [188] = "", [197] = "", [193] = "", [196] = "" },
	[193] = { [198] = "", [194] = "", [188] = "", [196] = "", [189] = "", [190] = "", [192] = "", [197] = "" },
	[194] = { [198] = "", [320] = "", [193] = "", [190] = "", [189] = "", [330] = "", [197] = "", [325] = "" },
	[195] = { [72] = "", [163] = "", [90] = "", [196] = "", [164] = "", [168] = "", [165] = "", [167] = "", [78] = "" },
	[196] = {
		[163] = "",
		[195] = "",
		[90] = "",
		[164] = "",
		[169] = "",
		[197] = "",
		[168] = "",
		[167] = "",
		[165] = "",
		[192] = "",
		[193] = "",
	},
	[197] = {
		[198] = "",
		[166] = "",
		[193] = "",
		[196] = "",
		[164] = "",
		[2904] = "",
		[168] = "",
		[165] = "",
		[192] = "",
		[194] = "",
	},
	[198] = {
		[166] = "",
		[193] = "",
		[169] = "",
		[335] = "",
		[194] = "",
		[197] = "",
		[165] = "",
		[330] = "",
		[325] = "",
	},
	[199] = { [2728] = "", [200] = "", [207] = "", [208] = "" },
	[200] = { [209] = "", [201] = "", [208] = "", [199] = "", [207] = "" },
	[201] = { [202] = "", [210] = "", [200] = "", [208] = "", [209] = "" },
	[202] = { [209] = "", [210] = "", [201] = "", [211] = "", [203] = "" },
	[203] = { [202] = "", [210] = "", [204] = "", [211] = "", [212] = "" },
	[204] = { [203] = "", [213] = "", [205] = "", [212] = "", [211] = "" },
	[205] = { [214] = "", [204] = "", [212] = "", [206] = "", [213] = "" },
	[206] = { [214] = "", [213] = "", [205] = "" },
	[207] = { [215] = "", [200] = "", [2728] = "", [208] = "", [199] = "", [216] = "" },
	[208] = { [209] = "", [217] = "", [201] = "", [215] = "", [216] = "", [200] = "", [207] = "", [199] = "" },
	[209] = { [202] = "", [217] = "", [201] = "", [216] = "", [200] = "", [208] = "", [210] = "", [218] = "" },
	[210] = { [209] = "", [203] = "", [201] = "", [211] = "", [219] = "", [217] = "", [202] = "", [218] = "" },
	[211] = { [202] = "", [210] = "", [204] = "", [203] = "", [219] = "", [220] = "", [212] = "", [218] = "" },
	[212] = { [205] = "", [203] = "", [204] = "", [211] = "", [219] = "", [220] = "", [213] = "", [221] = "" },
	[213] = { [220] = "", [214] = "", [204] = "", [205] = "", [212] = "", [206] = "", [222] = "", [221] = "" },
	[214] = { [213] = "", [205] = "", [222] = "", [206] = "", [221] = "" },
	[215] = { [223] = "", [224] = "", [216] = "", [207] = "", [208] = "" },
	[216] = { [209] = "", [217] = "", [215] = "", [224] = "", [223] = "", [208] = "", [207] = "", [225] = "" },
	[217] = { [209] = "", [210] = "", [226] = "", [225] = "", [224] = "", [216] = "", [208] = "", [218] = "" },
	[218] = { [209] = "", [217] = "", [226] = "", [211] = "", [219] = "", [225] = "", [227] = "", [210] = "" },
	[219] = { [227] = "", [210] = "", [228] = "", [211] = "", [212] = "", [220] = "", [226] = "", [218] = "" },
	[220] = { [227] = "", [229] = "", [228] = "", [211] = "", [219] = "", [213] = "", [212] = "", [221] = "" },
	[221] = { [228] = "", [229] = "", [213] = "", [230] = "", [212] = "", [220] = "", [214] = "", [222] = "" },
	[222] = { [214] = "", [213] = "", [230] = "", [229] = "", [221] = "" },
	[223] = { [232] = "", [231] = "", [224] = "", [216] = "", [215] = "" },
	[224] = { [231] = "", [223] = "", [215] = "", [225] = "", [217] = "", [216] = "", [233] = "", [232] = "" },
	[225] = { [232] = "", [217] = "", [226] = "", [224] = "", [233] = "", [216] = "", [234] = "", [218] = "" },
	[226] = { [227] = "", [217] = "", [234] = "", [225] = "", [219] = "", [233] = "", [235] = "", [218] = "" },
	[227] = { [234] = "", [236] = "", [226] = "", [228] = "", [219] = "", [220] = "", [235] = "", [218] = "" },
	[228] = { [227] = "", [236] = "", [235] = "", [237] = "", [219] = "", [220] = "", [229] = "", [221] = "" },
	[229] = { [238] = "", [236] = "", [228] = "", [237] = "", [222] = "", [220] = "", [230] = "", [221] = "" },
	[230] = { [229] = "", [237] = "", [222] = "", [238] = "", [221] = "" },
	[231] = { [232] = "", [224] = "", [239] = "", [240] = "", [223] = "" },
	[232] = { [225] = "", [223] = "", [231] = "", [224] = "", [241] = "", [239] = "", [233] = "", [240] = "" },
	[233] = { [240] = "", [232] = "", [234] = "", [224] = "", [241] = "", [226] = "", [242] = "", [225] = "" },
	[234] = { [227] = "", [241] = "", [226] = "", [225] = "", [242] = "", [243] = "", [233] = "", [235] = "" },
	[235] = { [227] = "", [236] = "", [234] = "", [228] = "", [242] = "", [243] = "", [244] = "", [226] = "" },
	[236] = { [227] = "", [229] = "", [228] = "", [237] = "", [243] = "", [244] = "", [245] = "", [235] = "" },
	[237] = { [244] = "", [236] = "", [228] = "", [246] = "", [230] = "", [238] = "", [245] = "", [229] = "" },
	[238] = { [229] = "", [230] = "", [246] = "", [245] = "", [237] = "" },
	[239] = { [240] = "", [231] = "", [247] = "", [232] = "", [248] = "" },
	[240] = { [247] = "", [232] = "", [231] = "", [248] = "", [241] = "", [239] = "", [233] = "", [249] = "" },
	[241] = { [250] = "", [232] = "", [249] = "", [233] = "", [242] = "", [248] = "", [234] = "", [240] = "" },
	[242] = { [250] = "", [249] = "", [234] = "", [233] = "", [241] = "", [243] = "", [251] = "", [235] = "" },
	[243] = { [250] = "", [236] = "", [234] = "", [252] = "", [242] = "", [244] = "", [251] = "", [235] = "" },
	[244] = { [251] = "", [236] = "", [253] = "", [237] = "", [252] = "", [243] = "", [245] = "", [235] = "" },
	[245] = { [252] = "", [236] = "", [253] = "", [237] = "", [238] = "", [244] = "", [254] = "", [246] = "" },
	[246] = { [253] = "", [237] = "", [238] = "", [245] = "", [254] = "" },
	[247] = { [240] = "", [248] = "", [239] = "", [256] = "", [255] = "" },
	[248] = { [255] = "", [240] = "", [249] = "", [247] = "", [241] = "", [239] = "", [257] = "", [256] = "" },
	[249] = { [250] = "", [240] = "", [256] = "", [248] = "", [241] = "", [242] = "", [257] = "", [258] = "" },
	[250] = { [259] = "", [242] = "", [249] = "", [257] = "", [241] = "", [243] = "", [251] = "", [258] = "" },
	[251] = { [250] = "", [258] = "", [244] = "", [259] = "", [242] = "", [243] = "", [252] = "", [260] = "" },
	[252] = { [259] = "", [245] = "", [253] = "", [261] = "", [244] = "", [243] = "", [251] = "", [260] = "" },
	[253] = { [260] = "", [254] = "", [252] = "", [246] = "", [262] = "", [244] = "", [245] = "", [261] = "" },
	[254] = { [253] = "", [246] = "", [262] = "", [245] = "", [261] = "" },
	[255] = { [263] = "", [247] = "", [2727] = "", [248] = "", [264] = "", [256] = "" },
	[256] = {
		[249] = "",
		[248] = "",
		[264] = "",
		[265] = "",
		[2727] = "",
		[257] = "",
		[263] = "",
		[247] = "",
		[255] = "",
	},
	[257] = { [250] = "", [265] = "", [249] = "", [248] = "", [264] = "", [258] = "", [266] = "", [256] = "" },
	[258] = { [250] = "", [265] = "", [249] = "", [257] = "", [267] = "", [251] = "", [266] = "", [259] = "" },
	[259] = { [250] = "", [266] = "", [252] = "", [260] = "", [267] = "", [268] = "", [251] = "", [258] = "" },
	[260] = { [259] = "", [252] = "", [253] = "", [269] = "", [267] = "", [268] = "", [251] = "", [261] = "" },
	[261] = { [268] = "", [254] = "", [253] = "", [270] = "", [262] = "", [252] = "", [269] = "", [260] = "" },
	[262] = { [253] = "", [269] = "", [270] = "", [254] = "", [261] = "" },
	[263] = { [271] = "", [2727] = "", [256] = "", [272] = "", [264] = "", [255] = "" },
	[264] = {
		[263] = "",
		[271] = "",
		[265] = "",
		[2727] = "",
		[257] = "",
		[273] = "",
		[272] = "",
		[256] = "",
		[255] = "",
	},
	[265] = { [272] = "", [274] = "", [258] = "", [257] = "", [266] = "", [273] = "", [264] = "", [256] = "" },
	[266] = { [259] = "", [265] = "", [273] = "", [257] = "", [267] = "", [275] = "", [274] = "", [258] = "" },
	[267] = { [259] = "", [274] = "", [260] = "", [268] = "", [276] = "", [275] = "", [266] = "", [258] = "" },
	[268] = { [259] = "", [276] = "", [261] = "", [277] = "", [267] = "", [275] = "", [269] = "", [260] = "" },
	[269] = { [276] = "", [261] = "", [278] = "", [270] = "", [262] = "", [268] = "", [277] = "", [260] = "" },
	[270] = { [277] = "", [262] = "", [278] = "", [269] = "", [261] = "" },
	[271] = { [264] = "", [263] = "", [272] = "" },
	[272] = { [271] = "", [265] = "", [263] = "", [264] = "", [273] = "" },
	[273] = { [265] = "", [266] = "", [274] = "", [264] = "", [272] = "" },
	[274] = { [265] = "", [267] = "", [275] = "", [266] = "", [273] = "" },
	[275] = { [274] = "", [276] = "", [268] = "", [266] = "", [267] = "" },
	[276] = { [269] = "", [267] = "", [275] = "", [277] = "", [268] = "" },
	[277] = { [270] = "", [276] = "", [268] = "", [278] = "", [269] = "" },
	[278] = { [270] = "", [269] = "", [277] = "" },
	[279] = { [285] = "", [280] = "", [284] = "" },
	[280] = { [285] = "", [281] = "", [286] = "", [279] = "", [284] = "" },
	[281] = { [285] = "", [287] = "", [286] = "", [282] = "", [280] = "" },
	[282] = { [283] = "", [281] = "", [286] = "", [288] = "", [287] = "" },
	[283] = { [288] = "", [287] = "", [2363] = "", [282] = "", [2361] = "" },
	[284] = { [290] = "", [285] = "", [279] = "", [289] = "", [280] = "" },
	[285] = { [291] = "", [290] = "", [279] = "", [281] = "", [286] = "", [289] = "", [280] = "", [284] = "" },
	[286] = { [290] = "", [285] = "", [281] = "", [292] = "", [282] = "", [287] = "", [280] = "", [291] = "" },
	[287] = { [293] = "", [288] = "", [281] = "", [292] = "", [286] = "", [283] = "", [282] = "", [291] = "" },
	[288] = { [2854] = "", [283] = "", [287] = "", [292] = "", [2361] = "", [2363] = "", [293] = "", [282] = "" },
	[289] = { [290] = "", [295] = "", [294] = "", [285] = "", [284] = "" },
	[290] = { [294] = "", [285] = "", [295] = "", [296] = "", [286] = "", [289] = "", [291] = "", [284] = "" },
	[291] = { [295] = "", [290] = "", [287] = "", [292] = "", [286] = "", [297] = "", [285] = "", [296] = "" },
	[292] = { [296] = "", [297] = "", [287] = "", [288] = "", [286] = "", [298] = "", [293] = "", [291] = "" },
	[293] = { [288] = "", [287] = "", [292] = "", [2854] = "", [2363] = "", [297] = "", [298] = "" },
	[294] = { [290] = "", [295] = "", [299] = "", [289] = "", [300] = "" },
	[295] = { [299] = "", [290] = "", [289] = "", [300] = "", [296] = "", [294] = "", [301] = "", [291] = "" },
	[296] = { [300] = "", [290] = "", [295] = "", [292] = "", [302] = "", [297] = "", [301] = "", [291] = "" },
	[297] = { [301] = "", [296] = "", [298] = "", [292] = "", [302] = "", [303] = "", [293] = "", [291] = "" },
	[298] = { [297] = "", [2854] = "", [292] = "", [302] = "", [293] = "", [303] = "" },
	[299] = { [304] = "", [295] = "", [300] = "", [294] = "", [305] = "" },
	[300] = { [304] = "", [296] = "", [295] = "", [299] = "", [306] = "", [294] = "", [301] = "", [305] = "" },
	[301] = { [307] = "", [296] = "", [295] = "", [300] = "", [297] = "", [305] = "", [306] = "", [302] = "" },
	[302] = { [307] = "", [297] = "", [298] = "", [306] = "", [308] = "", [296] = "", [301] = "", [303] = "" },
	[303] = { [307] = "", [297] = "", [298] = "", [308] = "", [302] = "" },
	[304] = { [309] = "", [299] = "", [305] = "", [300] = "", [310] = "" },
	[305] = { [309] = "", [304] = "", [306] = "", [299] = "", [311] = "", [310] = "", [301] = "", [300] = "" },
	[306] = { [307] = "", [310] = "", [312] = "", [300] = "", [311] = "", [305] = "", [301] = "", [302] = "" },
	[307] = { [313] = "", [303] = "", [306] = "", [312] = "", [311] = "", [308] = "", [301] = "", [302] = "" },
	[308] = { [307] = "", [312] = "", [303] = "", [313] = "", [302] = "" },
	[309] = { [310] = "", [314] = "", [305] = "", [315] = "", [304] = "" },
	[310] = { [316] = "", [304] = "", [306] = "", [314] = "", [311] = "", [305] = "", [315] = "", [309] = "" },
	[311] = { [316] = "", [310] = "", [306] = "", [312] = "", [315] = "", [305] = "", [317] = "", [307] = "" },
	[312] = { [307] = "", [316] = "", [306] = "", [308] = "", [311] = "", [313] = "", [317] = "", [318] = "" },
	[313] = { [307] = "", [312] = "", [317] = "", [308] = "", [318] = "" },
	[314] = { [309] = "", [319] = "", [310] = "", [315] = "", [320] = "" },
	[315] = { [316] = "", [309] = "", [314] = "", [319] = "", [311] = "", [321] = "", [310] = "", [320] = "" },
	[316] = { [310] = "", [321] = "", [317] = "", [312] = "", [311] = "", [322] = "", [315] = "", [320] = "" },
	[317] = { [316] = "", [321] = "", [323] = "", [312] = "", [311] = "", [322] = "", [313] = "", [318] = "" },
	[318] = { [323] = "", [312] = "", [322] = "", [313] = "", [317] = "" },
	[319] = { [314] = "", [324] = "", [325] = "", [315] = "", [320] = "" },
	[320] = { [316] = "", [321] = "", [319] = "", [324] = "", [326] = "", [314] = "", [315] = "", [325] = "" },
	[321] = { [316] = "", [325] = "", [317] = "", [327] = "", [326] = "", [322] = "", [315] = "", [320] = "" },
	[322] = { [316] = "", [321] = "", [323] = "", [328] = "", [326] = "", [318] = "", [317] = "", [327] = "" },
	[323] = { [328] = "", [327] = "", [322] = "", [317] = "", [318] = "" },
	[324] = { [319] = "", [329] = "", [330] = "", [320] = "", [325] = "" },
	[325] = { [331] = "", [321] = "", [319] = "", [324] = "", [329] = "", [330] = "", [326] = "", [320] = "" },
	[326] = { [330] = "", [321] = "", [331] = "", [322] = "", [327] = "", [332] = "", [325] = "", [320] = "" },
	[327] = { [331] = "", [321] = "", [333] = "", [328] = "", [323] = "", [322] = "", [326] = "", [332] = "" },
	[328] = { [323] = "", [332] = "", [322] = "", [333] = "", [327] = "" },
	[329] = { [334] = "", [335] = "", [324] = "", [330] = "", [325] = "" },
	[330] = { [334] = "", [331] = "", [335] = "", [324] = "", [329] = "", [336] = "", [326] = "", [325] = "" },
	[331] = { [332] = "", [327] = "", [335] = "", [336] = "", [337] = "", [330] = "", [326] = "", [325] = "" },
	[332] = { [336] = "", [338] = "", [331] = "", [328] = "", [337] = "", [333] = "", [326] = "", [327] = "" },
	[333] = { [328] = "", [337] = "", [332] = "", [338] = "", [327] = "" },
	[334] = { [339] = "", [335] = "", [329] = "", [330] = "", [340] = "" },
	[335] = { [334] = "", [341] = "", [331] = "", [336] = "", [329] = "", [330] = "", [339] = "", [340] = "" },
	[336] = { [331] = "", [341] = "", [335] = "", [342] = "", [337] = "", [330] = "", [332] = "", [340] = "" },
	[337] = { [333] = "", [341] = "", [331] = "", [336] = "", [343] = "", [332] = "", [338] = "", [342] = "" },
	[338] = { [333] = "", [343] = "", [337] = "", [332] = "", [342] = "" },
	[339] = { [334] = "", [345] = "", [344] = "", [335] = "", [340] = "" },
	[340] = { [339] = "", [341] = "", [335] = "", [336] = "", [346] = "", [344] = "", [334] = "", [345] = "" },
	[341] = { [346] = "", [345] = "", [335] = "", [336] = "", [337] = "", [347] = "", [342] = "", [340] = "" },
	[342] = { [346] = "", [341] = "", [343] = "", [336] = "", [337] = "", [348] = "", [338] = "", [347] = "" },
	[343] = { [342] = "", [348] = "", [337] = "", [338] = "", [347] = "" },
	[344] = { [339] = "", [349] = "", [345] = "", [350] = "", [340] = "" },
	[345] = { [339] = "", [341] = "", [349] = "", [350] = "", [351] = "", [344] = "", [346] = "", [340] = "" },
	[346] = { [351] = "", [341] = "", [345] = "", [342] = "", [350] = "", [352] = "", [347] = "", [340] = "" },
	[347] = { [352] = "", [341] = "", [351] = "", [342] = "", [348] = "", [343] = "", [353] = "", [346] = "" },
	[348] = { [352] = "", [353] = "", [342] = "", [343] = "", [347] = "" },
	[349] = { [354] = "", [350] = "", [344] = "", [345] = "", [355] = "" },
	[350] = { [351] = "", [349] = "", [345] = "", [355] = "", [354] = "", [344] = "", [356] = "", [346] = "" },
	[351] = { [346] = "", [357] = "", [345] = "", [350] = "", [355] = "", [352] = "", [356] = "", [347] = "" },
	[352] = { [351] = "", [357] = "", [346] = "", [353] = "", [348] = "", [358] = "", [356] = "", [347] = "" },
	[353] = { [352] = "", [357] = "", [348] = "", [358] = "", [347] = "" },
	[354] = { [360] = "", [349] = "", [355] = "", [350] = "", [359] = "" },
	[355] = { [360] = "", [349] = "", [354] = "", [350] = "", [359] = "", [351] = "", [356] = "", [361] = "" },
	[356] = { [351] = "", [361] = "", [360] = "", [350] = "", [362] = "", [352] = "", [357] = "", [355] = "" },
	[357] = { [351] = "", [353] = "", [361] = "", [363] = "", [362] = "", [358] = "", [356] = "", [352] = "" },
	[358] = { [352] = "", [357] = "", [2727] = "KingBeetle", [362] = "", [363] = "", [353] = "" },
	[359] = { [360] = "", [354] = "", [355] = "" },
	[360] = { [359] = "", [361] = "", [354] = "", [355] = "", [356] = "", [2880] = "" },
	[361] = { [360] = "", [357] = "", [355] = "", [362] = "", [2880] = "", [356] = "", [2879] = "" },
	[362] = { [2880] = "", [361] = "", [357] = "", [363] = "", [358] = "", [356] = "", [2879] = "" },
	[363] = { [362] = "", [357] = "", [358] = "", [2879] = "" },
	[364] = { [368] = "", [369] = "", [365] = "", [2881] = "" },
	[365] = { [369] = "", [2882] = "", [2881] = "", [370] = "", [364] = "", [368] = "", [366] = "" },
	[366] = { [371] = "", [367] = "", [365] = "", [2881] = "", [370] = "", [2882] = "", [369] = "" },
	[367] = { [371] = "", [370] = "", [2883] = "", [366] = "" },
	[368] = { [372] = "", [369] = "", [373] = "", [364] = "", [365] = "" },
	[369] = { [374] = "", [372] = "", [365] = "", [373] = "", [370] = "", [364] = "", [368] = "", [366] = "" },
	[370] = { [374] = "", [369] = "", [365] = "", [373] = "", [375] = "", [367] = "", [371] = "", [366] = "" },
	[371] = { [374] = "", [367] = "", [2883] = "", [375] = "", [370] = "", [2884] = "", [366] = "" },
	[372] = { [369] = "", [373] = "", [377] = "", [376] = "", [368] = "" },
	[373] = {
		[374] = "",
		[377] = "",
		[370] = "",
		[372] = "",
		[369] = "",
		[2885] = "",
		[376] = "",
		[368] = "",
		[378] = "",
	},
	[374] = { [371] = "", [369] = "", [373] = "", [377] = "", [375] = "", [370] = "", [379] = "", [378] = "" },
	[375] = { [374] = "", [2885] = "", [2884] = "", [379] = "", [370] = "", [371] = "", [378] = "" },
	[376] = { [372] = "", [381] = "", [377] = "", [380] = "", [373] = "" },
	[377] = { [372] = "", [380] = "", [381] = "", [382] = "", [374] = "", [376] = "", [373] = "", [378] = "" },
	[378] = { [374] = "", [381] = "", [373] = "", [382] = "", [377] = "", [375] = "", [383] = "", [379] = "" },
	[379] = { [374] = "", [383] = "", [382] = "", [375] = "", [2885] = "", [378] = "" },
	[380] = { [385] = "", [381] = "", [377] = "", [384] = "", [376] = "", [2887] = "" },
	[381] = { [385] = "", [384] = "", [376] = "", [382] = "", [377] = "", [380] = "", [386] = "", [378] = "" },
	[382] = { [385] = "", [379] = "", [381] = "", [386] = "", [377] = "", [383] = "", [378] = "" },
	[383] = { [382] = "", [379] = "", [378] = "" },
	[384] = { [385] = "", [381] = "", [2886] = "", [380] = "", [2887] = "" },
	[385] = { [381] = "", [386] = "", [380] = "", [382] = "", [384] = "" },
	[386] = { [385] = "", [381] = "", [382] = "", [387] = "" },
	[387] = { [386] = "" },
	[388] = { [392] = "", [391] = "", [389] = "" },
	[389] = { [392] = "", [393] = "", [388] = "", [391] = "", [390] = "" },
	[390] = { [2892] = "", [392] = "", [2896] = "", [2895] = "Jump1", [2894] = "", [393] = "", [389] = "" },
	[391] = { [394] = "", [392] = "", [395] = "", [388] = "", [389] = "" },
	[392] = { [394] = "", [390] = "", [396] = "", [393] = "", [395] = "", [388] = "", [391] = "", [389] = "" },
	[393] = { [2895] = "Jump1", [392] = "", [395] = "", [396] = "", [390] = "", [389] = "" },
	[394] = { [392] = "", [398] = "", [395] = "", [397] = "", [391] = "" },
	[395] = { [394] = "", [392] = "", [398] = "", [397] = "", [399] = "", [396] = "", [391] = "", [393] = "" },
	[396] = { [2895] = "Jump1", [392] = "", [398] = "", [395] = "", [399] = "", [393] = "" },
	[397] = { [394] = "", [398] = "", [395] = "" },
	[398] = { [394] = "", [395] = "", [399] = "", [396] = "", [397] = "" },
	[399] = { [395] = "", [396] = "", [398] = "" },
	[400] = { [1485] = "", [401] = "", [412] = "", [413] = "", [1488] = "", [1484] = "" },
	[401] = { [1485] = "", [412] = "", [413] = "", [414] = "", [400] = "", [402] = "" },
	[402] = { [403] = "", [401] = "", [413] = "", [414] = "", [415] = "" },
	[403] = { [402] = "", [404] = "", [416] = "", [414] = "", [415] = "" },
	[404] = { [405] = "", [417] = "", [416] = "", [403] = "", [415] = "" },
	[405] = { [417] = "", [418] = "", [406] = "", [416] = "", [404] = "" },
	[406] = { [419] = "", [417] = "", [418] = "", [405] = "", [407] = "" },
	[407] = { [420] = "", [1587] = "", [418] = "", [406] = "", [408] = "", [419] = "" },
	[408] = { [419] = "", [1587] = "", [407] = "", [420] = "", [1588] = "", [409] = "", [421] = "" },
	[409] = { [422] = "", [1587] = "", [421] = "", [1588] = "", [1589] = "", [420] = "", [408] = "", [410] = "" },
	[410] = {
		[1556] = "",
		[409] = "",
		[1589] = "",
		[411] = "",
		[422] = "",
		[1588] = "",
		[421] = "",
		[423] = "",
		[1586] = "",
	},
	[411] = { [1556] = "", [410] = "", [3195] = "", [1589] = "", [423] = "", [1557] = "", [422] = "" },
	[412] = { [1485] = "", [401] = "", [425] = "", [413] = "", [1488] = "", [1491] = "", [400] = "", [424] = "" },
	[413] = { [425] = "", [401] = "", [412] = "", [402] = "", [426] = "", [414] = "", [400] = "", [424] = "" },
	[414] = { [403] = "", [401] = "", [425] = "", [402] = "", [413] = "", [427] = "", [426] = "", [415] = "" },
	[415] = { [403] = "", [426] = "", [416] = "", [402] = "", [428] = "", [427] = "", [414] = "", [404] = "" },
	[416] = { [403] = "", [417] = "", [429] = "", [405] = "", [428] = "", [427] = "", [415] = "", [404] = "" },
	[417] = { [405] = "", [428] = "", [429] = "", [418] = "", [406] = "", [416] = "", [430] = "", [404] = "" },
	[418] = { [405] = "", [417] = "", [429] = "", [419] = "", [406] = "", [431] = "", [430] = "", [407] = "" },
	[419] = { [420] = "", [430] = "", [408] = "", [418] = "", [406] = "", [432] = "", [431] = "", [407] = "" },
	[420] = { [419] = "", [409] = "", [421] = "", [431] = "", [432] = "", [433] = "", [408] = "", [407] = "" },
	[421] = { [420] = "", [409] = "", [410] = "", [432] = "", [433] = "", [434] = "", [408] = "", [422] = "" },
	[422] = { [411] = "", [409] = "", [421] = "", [435] = "", [433] = "", [434] = "", [423] = "", [410] = "" },
	[423] = {
		[1556] = "",
		[3202] = "",
		[435] = "",
		[3195] = "",
		[434] = "",
		[422] = "",
		[410] = "",
		[3196] = "",
		[411] = "",
	},
	[424] = { [436] = "", [1491] = "", [425] = "", [413] = "", [1488] = "", [1494] = "", [437] = "", [412] = "" },
	[425] = { [438] = "", [436] = "", [412] = "", [413] = "", [414] = "", [437] = "", [426] = "", [424] = "" },
	[426] = { [438] = "", [437] = "", [425] = "", [413] = "", [439] = "", [427] = "", [414] = "", [415] = "" },
	[427] = { [439] = "", [438] = "", [416] = "", [426] = "", [428] = "", [440] = "", [414] = "", [415] = "" },
	[428] = { [439] = "", [417] = "", [441] = "", [429] = "", [440] = "", [427] = "", [416] = "", [415] = "" },
	[429] = { [440] = "", [417] = "", [442] = "", [418] = "", [428] = "", [416] = "", [430] = "", [441] = "" },
	[430] = { [419] = "", [417] = "", [441] = "", [418] = "", [443] = "", [442] = "", [431] = "", [429] = "" },
	[431] = { [419] = "", [444] = "", [420] = "", [418] = "", [432] = "", [442] = "", [430] = "", [443] = "" },
	[432] = { [419] = "", [444] = "", [421] = "", [443] = "", [433] = "", [420] = "", [431] = "", [445] = "" },
	[433] = { [420] = "", [444] = "", [421] = "", [422] = "", [432] = "", [434] = "", [446] = "", [445] = "" },
	[434] = { [422] = "", [445] = "", [421] = "", [435] = "", [433] = "", [423] = "", [447] = "", [446] = "" },
	[435] = { [422] = "", [3202] = "", [423] = "", [434] = "", [447] = "", [446] = "" },
	[436] = { [448] = "", [449] = "", [437] = "", [1494] = "", [1491] = "", [425] = "", [1497] = "", [424] = "" },
	[437] = { [436] = "", [449] = "", [425] = "", [448] = "", [438] = "", [450] = "", [426] = "", [424] = "" },
	[438] = { [439] = "", [449] = "", [425] = "", [427] = "", [451] = "", [450] = "", [426] = "", [437] = "" },
	[439] = { [438] = "", [450] = "", [440] = "", [452] = "", [428] = "", [451] = "", [426] = "", [427] = "" },
	[440] = { [439] = "", [451] = "", [429] = "", [453] = "", [428] = "", [452] = "", [427] = "", [441] = "" },
	[441] = { [452] = "", [428] = "", [454] = "", [442] = "", [453] = "", [440] = "", [430] = "", [429] = "" },
	[442] = { [453] = "", [431] = "", [441] = "", [443] = "", [454] = "", [455] = "", [430] = "", [429] = "" },
	[443] = { [454] = "", [444] = "", [456] = "", [455] = "", [432] = "", [442] = "", [430] = "", [431] = "" },
	[444] = { [445] = "", [433] = "", [456] = "", [457] = "", [432] = "", [455] = "", [431] = "", [443] = "" },
	[445] = { [434] = "", [444] = "", [456] = "", [457] = "", [432] = "", [458] = "", [433] = "", [446] = "" },
	[446] = { [457] = "", [434] = "", [459] = "", [435] = "", [433] = "", [458] = "", [447] = "", [445] = "" },
	[447] = { [3201] = "", [459] = "", [435] = "", [434] = "", [458] = "", [446] = "" },
	[448] = { [436] = "", [449] = "", [461] = "", [1500] = "", [437] = "", [1494] = "", [1497] = "", [460] = "" },
	[449] = { [436] = "", [460] = "", [437] = "", [438] = "", [462] = "", [450] = "", [461] = "", [448] = "" },
	[450] = { [438] = "", [449] = "", [462] = "", [461] = "", [463] = "", [451] = "", [439] = "", [437] = "" },
	[451] = { [438] = "", [464] = "", [462] = "", [440] = "", [463] = "", [450] = "", [452] = "", [439] = "" },
	[452] = { [439] = "", [464] = "", [463] = "", [440] = "", [453] = "", [451] = "", [465] = "", [441] = "" },
	[453] = { [465] = "", [464] = "", [442] = "", [466] = "", [454] = "", [452] = "", [440] = "", [441] = "" },
	[454] = { [465] = "", [443] = "", [467] = "", [455] = "", [466] = "", [442] = "", [453] = "", [441] = "" },
	[455] = { [466] = "", [444] = "", [456] = "", [468] = "", [467] = "", [442] = "", [454] = "", [443] = "" },
	[456] = { [445] = "", [444] = "", [468] = "", [457] = "", [467] = "", [455] = "", [469] = "", [443] = "" },
	[457] = { [468] = "", [444] = "", [456] = "", [469] = "", [470] = "", [458] = "", [446] = "", [445] = "" },
	[458] = { [469] = "", [446] = "", [459] = "", [457] = "", [470] = "", [471] = "", [447] = "", [445] = "" },
	[459] = { [3201] = "", [3203] = "", [470] = "", [471] = "", [458] = "", [447] = "", [446] = "" },
	[460] = { [1500] = "", [449] = "", [472] = "", [461] = "", [1497] = "", [1503] = "", [473] = "", [448] = "" },
	[461] = { [460] = "", [449] = "", [462] = "", [472] = "", [474] = "", [450] = "", [473] = "", [448] = "" },
	[462] = { [474] = "", [449] = "", [461] = "", [451] = "", [463] = "", [450] = "", [473] = "", [475] = "" },
	[463] = { [474] = "", [464] = "", [462] = "", [452] = "", [475] = "", [451] = "", [476] = "", [450] = "" },
	[464] = { [465] = "", [476] = "", [475] = "", [453] = "", [463] = "", [452] = "", [477] = "", [451] = "" },
	[465] = { [476] = "", [464] = "", [454] = "", [478] = "", [453] = "", [477] = "", [466] = "", [452] = "" },
	[466] = { [465] = "", [479] = "", [477] = "", [455] = "", [453] = "", [478] = "", [467] = "", [454] = "" },
	[467] = { [478] = "", [479] = "", [468] = "", [456] = "", [466] = "", [455] = "", [480] = "", [454] = "" },
	[468] = { [457] = "", [479] = "", [456] = "", [469] = "", [480] = "", [455] = "", [467] = "", [481] = "" },
	[469] = { [480] = "", [458] = "", [456] = "", [457] = "", [470] = "", [482] = "", [468] = "", [481] = "" },
	[470] = { [469] = "", [459] = "", [483] = "", [457] = "", [471] = "", [458] = "", [482] = "", [481] = "" },
	[471] = { [3142] = "", [483] = "", [459] = "", [470] = "", [458] = "", [482] = "", [3203] = "" },
	[472] = { [460] = "", [461] = "", [484] = "", [1506] = "", [1500] = "", [1503] = "", [473] = "", [485] = "" },
	[473] = { [460] = "", [486] = "", [472] = "", [484] = "", [462] = "", [474] = "", [485] = "", [461] = "" },
	[474] = { [485] = "", [486] = "", [461] = "", [463] = "", [475] = "", [487] = "", [473] = "", [462] = "" },
	[475] = { [474] = "", [476] = "", [462] = "", [486] = "", [463] = "", [488] = "", [464] = "", [487] = "" },
	[476] = { [465] = "", [464] = "", [489] = "", [487] = "", [475] = "", [488] = "", [477] = "", [463] = "" },
	[477] = { [465] = "", [476] = "", [489] = "", [488] = "", [466] = "", [478] = "", [490] = "", [464] = "" },
	[478] = { [465] = "", [479] = "", [489] = "", [467] = "", [466] = "", [477] = "", [490] = "", [491] = "" },
	[479] = { [467] = "", [492] = "", [468] = "", [480] = "", [466] = "", [478] = "", [490] = "", [491] = "" },
	[480] = { [491] = "", [492] = "", [468] = "", [469] = "", [467] = "", [479] = "", [493] = "", [481] = "" },
	[481] = { [470] = "", [492] = "", [468] = "", [469] = "", [480] = "", [482] = "", [493] = "", [494] = "" },
	[482] = { [494] = "", [471] = "", [483] = "", [469] = "", [470] = "", [495] = "", [493] = "", [481] = "" },
	[483] = { [3142] = "", [494] = "", [470] = "", [482] = "", [471] = "", [495] = "" },
	[484] = { [1509] = "", [497] = "", [472] = "", [1506] = "", [473] = "", [1503] = "", [485] = "", [496] = "" },
	[485] = { [474] = "", [497] = "", [472] = "", [484] = "", [498] = "", [486] = "", [473] = "", [496] = "" },
	[486] = { [474] = "", [497] = "", [487] = "", [499] = "", [475] = "", [498] = "", [485] = "", [473] = "" },
	[487] = { [474] = "", [486] = "", [499] = "", [476] = "", [475] = "", [488] = "", [498] = "", [500] = "" },
	[488] = { [501] = "", [476] = "", [500] = "", [499] = "", [475] = "", [477] = "", [489] = "", [487] = "" },
	[489] = { [501] = "", [476] = "", [500] = "", [502] = "", [478] = "", [477] = "", [490] = "", [488] = "" },
	[490] = { [503] = "", [479] = "", [489] = "", [502] = "", [501] = "", [477] = "", [478] = "", [491] = "" },
	[491] = { [503] = "", [479] = "", [504] = "", [502] = "", [480] = "", [478] = "", [490] = "", [492] = "" },
	[492] = { [504] = "", [479] = "", [505] = "", [503] = "", [480] = "", [481] = "", [493] = "", [491] = "" },
	[493] = { [506] = "", [492] = "", [505] = "", [494] = "", [480] = "", [482] = "", [504] = "", [481] = "" },
	[494] = { [506] = "", [505] = "", [507] = "", [483] = "", [495] = "", [482] = "", [493] = "", [481] = "" },
	[495] = { [506] = "", [483] = "", [494] = "", [482] = "", [3142] = "", [507] = "" },
	[496] = { [509] = "", [497] = "", [484] = "", [1506] = "", [1512] = "", [1509] = "", [485] = "" },
	[497] = { [509] = "", [486] = "", [484] = "", [498] = "", [510] = "", [485] = "", [496] = "" },
	[498] = { [509] = "", [497] = "", [499] = "", [511] = "", [487] = "", [510] = "", [485] = "", [486] = "" },
	[499] = { [512] = "", [486] = "", [487] = "", [511] = "", [510] = "", [488] = "", [498] = "", [500] = "" },
	[500] = { [512] = "", [489] = "", [499] = "", [511] = "", [488] = "", [501] = "", [487] = "" },
	[501] = { [512] = "", [514] = "", [500] = "", [502] = "", [488] = "", [490] = "", [489] = "" },
	[502] = { [501] = "", [515] = "", [489] = "", [514] = "", [503] = "", [490] = "", [491] = "" },
	[503] = { [504] = "", [515] = "", [514] = "", [502] = "", [492] = "", [516] = "", [490] = "", [491] = "" },
	[504] = { [503] = "", [492] = "", [505] = "", [516] = "", [517] = "", [493] = "", [491] = "" },
	[505] = { [504] = "", [517] = "", [516] = "", [518] = "", [494] = "", [506] = "", [493] = "", [492] = "" },
	[506] = { [517] = "", [519] = "", [505] = "", [494] = "", [518] = "", [507] = "", [493] = "", [495] = "" },
	[507] = { [506] = "", [519] = "", [494] = "", [518] = "", [495] = "" },
	[509] = { [497] = "", [520] = "", [522] = "", [521] = "", [510] = "", [498] = "", [496] = "" },
	[510] = { [509] = "", [522] = "", [499] = "", [511] = "", [523] = "", [521] = "", [498] = "", [497] = "" },
	[511] = { [512] = "", [522] = "", [499] = "", [500] = "", [523] = "", [510] = "", [498] = "", [524] = "" },
	[512] = { [501] = "", [523] = "", [500] = "", [511] = "", [524] = "", [499] = "" },
	[514] = { [501] = "", [515] = "", [525] = "", [502] = "", [527] = "", [503] = "", [526] = "" },
	[515] = { [503] = "", [514] = "", [502] = "", [526] = "", [527] = "" },
	[516] = { [503] = "", [505] = "", [517] = "", [529] = "", [527] = "", [528] = "", [504] = "" },
	[517] = { [504] = "", [529] = "", [505] = "", [516] = "", [530] = "", [506] = "", [528] = "", [518] = "" },
	[518] = { [506] = "", [517] = "", [505] = "", [530] = "", [529] = "", [507] = "", [519] = "", [531] = "" },
	[519] = { [506] = "", [507] = "", [518] = "", [3275] = "", [530] = "", [531] = "" },
	[520] = { [533] = "", [521] = "", [532] = "", [1512] = "", [1514] = "", [1515] = "", [509] = "" },
	[521] = { [533] = "", [522] = "", [520] = "", [532] = "", [534] = "", [510] = "", [509] = "" },
	[522] = { [509] = "", [521] = "", [533] = "", [511] = "", [523] = "", [510] = "", [535] = "", [534] = "" },
	[523] = { [536] = "", [522] = "", [534] = "", [511] = "", [535] = "", [510] = "", [524] = "", [512] = "" },
	[524] = { [536] = "", [535] = "", [511] = "", [523] = "", [525] = "", [537] = "", [512] = "" },
	[525] = { [536] = "", [514] = "", [526] = "", [538] = "", [524] = "", [537] = "" },
	[526] = { [527] = "", [515] = "", [514] = "", [539] = "", [525] = "", [538] = "", [537] = "" },
	[527] = { [516] = "", [515] = "", [539] = "", [540] = "", [526] = "", [538] = "", [528] = "", [514] = "" },
	[528] = { [517] = "", [539] = "", [516] = "", [541] = "", [527] = "", [529] = "", [540] = "" },
	[529] = { [540] = "", [517] = "", [518] = "", [516] = "", [541] = "", [542] = "", [528] = "", [530] = "" },
	[530] = { [543] = "", [529] = "", [519] = "", [518] = "", [541] = "", [517] = "", [542] = "", [531] = "" },
	[531] = { [519] = "", [3275] = "", [518] = "", [3299] = "", [542] = "", [543] = "", [530] = "" },
	[532] = { [533] = "", [521] = "", [544] = "", [545] = "", [1515] = "", [520] = "" },
	[533] = { [544] = "", [521] = "", [520] = "", [545] = "", [522] = "", [546] = "", [534] = "", [532] = "" },
	[534] = { [533] = "", [522] = "", [545] = "", [546] = "", [535] = "", [523] = "", [547] = "", [521] = "" },
	[535] = { [536] = "", [534] = "", [524] = "", [546] = "", [547] = "", [523] = "", [548] = "", [522] = "" },
	[536] = { [547] = "", [549] = "", [525] = "", [537] = "", [535] = "", [523] = "", [524] = "", [548] = "" },
	[537] = { [536] = "", [549] = "", [548] = "", [526] = "", [525] = "", [538] = "", [524] = "", [550] = "" },
	[538] = { [527] = "", [549] = "", [539] = "", [526] = "", [525] = "", [551] = "", [537] = "", [550] = "" },
	[539] = { [550] = "", [527] = "", [552] = "", [540] = "", [526] = "", [538] = "", [528] = "", [551] = "" },
	[540] = { [551] = "", [529] = "", [539] = "", [552] = "", [541] = "", [527] = "", [528] = "", [553] = "" },
	[541] = { [552] = "", [529] = "", [530] = "", [540] = "", [553] = "", [554] = "", [528] = "", [542] = "" },
	[542] = { [553] = "", [554] = "", [529] = "", [530] = "", [541] = "", [555] = "", [543] = "", [531] = "" },
	[543] = { [542] = "", [3275] = "", [530] = "", [555] = "", [3299] = "", [554] = "", [531] = "" },
	[544] = { [533] = "", [556] = "", [532] = "", [545] = "", [557] = "" },
	[545] = { [533] = "", [558] = "", [544] = "", [546] = "", [556] = "", [534] = "", [557] = "", [532] = "" },
	[546] = { [533] = "", [558] = "", [557] = "", [545] = "", [547] = "", [535] = "", [559] = "", [534] = "" },
	[547] = { [536] = "", [534] = "", [558] = "", [546] = "", [559] = "", [535] = "", [548] = "", [560] = "" },
	[548] = { [536] = "", [549] = "", [559] = "", [535] = "", [547] = "", [561] = "", [537] = "", [560] = "" },
	[549] = { [536] = "", [561] = "", [537] = "", [550] = "", [562] = "", [538] = "", [548] = "", [560] = "" },
	[550] = { [561] = "", [549] = "", [539] = "", [551] = "", [563] = "", [538] = "", [537] = "", [562] = "" },
	[551] = { [562] = "", [540] = "", [539] = "", [552] = "", [563] = "", [538] = "", [550] = "", [564] = "" },
	[552] = { [563] = "", [541] = "", [539] = "", [540] = "", [553] = "", [551] = "", [565] = "", [564] = "" },
	[553] = { [564] = "", [554] = "", [565] = "", [540] = "", [541] = "", [542] = "", [566] = "", [552] = "" },
	[554] = { [542] = "", [566] = "", [565] = "", [553] = "", [543] = "", [555] = "", [541] = "" },
	[555] = { [543] = "", [566] = "", [542] = "", [554] = "" },
	[556] = { [557] = "", [545] = "", [569] = "", [568] = "", [544] = "" },
	[557] = { [568] = "", [556] = "", [544] = "", [545] = "", [569] = "", [546] = "", [570] = "", [558] = "" },
	[558] = { [569] = "", [547] = "", [557] = "", [545] = "", [559] = "", [571] = "", [570] = "", [546] = "" },
	[559] = { [570] = "", [558] = "", [547] = "", [546] = "", [571] = "", [572] = "", [548] = "", [560] = "" },
	[560] = { [571] = "", [561] = "", [549] = "", [573] = "", [559] = "", [572] = "", [548] = "", [547] = "" },
	[561] = { [572] = "", [549] = "", [550] = "", [574] = "", [562] = "", [573] = "", [548] = "", [560] = "" },
	[562] = { [573] = "", [561] = "", [574] = "", [549] = "", [563] = "", [551] = "", [550] = "", [575] = "" },
	[563] = { [552] = "", [574] = "", [576] = "", [564] = "", [562] = "", [551] = "", [550] = "", [575] = "" },
	[564] = { [576] = "", [553] = "", [565] = "", [552] = "", [563] = "", [551] = "", [577] = "", [575] = "" },
	[565] = { [576] = "", [554] = "", [566] = "", [552] = "", [577] = "", [578] = "", [553] = "", [564] = "" },
	[566] = { [554] = "", [565] = "", [577] = "", [553] = "", [578] = "", [555] = "", [579] = "" },
	[568] = { [556] = "", [581] = "", [569] = "", [580] = "", [557] = "" },
	[569] = { [580] = "", [556] = "", [581] = "", [570] = "", [568] = "", [558] = "", [582] = "", [557] = "" },
	[570] = { [581] = "", [558] = "", [557] = "", [559] = "", [569] = "", [583] = "", [582] = "", [571] = "" },
	[571] = { [584] = "", [558] = "", [559] = "", [570] = "", [583] = "", [572] = "", [582] = "", [560] = "" },
	[572] = { [585] = "", [561] = "", [583] = "", [573] = "", [571] = "", [584] = "", [559] = "", [560] = "" },
	[573] = { [585] = "", [561] = "", [584] = "", [586] = "", [574] = "", [572] = "", [562] = "", [560] = "" },
	[574] = { [585] = "", [561] = "", [587] = "", [586] = "", [563] = "", [573] = "", [562] = "", [575] = "" },
	[575] = { [586] = "", [574] = "", [564] = "", [576] = "", [563] = "", [588] = "", [562] = "", [587] = "" },
	[576] = { [587] = "", [589] = "", [565] = "", [564] = "", [588] = "", [577] = "", [563] = "", [575] = "" },
	[577] = { [588] = "", [589] = "", [565] = "", [564] = "", [590] = "", [578] = "", [566] = "", [576] = "" },
	[578] = { [579] = "", [589] = "", [565] = "", [591] = "", [590] = "", [577] = "", [566] = "" },
	[579] = { [566] = "", [591] = "", [590] = "", [578] = "" },
	[580] = { [592] = "", [581] = "", [568] = "", [569] = "", [593] = "" },
	[581] = { [582] = "", [592] = "", [594] = "", [570] = "", [568] = "", [569] = "", [580] = "", [593] = "" },
	[582] = { [583] = "", [571] = "", [581] = "", [570] = "", [569] = "", [595] = "", [594] = "", [593] = "" },
	[583] = { [594] = "", [572] = "", [596] = "", [570] = "", [595] = "", [584] = "", [582] = "", [571] = "" },
	[584] = { [585] = "", [595] = "", [573] = "", [597] = "", [583] = "", [572] = "", [596] = "", [571] = "" },
	[585] = { [596] = "", [574] = "", [572] = "", [586] = "", [597] = "", [573] = "", [598] = "", [584] = "" },
	[586] = { [585] = "", [574] = "", [599] = "", [597] = "", [575] = "", [573] = "", [598] = "", [587] = "" },
	[587] = { [600] = "", [574] = "", [599] = "", [586] = "", [588] = "", [576] = "", [598] = "", [575] = "" },
	[588] = { [577] = "", [589] = "", [599] = "", [576] = "", [601] = "", [600] = "", [587] = "", [575] = "" },
	[589] = { [600] = "", [590] = "", [602] = "", [576] = "", [588] = "", [578] = "", [577] = "", [601] = "" },
	[590] = { [579] = "", [589] = "", [601] = "", [591] = "", [602] = "", [578] = "", [603] = "", [577] = "" },
	[591] = { [579] = "", [590] = "", [603] = "", [602] = "", [578] = "" },
	[592] = { [604] = "", [581] = "", [605] = "", [580] = "", [593] = "" },
	[593] = { [604] = "", [592] = "", [581] = "", [606] = "", [582] = "", [594] = "", [580] = "", [605] = "" },
	[594] = { [607] = "", [605] = "", [581] = "", [606] = "", [595] = "", [583] = "", [582] = "", [593] = "" },
	[595] = { [607] = "", [608] = "", [596] = "", [606] = "", [583] = "", [584] = "", [594] = "", [582] = "" },
	[596] = { [585] = "", [607] = "", [609] = "", [597] = "", [595] = "", [584] = "", [583] = "", [608] = "" },
	[597] = { [585] = "", [610] = "", [609] = "", [586] = "", [608] = "", [584] = "", [596] = "", [598] = "" },
	[598] = { [585] = "", [609] = "", [599] = "", [586] = "", [611] = "", [597] = "", [610] = "", [587] = "" },
	[599] = { [610] = "", [612] = "", [611] = "", [586] = "", [588] = "", [600] = "", [598] = "", [587] = "" },
	[600] = { [611] = "", [589] = "", [599] = "", [613] = "", [588] = "", [601] = "", [612] = "", [587] = "" },
	[601] = { [602] = "", [589] = "", [590] = "", [600] = "", [588] = "", [614] = "", [612] = "", [613] = "" },
	[602] = { [613] = "", [589] = "", [591] = "", [615] = "", [601] = "", [603] = "", [590] = "", [614] = "" },
	[603] = {
		[2541] = "",
		[591] = "",
		[590] = "",
		[2551] = "",
		[2531] = "",
		[615] = "",
		[2522] = "",
		[2540] = "",
		[602] = "",
		[614] = "",
	},
	[604] = { [592] = "", [617] = "", [593] = "", [616] = "", [605] = "" },
	[605] = { [616] = "", [604] = "", [592] = "", [606] = "", [617] = "", [618] = "", [594] = "", [593] = "" },
	[606] = { [607] = "", [617] = "", [605] = "", [618] = "", [595] = "", [619] = "", [594] = "", [593] = "" },
	[607] = { [618] = "", [596] = "", [620] = "", [606] = "", [595] = "", [619] = "", [594] = "", [608] = "" },
	[608] = { [607] = "", [619] = "", [609] = "", [597] = "", [595] = "", [621] = "", [596] = "", [620] = "" },
	[609] = { [620] = "", [598] = "", [622] = "", [610] = "", [608] = "", [621] = "", [596] = "", [597] = "" },
	[610] = { [621] = "", [599] = "", [609] = "", [623] = "", [622] = "", [597] = "", [598] = "", [611] = "" },
	[611] = { [622] = "", [600] = "", [599] = "", [624] = "", [623] = "", [612] = "", [598] = "", [610] = "" },
	[612] = { [623] = "", [624] = "", [599] = "", [600] = "", [601] = "", [613] = "", [625] = "", [611] = "" },
	[613] = { [624] = "", [602] = "", [626] = "", [600] = "", [601] = "", [614] = "", [612] = "", [625] = "" },
	[614] = { [625] = "", [615] = "", [602] = "", [613] = "", [601] = "", [603] = "", [626] = "", [627] = "" },
	[615] = { [2531] = "", [602] = "", [2540] = "", [2549] = "", [614] = "", [603] = "", [626] = "", [627] = "" },
	[616] = { [604] = "", [629] = "", [617] = "", [628] = "", [605] = "" },
	[617] = { [628] = "", [604] = "", [606] = "", [618] = "", [629] = "", [630] = "", [616] = "", [605] = "" },
	[618] = { [607] = "", [630] = "", [629] = "", [606] = "", [617] = "", [619] = "", [631] = "", [605] = "" },
	[619] = { [607] = "", [630] = "", [632] = "", [606] = "", [608] = "", [631] = "", [620] = "", [618] = "" },
	[620] = { [607] = "", [609] = "", [633] = "", [631] = "", [608] = "", [619] = "", [632] = "", [621] = "" },
	[621] = { [632] = "", [610] = "", [609] = "", [634] = "", [608] = "", [622] = "", [620] = "", [633] = "" },
	[622] = { [633] = "", [611] = "", [609] = "", [623] = "", [634] = "", [621] = "", [610] = "", [635] = "" },
	[623] = { [634] = "", [612] = "", [611] = "", [624] = "", [622] = "", [610] = "", [635] = "" },
	[624] = { [623] = "", [625] = "", [611] = "", [613] = "", [637] = "", [612] = "", [635] = "" },
	[625] = { [638] = "", [626] = "", [613] = "", [614] = "", [637] = "", [612] = "", [624] = "" },
	[626] = { [638] = "", [615] = "", [613] = "", [614] = "", [637] = "", [625] = "", [627] = "" },
	[627] = { [638] = "", [2540] = "", [2549] = "", [2548] = "", [615] = "", [2531] = "", [626] = "", [614] = "" },
	[628] = { [629] = "", [616] = "", [617] = "" },
	[629] = { [630] = "", [618] = "", [617] = "", [628] = "", [616] = "" },
	[630] = { [618] = "", [629] = "", [619] = "", [617] = "", [631] = "" },
	[631] = { [630] = "", [618] = "", [619] = "", [632] = "", [620] = "" },
	[632] = { [633] = "", [631] = "", [619] = "", [620] = "", [621] = "" },
	[633] = { [622] = "", [634] = "", [621] = "", [632] = "", [620] = "" },
	[634] = { [633] = "", [622] = "", [621] = "", [623] = "", [635] = "" },
	[635] = { [624] = "", [622] = "", [623] = "", [634] = "" },
	[637] = { [638] = "", [624] = "", [625] = "", [626] = "" },
	[638] = { [627] = "", [625] = "", [637] = "", [626] = "" },
	[640] = { [318] = "", [650] = "", [313] = "", [641] = "", [308] = "", [651] = "" },
	[641] = { [642] = "", [650] = "", [652] = "", [640] = "", [651] = "" },
	[642] = { [2861] = "", [2381] = "", [641] = "", [643] = "", [651] = "", [653] = "", [652] = "" },
	[643] = { [2860] = "", [2381] = "", [642] = "", [653] = "", [2382] = "", [652] = "", [654] = "", [644] = "" },
	[644] = { [2860] = "", [655] = "", [654] = "", [653] = "", [643] = "", [2383] = "", [645] = "", [2382] = "" },
	[645] = { [655] = "", [654] = "", [646] = "", [2383] = "", [2384] = "", [656] = "", [644] = "" },
	[646] = { [655] = "", [647] = "", [657] = "", [2385] = "", [2384] = "", [656] = "", [645] = "" },
	[647] = { [646] = "", [658] = "", [657] = "", [2386] = "", [2385] = "", [656] = "", [648] = "" },
	[648] = { [659] = "", [647] = "", [657] = "", [658] = "", [649] = "", [2386] = "" },
	[649] = { [659] = "", [658] = "", [648] = "" },
	[650] = { [313] = "", [318] = "", [323] = "", [641] = "", [661] = "", [660] = "", [640] = "", [651] = "" },
	[651] = { [660] = "", [662] = "", [642] = "", [641] = "", [661] = "", [650] = "", [640] = "", [652] = "" },
	[652] = { [661] = "", [662] = "", [642] = "", [641] = "", [643] = "", [653] = "", [663] = "", [651] = "" },
	[653] = {
		[664] = "",
		[654] = "",
		[2860] = "",
		[663] = "",
		[662] = "",
		[643] = "",
		[642] = "",
		[644] = "",
		[652] = "",
	},
	[654] = {
		[664] = "",
		[655] = "",
		[653] = "",
		[645] = "",
		[665] = "",
		[643] = "",
		[2860] = "",
		[663] = "",
		[644] = "",
	},
	[655] = { [664] = "", [646] = "", [654] = "", [666] = "", [656] = "", [665] = "", [645] = "", [644] = "" },
	[656] = { [646] = "", [655] = "", [647] = "", [657] = "", [667] = "", [666] = "", [645] = "", [665] = "" },
	[657] = { [666] = "", [646] = "", [647] = "", [668] = "", [667] = "", [658] = "", [656] = "", [648] = "" },
	[658] = { [659] = "", [667] = "", [647] = "", [657] = "", [669] = "", [668] = "", [649] = "", [648] = "" },
	[659] = { [658] = "", [668] = "", [669] = "", [649] = "", [648] = "" },
	[660] = { [328] = "", [318] = "", [323] = "", [650] = "", [661] = "", [670] = "", [671] = "", [651] = "" },
	[661] = { [670] = "", [672] = "", [652] = "", [650] = "", [660] = "", [662] = "", [671] = "", [651] = "" },
	[662] = { [671] = "", [672] = "", [673] = "", [653] = "", [661] = "", [652] = "", [663] = "", [651] = "" },
	[663] = { [664] = "", [672] = "", [654] = "", [653] = "", [673] = "", [674] = "", [662] = "", [652] = "" },
	[664] = { [674] = "", [655] = "", [654] = "", [653] = "", [673] = "", [675] = "", [663] = "", [665] = "" },
	[665] = { [664] = "", [655] = "", [654] = "", [674] = "", [656] = "", [676] = "", [666] = "", [675] = "" },
	[666] = { [676] = "", [655] = "", [675] = "", [657] = "", [677] = "", [667] = "", [656] = "", [665] = "" },
	[667] = { [677] = "", [676] = "", [658] = "", [657] = "", [678] = "", [668] = "", [656] = "", [666] = "" },
	[668] = { [678] = "", [677] = "", [658] = "", [657] = "", [669] = "", [659] = "", [667] = "", [679] = "" },
	[669] = { [659] = "", [658] = "", [668] = "", [679] = "", [678] = "" },
	[670] = { [681] = "", [333] = "", [323] = "", [671] = "", [660] = "", [328] = "", [661] = "", [680] = "" },
	[671] = { [681] = "", [672] = "", [680] = "", [670] = "", [660] = "", [661] = "", [682] = "", [662] = "" },
	[672] = { [681] = "", [682] = "", [683] = "", [671] = "", [661] = "", [673] = "", [663] = "", [662] = "" },
	[673] = { [674] = "", [672] = "", [664] = "", [682] = "", [683] = "", [684] = "", [663] = "", [662] = "" },
	[674] = { [664] = "", [683] = "", [665] = "", [685] = "", [673] = "", [684] = "", [663] = "", [675] = "" },
	[675] = { [674] = "", [676] = "", [666] = "", [686] = "", [684] = "", [664] = "", [685] = "", [665] = "" },
	[676] = { [677] = "", [685] = "", [667] = "", [687] = "", [686] = "", [675] = "", [666] = "", [665] = "" },
	[677] = { [687] = "", [686] = "", [676] = "", [668] = "", [678] = "", [688] = "", [666] = "", [667] = "" },
	[678] = { [677] = "", [687] = "", [669] = "", [668] = "", [689] = "", [688] = "", [667] = "", [679] = "" },
	[679] = { [678] = "", [668] = "", [689] = "", [688] = "", [669] = "" },
	[680] = { [681] = "", [690] = "", [333] = "", [670] = "", [338] = "", [328] = "", [691] = "", [671] = "" },
	[681] = { [680] = "", [672] = "", [690] = "", [670] = "", [682] = "", [692] = "", [691] = "", [671] = "" },
	[682] = { [681] = "", [672] = "", [673] = "", [671] = "", [683] = "", [692] = "", [691] = "", [693] = "" },
	[683] = { [694] = "", [672] = "", [692] = "", [682] = "", [673] = "", [693] = "", [674] = "", [684] = "" },
	[684] = { [694] = "", [674] = "", [683] = "", [695] = "", [673] = "", [693] = "", [685] = "", [675] = "" },
	[685] = { [695] = "", [694] = "", [676] = "", [696] = "", [684] = "", [674] = "", [686] = "", [675] = "" },
	[686] = { [676] = "", [695] = "", [677] = "", [697] = "", [687] = "", [696] = "", [685] = "", [675] = "" },
	[687] = { [676] = "", [696] = "", [678] = "", [697] = "", [698] = "", [688] = "", [686] = "", [677] = "" },
	[688] = { [677] = "", [697] = "", [678] = "", [699] = "", [689] = "", [698] = "", [679] = "", [687] = "" },
	[689] = { [678] = "", [699] = "", [688] = "", [679] = "", [698] = "" },
	[690] = { [680] = "", [701] = "", [700] = "", [343] = "", [338] = "", [333] = "", [691] = "", [681] = "" },
	[691] = { [680] = "", [701] = "", [702] = "", [682] = "", [700] = "", [692] = "", [681] = "", [690] = "" },
	[692] = { [681] = "", [701] = "", [702] = "", [682] = "", [703] = "", [693] = "", [691] = "", [683] = "" },
	[693] = { [694] = "", [684] = "", [702] = "", [682] = "", [703] = "", [692] = "", [683] = "", [704] = "" },
	[694] = { [695] = "", [703] = "", [705] = "", [684] = "", [683] = "", [693] = "", [685] = "", [704] = "" },
	[695] = { [694] = "", [696] = "", [705] = "", [686] = "", [684] = "", [706] = "", [685] = "", [704] = "" },
	[696] = { [706] = "", [705] = "", [707] = "", [697] = "", [687] = "", [695] = "", [685] = "", [686] = "" },
	[697] = { [687] = "", [706] = "", [707] = "", [688] = "", [686] = "", [698] = "", [696] = "", [708] = "" },
	[698] = { [687] = "", [709] = "", [707] = "", [697] = "", [689] = "", [688] = "", [699] = "", [708] = "" },
	[699] = { [709] = "", [689] = "", [698] = "", [688] = "", [708] = "" },
	[700] = { [710] = "", [701] = "", [343] = "", [711] = "", [348] = "", [338] = "", [691] = "", [690] = "" },
	[701] = { [710] = "", [690] = "", [700] = "", [711] = "", [712] = "", [692] = "", [691] = "", [702] = "" },
	[702] = { [713] = "", [701] = "", [693] = "", [711] = "", [703] = "", [692] = "", [691] = "", [712] = "" },
	[703] = { [694] = "", [712] = "", [702] = "", [714] = "", [692] = "", [693] = "", [713] = "", [704] = "" },
	[704] = { [694] = "", [715] = "", [705] = "", [713] = "", [703] = "", [693] = "", [714] = "", [695] = "" },
	[705] = { [694] = "", [715] = "", [716] = "", [714] = "", [695] = "", [706] = "", [696] = "", [704] = "" },
	[706] = { [695] = "", [715] = "", [705] = "", [697] = "", [716] = "", [707] = "", [696] = "", [717] = "" },
	[707] = { [706] = "", [708] = "", [716] = "", [697] = "", [718] = "", [698] = "", [696] = "", [717] = "" },
	[708] = { [709] = "", [699] = "", [707] = "", [697] = "", [718] = "", [698] = "", [719] = "", [717] = "" },
	[709] = { [699] = "", [718] = "", [698] = "", [719] = "", [708] = "" },
	[710] = { [721] = "", [701] = "", [700] = "", [711] = "", [720] = "" },
	[711] = { [721] = "", [701] = "", [700] = "", [720] = "", [702] = "", [712] = "", [722] = "", [710] = "" },
	[712] = { [721] = "", [701] = "", [702] = "", [711] = "", [703] = "", [723] = "", [722] = "", [713] = "" },
	[713] = { [722] = "", [712] = "", [723] = "", [702] = "", [703] = "", [724] = "", [714] = "", [704] = "" },
	[714] = { [723] = "", [715] = "", [705] = "", [725] = "", [703] = "", [724] = "", [713] = "", [704] = "" },
	[715] = { [706] = "", [716] = "", [705] = "", [725] = "", [726] = "", [724] = "", [714] = "", [704] = "" },
	[716] = { [706] = "", [715] = "", [705] = "", [726] = "", [725] = "", [707] = "", [727] = "", [717] = "" },
	[717] = { [706] = "", [707] = "", [716] = "", [726] = "", [718] = "", [728] = "", [727] = "", [708] = "" },
	[718] = { [728] = "", [717] = "", [707] = "", [719] = "", [729] = "", [709] = "", [727] = "", [708] = "" },
	[719] = { [728] = "", [729] = "", [709] = "", [718] = "", [708] = "" },
	[720] = { [721] = "", [730] = "", [731] = "", [711] = "", [710] = "" },
	[721] = { [720] = "", [712] = "", [730] = "", [711] = "", [732] = "", [710] = "", [722] = "", [731] = "" },
	[722] = { [721] = "", [712] = "", [723] = "", [711] = "", [731] = "", [713] = "", [732] = "", [733] = "" },
	[723] = { [732] = "", [712] = "", [733] = "", [714] = "", [713] = "", [724] = "", [722] = "", [734] = "" },
	[724] = { [733] = "", [715] = "", [723] = "", [725] = "", [735] = "", [713] = "", [714] = "", [734] = "" },
	[725] = { [736] = "", [715] = "", [716] = "", [726] = "", [734] = "", [724] = "", [714] = "", [735] = "" },
	[726] = { [736] = "", [715] = "", [716] = "", [725] = "", [735] = "", [717] = "", [727] = "", [737] = "" },
	[727] = { [728] = "", [736] = "", [716] = "", [726] = "", [718] = "", [738] = "", [737] = "", [717] = "" },
	[728] = { [738] = "", [737] = "", [729] = "", [719] = "", [718] = "", [727] = "", [717] = "" },
	[729] = { [728] = "", [719] = "", [718] = "", [738] = "" },
	[730] = { [720] = "", [731] = "", [741] = "", [721] = "", [740] = "", [2879] = "" },
	[731] = { [720] = "", [740] = "", [730] = "", [742] = "", [741] = "", [722] = "", [732] = "", [721] = "" },
	[732] = { [721] = "", [723] = "", [733] = "", [731] = "", [741] = "", [743] = "", [722] = "", [742] = "" },
	[733] = { [743] = "", [744] = "", [723] = "", [742] = "", [732] = "", [724] = "", [722] = "", [734] = "" },
	[734] = { [723] = "", [744] = "", [733] = "", [725] = "", [745] = "", [724] = "", [743] = "", [735] = "" },
	[735] = { [736] = "", [745] = "", [746] = "", [725] = "", [744] = "", [724] = "", [726] = "", [734] = "" },
	[736] = { [726] = "", [745] = "", [746] = "", [725] = "", [747] = "", [737] = "", [727] = "", [735] = "" },
	[737] = { [736] = "", [746] = "", [747] = "", [726] = "", [748] = "", [728] = "", [727] = "", [738] = "" },
	[738] = { [728] = "", [729] = "", [747] = "", [748] = "", [727] = "", [737] = "" },
	[740] = {
		[352] = "",
		[357] = "",
		[363] = "",
		[2879] = "",
		[751] = "",
		[730] = "",
		[731] = "",
		[741] = "",
		[750] = "",
	},
	[741] = { [751] = "", [742] = "", [730] = "", [731] = "", [732] = "", [750] = "", [740] = "" },
	[742] = { [733] = "", [753] = "", [731] = "", [741] = "", [743] = "", [732] = "", [752] = "" },
	[743] = { [752] = "", [744] = "", [733] = "", [742] = "", [754] = "", [753] = "", [732] = "", [734] = "" },
	[744] = { [753] = "", [745] = "", [733] = "", [755] = "", [754] = "", [735] = "", [743] = "", [734] = "" },
	[745] = { [736] = "", [744] = "", [746] = "", [755] = "", [754] = "", [756] = "", [735] = "", [734] = "" },
	[746] = { [736] = "", [745] = "", [747] = "", [755] = "", [737] = "", [756] = "", [757] = "", [735] = "" },
	[747] = { [736] = "", [756] = "", [746] = "", [738] = "", [748] = "", [757] = "", [758] = "", [737] = "" },
	[748] = { [738] = "", [757] = "", [747] = "", [758] = "", [737] = "" },
	[750] = { [751] = "", [741] = "", [363] = "", [740] = "", [2879] = "" },
	[751] = { [760] = "", [2862] = "", [741] = "", [750] = "", [740] = "", [752] = "" },
	[752] = { [751] = "", [760] = "", [753] = "", [742] = "", [761] = "", [743] = "", [2862] = "" },
	[753] = { [744] = "", [761] = "", [742] = "", [754] = "", [2863] = "", [743] = "", [752] = "" },
	[754] = { [744] = "", [753] = "", [755] = "", [2863] = "", [743] = "", [745] = "" },
	[755] = { [745] = "", [746] = "", [754] = "", [756] = "", [744] = "" },
	[756] = { [745] = "", [746] = "", [755] = "", [757] = "", [747] = "" },
	[757] = { [746] = "", [748] = "", [756] = "", [758] = "", [747] = "" },
	[758] = { [747] = "", [748] = "", [757] = "" },
	[760] = { [751] = "", [761] = "", [762] = "", [2862] = "", [752] = "", [763] = "" },
	[761] = { [2864] = "", [760] = "", [753] = "", [2862] = "", [762] = "", [2863] = "", [752] = "", [763] = "" },
	[762] = { [760] = "", [765] = "", [761] = "", [763] = "", [764] = "" },
	[763] = { [761] = "", [765] = "", [762] = "", [2864] = "", [760] = "", [764] = "" },
	[764] = { [766] = "", [765] = "", [762] = "", [767] = "", [763] = "" },
	[765] = { [766] = "", [764] = "", [762] = "", [767] = "", [763] = "" },
	[766] = { [765] = "", [769] = "", [768] = "", [767] = "", [764] = "" },
	[767] = { [766] = "", [765] = "", [769] = "", [768] = "", [764] = "" },
	[768] = { [766] = "", [769] = "", [767] = "", [771] = "", [770] = "" },
	[769] = { [766] = "", [768] = "", [770] = "", [767] = "", [771] = "" },
	[770] = { [769] = "", [768] = "", [772] = "", [773] = "", [771] = "" },
	[771] = { [770] = "", [769] = "", [768] = "", [772] = "", [773] = "" },
	[772] = { [774] = "", [770] = "", [771] = "", [773] = "", [775] = "" },
	[773] = { [771] = "", [774] = "", [770] = "", [772] = "", [775] = "" },
	[774] = { [772] = "", [775] = "", [773] = "" },
	[775] = { [772] = "", [773] = "", [774] = "" },
	[776] = { [779] = "", [761] = "", [765] = "", [2863] = "", [777] = "", [778] = "", [763] = "" },
	[777] = { [776] = "", [2878] = "", [2874] = "", [778] = "", [2863] = "", [779] = "" },
	[778] = { [779] = "", [765] = "", [780] = "", [781] = "", [777] = "", [767] = "", [776] = "" },
	[779] = { [776] = "", [2878] = "", [780] = "", [781] = "", [778] = "", [777] = "" },
	[780] = { [782] = "", [769] = "", [767] = "", [781] = "", [778] = "", [783] = "", [779] = "" },
	[781] = { [779] = "", [780] = "", [782] = "", [778] = "", [783] = "" },
	[782] = { [771] = "", [769] = "", [780] = "", [781] = "", [783] = "" },
	[783] = { [782] = "", [780] = "", [781] = "" },
	[786] = { [789] = "", [779] = "", [781] = "", [777] = "", [787] = "", [788] = "" },
	[787] = { [789] = "", [786] = "", [788] = "" },
	[788] = { [779] = "", [790] = "", [781] = "", [787] = "", [783] = "", [786] = "", [791] = "", [789] = "" },
	[789] = { [790] = "", [787] = "", [788] = "", [786] = "", [791] = "" },
	[790] = { [789] = "", [781] = "", [793] = "", [788] = "", [792] = "", [791] = "", [783] = "" },
	[791] = { [789] = "", [790] = "", [793] = "", [788] = "", [792] = "" },
	[792] = { [790] = "", [783] = "", [793] = "", [791] = "" },
	[793] = { [792] = "", [790] = "", [791] = "" },
	[794] = { [798] = "", [797] = "", [786] = "", [791] = "", [789] = "", [795] = "", [787] = "", [788] = "" },
	[795] = { [798] = "", [799] = "", [796] = "", [789] = "", [787] = "", [797] = "", [794] = "" },
	[796] = { [798] = "", [795] = "", [799] = "" },
	[797] = {
		[789] = "",
		[790] = "",
		[787] = "",
		[793] = "",
		[794] = "",
		[800] = "",
		[791] = "",
		[798] = "",
		[788] = "",
		[795] = "",
	},
	[798] = { [800] = "", [797] = "", [796] = "", [802] = "", [795] = "", [799] = "", [794] = "" },
	[799] = { [798] = "", [802] = "", [796] = "", [795] = "" },
	[800] = {
		[798] = "",
		[803] = "",
		[790] = "",
		[793] = "",
		[792] = "",
		[797] = "",
		[791] = "",
		[804] = "",
		[789] = "",
	},
	[802] = { [798] = "", [805] = "", [799] = "" },
	[803] = { [804] = "", [800] = "", [791] = "", [793] = "", [792] = "" },
	[804] = { [805] = "", [803] = "", [793] = "", [800] = "" },
	[805] = { [802] = "", [804] = "" },
	[806] = { [3621] = "Jump", [807] = "", [813] = "", [2176] = "Jump1", [3620] = "Jump", [814] = "" },
	[807] = { [814] = "", [813] = "", [815] = "", [806] = "", [2177] = "Jump1", [808] = "", [2176] = "Jump1" },
	[808] = { [814] = "", [815] = "", [816] = "", [2178] = "Jump1", [2177] = "Jump1", [807] = "", [809] = "" },
	[809] = { [2178] = "Jump1", [810] = "", [808] = "", [815] = "", [816] = "", [817] = "" },
	[810] = { [809] = "", [811] = "", [816] = "", [818] = "", [817] = "" },
	[811] = { [819] = "", [812] = "", [810] = "", [818] = "", [817] = "" },
	[812] = { [811] = "", [819] = "", [818] = "" },
	[813] = { [3621] = "Jump", [814] = "", [820] = "", [806] = "", [3620] = "Jump", [821] = "", [807] = "" },
	[814] = { [822] = "", [807] = "", [813] = "", [820] = "", [806] = "", [815] = "", [821] = "", [808] = "" },
	[815] = { [822] = "", [814] = "", [808] = "", [821] = "", [823] = "", [809] = "", [816] = "", [807] = "" },
	[816] = { [822] = "", [810] = "", [808] = "", [824] = "", [823] = "", [815] = "", [809] = "", [817] = "" },
	[817] = { [825] = "", [810] = "", [809] = "", [824] = "", [811] = "", [823] = "", [816] = "", [818] = "" },
	[818] = { [825] = "", [810] = "", [812] = "", [824] = "", [811] = "", [826] = "", [819] = "", [817] = "" },
	[819] = { [825] = "", [811] = "", [826] = "", [818] = "", [812] = "" },
	[820] = { [3621] = "Jump", [814] = "", [813] = "", [827] = "", [828] = "", [821] = "" },
	[821] = { [822] = "", [814] = "", [820] = "", [827] = "", [828] = "", [815] = "", [829] = "", [813] = "" },
	[822] = { [830] = "", [814] = "", [828] = "", [816] = "", [823] = "", [815] = "", [821] = "", [829] = "" },
	[823] = { [830] = "", [829] = "", [822] = "", [824] = "", [831] = "", [815] = "", [816] = "", [817] = "" },
	[824] = { [825] = "", [832] = "", [830] = "", [818] = "", [823] = "", [831] = "", [816] = "", [817] = "" },
	[825] = { [831] = "", [832] = "", [819] = "", [824] = "", [833] = "", [826] = "", [818] = "", [817] = "" },
	[826] = { [825] = "", [819] = "", [833] = "", [818] = "", [832] = "" },
	[827] = { [2840] = "", [820] = "", [2843] = "", [828] = "", [835] = "", [821] = "", [834] = "" },
	[828] = { [822] = "", [829] = "", [820] = "", [827] = "", [834] = "", [835] = "", [821] = "", [836] = "" },
	[829] = { [822] = "", [835] = "", [823] = "", [837] = "", [828] = "", [836] = "", [821] = "", [830] = "" },
	[830] = { [822] = "", [829] = "", [836] = "", [837] = "", [823] = "", [831] = "", [824] = "", [838] = "" },
	[831] = { [830] = "", [832] = "", [839] = "", [824] = "", [838] = "", [837] = "", [825] = "", [823] = "" },
	[832] = { [825] = "", [826] = "", [839] = "", [824] = "", [838] = "", [831] = "", [840] = "", [833] = "" },
	[833] = { [840] = "", [832] = "", [839] = "", [826] = "", [825] = "" },
	[834] = { [2840] = "", [842] = "", [827] = "", [828] = "", [835] = "", [2843] = "", [841] = "" },
	[835] = { [841] = "", [829] = "", [842] = "", [827] = "", [828] = "", [834] = "", [836] = "", [843] = "" },
	[836] = { [844] = "", [829] = "", [842] = "", [837] = "", [828] = "", [835] = "", [830] = "", [843] = "" },
	[837] = { [844] = "", [829] = "", [845] = "", [830] = "", [838] = "", [836] = "", [831] = "", [843] = "" },
	[838] = { [830] = "", [832] = "", [845] = "", [837] = "", [846] = "", [831] = "", [844] = "", [839] = "" },
	[839] = { [840] = "", [832] = "", [845] = "", [833] = "", [846] = "", [831] = "", [838] = "", [847] = "" },
	[840] = { [832] = "", [839] = "", [833] = "", [846] = "", [847] = "" },
	[841] = { [2840] = "", [849] = "", [842] = "", [3619] = "", [835] = "", [834] = "", [2843] = "", [848] = "" },
	[842] = { [848] = "", [836] = "", [849] = "", [850] = "", [843] = "", [834] = "", [835] = "", [841] = "" },
	[843] = { [844] = "", [849] = "", [842] = "", [837] = "", [851] = "", [836] = "", [850] = "", [835] = "" },
	[844] = { [850] = "", [838] = "", [845] = "", [837] = "", [851] = "", [836] = "", [852] = "", [843] = "" },
	[845] = { [844] = "", [851] = "", [852] = "", [837] = "", [838] = "", [839] = "", [853] = "", [846] = "" },
	[846] = { [840] = "", [852] = "", [845] = "", [854] = "", [838] = "", [839] = "", [853] = "", [847] = "" },
	[847] = { [840] = "", [839] = "", [846] = "", [853] = "", [854] = "" },
	[848] = { [2840] = "", [849] = "", [855] = "", [3619] = "", [842] = "", [856] = "", [2843] = "", [841] = "" },
	[849] = { [855] = "", [843] = "", [842] = "", [857] = "", [850] = "", [856] = "", [848] = "", [841] = "" },
	[850] = { [858] = "", [856] = "", [842] = "", [844] = "", [851] = "", [857] = "", [849] = "", [843] = "" },
	[851] = { [858] = "", [857] = "", [850] = "", [845] = "", [859] = "", [852] = "", [844] = "", [843] = "" },
	[852] = { [844] = "", [858] = "", [845] = "", [846] = "", [851] = "", [860] = "", [853] = "", [859] = "" },
	[853] = { [859] = "", [845] = "", [852] = "", [854] = "", [860] = "", [861] = "", [846] = "", [847] = "" },
	[854] = { [860] = "", [846] = "", [861] = "", [853] = "", [847] = "" },
	[855] = { [856] = "", [863] = "", [862] = "", [3619] = "", [849] = "", [848] = "" },
	[856] = { [857] = "", [850] = "", [849] = "", [863] = "", [862] = "", [864] = "", [855] = "", [848] = "" },
	[857] = { [858] = "", [865] = "", [849] = "", [863] = "", [851] = "", [864] = "", [856] = "", [850] = "" },
	[858] = { [866] = "", [865] = "", [857] = "", [852] = "", [851] = "", [864] = "", [859] = "", [850] = "" },
	[859] = { [858] = "", [865] = "", [852] = "", [860] = "", [866] = "", [867] = "", [853] = "", [851] = "" },
	[860] = { [868] = "", [866] = "", [852] = "", [854] = "", [867] = "", [861] = "", [853] = "", [859] = "" },
	[861] = { [868] = "", [854] = "", [860] = "", [853] = "", [867] = "" },
	[862] = { [3619] = "", [856] = "", [855] = "", [863] = "" },
	[863] = { [855] = "", [862] = "", [864] = "", [857] = "", [856] = "" },
	[864] = { [858] = "", [865] = "", [857] = "", [863] = "", [856] = "" },
	[865] = { [858] = "", [3601] = "", [857] = "", [866] = "", [864] = "", [859] = "" },
	[866] = { [858] = "", [865] = "", [3602] = "", [867] = "", [3601] = "", [860] = "", [859] = "" },
	[867] = { [868] = "", [3601] = "", [3602] = "", [859] = "", [861] = "", [860] = "", [866] = "" },
	[868] = { [3602] = "", [3601] = "", [867] = "", [861] = "", [860] = "" },
	[869] = { [873] = "", [2811] = "", [1256] = "", [870] = "", [1234] = "", [874] = "", [1245] = "" },
	[870] = { [873] = "", [2810] = "", [871] = "", [2811] = "", [869] = "", [874] = "", [875] = "" },
	[871] = { [2811] = "", [2810] = "", [874] = "", [876] = "", [870] = "", [872] = "", [875] = "" },
	[872] = { [2245] = "", [2810] = "", [2252] = "", [871] = "", [876] = "", [2238] = "", [875] = "", [2809] = "" },
	[873] = { [1256] = "", [1267] = "", [1245] = "", [877] = "", [870] = "", [869] = "", [874] = "", [878] = "" },
	[874] = { [873] = "", [877] = "", [871] = "", [878] = "", [870] = "", [869] = "", [875] = "", [879] = "" },
	[875] = { [878] = "", [872] = "", [880] = "", [871] = "", [870] = "", [879] = "", [874] = "", [876] = "" },
	[876] = { [2245] = "", [880] = "", [871] = "", [2252] = "", [879] = "", [872] = "", [875] = "" },
	[877] = { [873] = "", [1278] = "", [1267] = "", [878] = "", [882] = "", [1256] = "", [881] = "", [874] = "" },
	[878] = { [873] = "", [881] = "", [875] = "", [877] = "", [882] = "", [879] = "", [874] = "", [883] = "" },
	[879] = { [882] = "", [876] = "", [874] = "", [878] = "", [883] = "", [880] = "", [875] = "", [884] = "" },
	[880] = { [883] = "", [876] = "", [879] = "", [875] = "", [884] = "" },
	[881] = { [1278] = "", [1289] = "", [1267] = "", [877] = "", [882] = "", [878] = "", [886] = "", [885] = "" },
	[882] = { [878] = "", [879] = "", [886] = "", [877] = "", [883] = "", [887] = "", [881] = "", [885] = "" },
	[883] = { [886] = "", [879] = "", [888] = "", [878] = "", [882] = "", [887] = "", [880] = "", [884] = "" },
	[884] = { [887] = "", [883] = "", [879] = "", [880] = "", [888] = "" },
	[885] = { [1300] = "", [1289] = "", [1278] = "", [890] = "", [882] = "", [886] = "", [881] = "", [889] = "" },
	[886] = { [889] = "", [883] = "", [891] = "", [890] = "", [882] = "", [887] = "", [881] = "", [885] = "" },
	[887] = { [890] = "", [884] = "", [892] = "", [888] = "", [882] = "", [883] = "", [886] = "", [891] = "" },
	[888] = { [892] = "", [883] = "", [887] = "", [891] = "", [884] = "" },
	[889] = { [1311] = "", [893] = "", [1300] = "", [1289] = "", [886] = "", [894] = "", [890] = "", [885] = "" },
	[890] = { [889] = "", [893] = "", [891] = "", [895] = "", [894] = "", [887] = "", [886] = "", [885] = "" },
	[891] = { [894] = "", [890] = "", [892] = "", [895] = "", [896] = "", [887] = "", [886] = "", [888] = "" },
	[892] = { [2287] = "", [2280] = "", [2273] = "", [895] = "", [891] = "", [887] = "", [896] = "", [888] = "" },
	[893] = { [1322] = "", [1311] = "", [1300] = "", [894] = "", [897] = "", [898] = "", [890] = "", [889] = "" },
	[894] = { [899] = "", [893] = "", [891] = "", [895] = "", [897] = "", [898] = "", [890] = "", [889] = "" },
	[895] = { [899] = "", [894] = "", [892] = "", [900] = "", [896] = "", [898] = "", [890] = "", [891] = "" },
	[896] = { [899] = "", [2280] = "", [892] = "", [895] = "", [2294] = "", [2287] = "", [900] = "", [891] = "" },
	[897] = { [2182] = "", [893] = "", [902] = "", [1322] = "", [1311] = "", [898] = "", [901] = "", [894] = "" },
	[898] = { [899] = "", [893] = "", [902] = "", [895] = "", [897] = "", [903] = "", [901] = "", [894] = "" },
	[899] = { [904] = "", [903] = "", [902] = "", [895] = "", [900] = "", [898] = "", [896] = "", [894] = "" },
	[900] = { [904] = "", [2294] = "", [895] = "", [2287] = "", [903] = "", [896] = "", [899] = "" },
	[901] = { [906] = "", [2186] = "", [902] = "", [2182] = "", [897] = "", [898] = "", [1322] = "", [905] = "" },
	[902] = { [906] = "", [905] = "", [907] = "", [899] = "", [897] = "", [898] = "", [901] = "", [903] = "" },
	[903] = { [899] = "", [906] = "", [907] = "", [900] = "", [904] = "", [898] = "", [908] = "", [902] = "" },
	[904] = { [899] = "", [907] = "", [900] = "", [903] = "", [908] = "" },
	[905] = { [906] = "", [2182] = "", [902] = "", [2190] = "", [910] = "", [2186] = "", [901] = "", [909] = "" },
	[906] = { [905] = "", [907] = "", [902] = "", [911] = "", [910] = "", [903] = "", [901] = "", [909] = "" },
	[907] = { [906] = "", [910] = "", [911] = "", [904] = "", [912] = "", [903] = "", [908] = "", [902] = "" },
	[908] = { [904] = "", [907] = "", [912] = "", [903] = "", [911] = "" },
	[909] = { [906] = "", [914] = "", [905] = "", [2190] = "", [910] = "", [2186] = "", [913] = "", [2194] = "" },
	[910] = { [906] = "", [914] = "", [911] = "", [913] = "", [905] = "", [907] = "", [915] = "", [909] = "" },
	[911] = { [906] = "", [914] = "", [907] = "", [908] = "", [910] = "", [916] = "", [915] = "", [912] = "" },
	[912] = { [916] = "", [907] = "", [915] = "", [908] = "", [911] = "" },
	[913] = { [2198] = "", [914] = "", [2194] = "", [2190] = "", [910] = "", [918] = "", [917] = "", [909] = "" },
	[914] = { [919] = "", [917] = "", [911] = "", [915] = "", [910] = "", [918] = "", [913] = "", [909] = "" },
	[915] = { [919] = "", [914] = "", [911] = "", [912] = "", [910] = "", [918] = "", [916] = "", [920] = "" },
	[916] = { [919] = "", [911] = "", [912] = "", [915] = "", [920] = "" },
	[917] = { [2202] = "", [922] = "", [2198] = "", [921] = "", [914] = "", [918] = "", [913] = "", [2194] = "" },
	[918] = { [919] = "", [914] = "", [921] = "", [915] = "", [913] = "", [922] = "", [917] = "", [923] = "" },
	[919] = { [924] = "", [914] = "", [922] = "", [916] = "", [920] = "", [918] = "", [915] = "", [923] = "" },
	[920] = { [924] = "", [916] = "", [919] = "", [915] = "", [923] = "" },
	[921] = { [2202] = "", [922] = "", [2859] = "", [2198] = "", [918] = "", [917] = "" },
	[922] = { [919] = "", [2859] = "", [921] = "", [918] = "", [917] = "", [923] = "" },
	[923] = { [924] = "", [922] = "", [918] = "", [919] = "", [920] = "" },
	[924] = { [919] = "", [923] = "", [920] = "" },
	[925] = { [3458] = "", [3457] = "", [936] = "", [3417] = "Jump", [937] = "" },
	[929] = { [939] = "", [3396] = "", [941] = "", [930] = "", [3398] = "", [940] = "" },
	[930] = { [931] = "", [3396] = "", [929] = "", [940] = "", [942] = "", [941] = "" },
	[931] = { [943] = "", [942] = "", [932] = "", [930] = "", [941] = "" },
	[932] = { [931] = "", [943] = "", [944] = "", [942] = "", [933] = "" },
	[933] = { [945] = "", [944] = "", [943] = "", [934] = "", [932] = "" },
	[934] = { [945] = "", [946] = "", [935] = "", [944] = "", [933] = "" },
	[935] = { [945] = "", [946] = "", [3395] = "", [934] = "" },
	[936] = { [3458] = "", [3457] = "", [925] = "", [937] = "", [947] = "", [948] = "" },
	[937] = { [938] = "", [936] = "", [949] = "", [925] = "", [947] = "", [948] = "" },
	[938] = { [939] = "", [3418] = "Jump", [949] = "", [950] = "", [937] = "", [948] = "" },
	[939] = { [938] = "", [3418] = "Jump", [929] = "", [949] = "", [950] = "", [951] = "", [940] = "" },
	[940] = { [950] = "", [939] = "", [930] = "", [929] = "", [951] = "", [952] = "", [941] = "" },
	[941] = { [951] = "", [931] = "", [953] = "", [929] = "", [942] = "", [952] = "", [930] = "", [940] = "" },
	[942] = { [954] = "", [931] = "", [943] = "", [952] = "", [953] = "", [932] = "", [930] = "", [941] = "" },
	[943] = { [954] = "", [931] = "", [953] = "", [933] = "", [944] = "", [932] = "", [942] = "", [955] = "" },
	[944] = { [945] = "", [954] = "", [943] = "", [956] = "", [934] = "", [932] = "", [955] = "", [933] = "" },
	[945] = { [955] = "", [944] = "", [956] = "", [935] = "", [934] = "", [957] = "", [946] = "", [933] = "" },
	[946] = { [945] = "", [956] = "", [934] = "", [957] = "", [935] = "" },
	[947] = { [3458] = "", [958] = "", [936] = "", [3430] = "", [3457] = "", [937] = "", [959] = "", [948] = "" },
	[948] = { [958] = "", [959] = "", [936] = "", [949] = "", [938] = "", [937] = "", [947] = "", [960] = "" },
	[949] = { [959] = "", [938] = "", [939] = "", [961] = "", [950] = "", [937] = "", [960] = "", [948] = "" },
	[950] = { [960] = "", [939] = "", [940] = "", [949] = "", [938] = "", [951] = "", [962] = "", [961] = "" },
	[951] = { [961] = "", [939] = "", [941] = "", [963] = "", [952] = "", [950] = "", [962] = "", [940] = "" },
	[952] = { [962] = "", [964] = "", [942] = "", [951] = "", [953] = "", [941] = "", [963] = "", [940] = "" },
	[953] = { [954] = "", [964] = "", [943] = "", [963] = "", [965] = "", [952] = "", [942] = "", [941] = "" },
	[954] = { [965] = "", [944] = "", [943] = "", [964] = "", [966] = "", [955] = "", [942] = "", [953] = "" },
	[955] = { [954] = "", [944] = "", [943] = "", [965] = "", [945] = "", [967] = "", [966] = "", [956] = "" },
	[956] = { [945] = "", [944] = "", [966] = "", [946] = "", [968] = "", [957] = "", [967] = "", [955] = "" },
	[957] = { [945] = "", [946] = "", [956] = "", [967] = "", [968] = "" },
	[958] = { [970] = "", [959] = "", [969] = "", [947] = "", [948] = "" },
	[959] = { [970] = "", [958] = "", [969] = "", [949] = "", [971] = "", [960] = "", [947] = "", [948] = "" },
	[960] = { [970] = "", [959] = "", [961] = "", [949] = "", [972] = "", [950] = "", [971] = "", [948] = "" },
	[961] = { [971] = "", [960] = "", [951] = "", [949] = "", [972] = "", [950] = "", [962] = "", [973] = "" },
	[962] = { [974] = "", [972] = "", [952] = "", [951] = "", [973] = "", [950] = "", [963] = "", [961] = "" },
	[963] = { [974] = "", [964] = "", [973] = "", [951] = "", [975] = "", [952] = "", [962] = "", [953] = "" },
	[964] = { [965] = "", [976] = "", [974] = "", [954] = "", [975] = "", [952] = "", [963] = "", [953] = "" },
	[965] = { [954] = "", [976] = "", [977] = "", [955] = "", [975] = "", [964] = "", [966] = "", [953] = "" },
	[966] = { [965] = "", [978] = "", [956] = "", [976] = "", [977] = "", [954] = "", [967] = "", [955] = "" },
	[967] = { [977] = "", [978] = "", [956] = "", [979] = "", [957] = "", [968] = "", [966] = "", [955] = "" },
	[968] = { [978] = "", [956] = "", [979] = "", [967] = "", [957] = "" },
	[969] = { [970] = "", [958] = "", [981] = "", [980] = "", [959] = "" },
	[970] = { [969] = "", [959] = "", [960] = "", [981] = "", [980] = "", [982] = "", [971] = "", [958] = "" },
	[971] = { [970] = "", [960] = "", [981] = "", [983] = "", [959] = "", [972] = "", [982] = "", [961] = "" },
	[972] = { [982] = "", [960] = "", [962] = "", [983] = "", [984] = "", [973] = "", [971] = "", [961] = "" },
	[973] = { [974] = "", [972] = "", [963] = "", [983] = "", [985] = "", [984] = "", [962] = "", [961] = "" },
	[974] = { [984] = "", [964] = "", [986] = "", [985] = "", [975] = "", [962] = "", [963] = "", [973] = "" },
	[975] = { [974] = "", [964] = "", [985] = "", [965] = "", [963] = "", [976] = "", [986] = "", [987] = "" },
	[976] = { [965] = "", [964] = "", [986] = "", [988] = "", [975] = "", [977] = "", [966] = "", [987] = "" },
	[977] = { [965] = "", [976] = "", [978] = "", [988] = "", [967] = "", [989] = "", [966] = "", [987] = "" },
	[978] = { [989] = "", [990] = "", [988] = "", [979] = "", [968] = "", [966] = "", [967] = "", [977] = "" },
	[979] = { [989] = "", [978] = "", [990] = "", [967] = "", [968] = "" },
	[980] = { [969] = "", [992] = "", [981] = "", [991] = "", [970] = "" },
	[981] = { [969] = "", [992] = "", [991] = "", [971] = "", [980] = "", [993] = "", [982] = "", [970] = "" },
	[982] = { [970] = "", [993] = "", [994] = "", [981] = "", [992] = "", [972] = "", [971] = "", [983] = "" },
	[983] = { [993] = "", [972] = "", [994] = "", [995] = "", [971] = "", [984] = "", [982] = "", [973] = "" },
	[984] = { [974] = "", [972] = "", [994] = "", [983] = "", [996] = "", [985] = "", [995] = "", [973] = "" },
	[985] = { [974] = "", [995] = "", [997] = "", [996] = "", [975] = "", [986] = "", [984] = "", [973] = "" },
	[986] = { [974] = "", [998] = "", [996] = "", [997] = "", [975] = "", [976] = "", [987] = "", [985] = "" },
	[987] = { [997] = "", [998] = "", [976] = "", [988] = "", [975] = "", [999] = "", [986] = "", [977] = "" },
	[988] = { [989] = "", [976] = "", [998] = "", [978] = "", [987] = "", [999] = "", [1000] = "", [977] = "" },
	[989] = { [990] = "", [978] = "", [979] = "", [988] = "", [1001] = "", [999] = "", [1000] = "", [977] = "" },
	[990] = { [989] = "", [978] = "", [3179] = "", [979] = "", [3178] = "", [1000] = "", [1001] = "" },
	[991] = { [1003] = "", [992] = "", [981] = "", [980] = "" },
	[992] = { [1003] = "", [993] = "", [982] = "", [981] = "", [980] = "", [1004] = "", [991] = "" },
	[993] = { [1003] = "", [992] = "", [994] = "", [981] = "", [983] = "", [1004] = "", [982] = "", [1005] = "" },
	[994] = { [995] = "", [993] = "", [1006] = "", [983] = "", [984] = "", [1004] = "", [982] = "", [1005] = "" },
	[995] = { [985] = "", [1005] = "", [994] = "", [983] = "", [1006] = "", [996] = "", [984] = "", [1007] = "" },
	[996] = { [1008] = "", [986] = "", [1006] = "", [995] = "", [997] = "", [1007] = "", [984] = "", [985] = "" },
	[997] = { [1008] = "", [998] = "", [1007] = "", [996] = "", [987] = "", [1009] = "", [986] = "", [985] = "" },
	[998] = { [1008] = "", [1009] = "", [988] = "", [997] = "", [1010] = "", [999] = "", [986] = "", [987] = "" },
	[999] = { [1011] = "", [998] = "", [1009] = "", [988] = "", [989] = "", [1010] = "", [1000] = "", [987] = "" },
	[1000] = { [1011] = "", [990] = "", [1010] = "", [988] = "", [1001] = "", [999] = "", [1012] = "", [989] = "" },
	[1001] = { [989] = "", [990] = "", [3179] = "", [3178] = "", [1011] = "", [1012] = "", [1000] = "" },
	[1003] = { [1015] = "", [992] = "", [993] = "", [1004] = "", [991] = "" },
	[1004] = { [1015] = "", [993] = "", [994] = "", [1016] = "", [1005] = "", [1003] = "", [992] = "" },
	[1005] = { [1015] = "", [993] = "", [994] = "", [1016] = "", [995] = "", [1004] = "", [1017] = "", [1006] = "" },
	[1006] = { [1016] = "", [1005] = "", [994] = "", [995] = "", [996] = "", [1018] = "", [1017] = "", [1007] = "" },
	[1007] = { [1008] = "", [1018] = "", [1006] = "", [995] = "", [997] = "", [1019] = "", [1017] = "", [996] = "" },
	[1008] = { [1019] = "", [1009] = "", [1018] = "", [996] = "", [998] = "", [1020] = "", [997] = "", [1007] = "" },
	[1009] = { [1020] = "", [998] = "", [1019] = "", [997] = "", [1021] = "", [999] = "", [1010] = "", [1008] = "" },
	[1010] = { [1021] = "", [1009] = "", [1020] = "", [1011] = "", [1022] = "", [999] = "", [1000] = "", [998] = "" },
	[1011] = { [1023] = "", [1010] = "", [1021] = "", [1001] = "", [1012] = "", [999] = "", [1000] = "", [1022] = "" },
	[1012] = { [1023] = "", [1022] = "", [3179] = "", [1001] = "", [3178] = "", [1000] = "", [1011] = "" },
	[1015] = { [1003] = "", [1016] = "", [1004] = "", [1005] = "", [3419] = "Jump" },
	[1016] = { [1015] = "", [1005] = "", [1006] = "", [3424] = "", [1004] = "", [1017] = "" },
	[1017] = { [1005] = "", [1006] = "", [1016] = "", [3424] = "", [3423] = "", [1018] = "", [1007] = "" },
	[1018] = { [1019] = "", [1006] = "", [3424] = "", [3422] = "", [1008] = "", [1017] = "", [1007] = "" },
	[1019] = { [1020] = "", [1009] = "", [1018] = "", [3429] = "", [1008] = "", [1007] = "" },
	[1020] = { [1019] = "", [1009] = "", [3429] = "", [3426] = "", [1010] = "", [1008] = "", [1021] = "" },
	[1021] = { [1020] = "", [1010] = "", [1011] = "", [1009] = "", [1022] = "" },
	[1022] = { [1021] = "", [1010] = "", [1011] = "", [1012] = "", [1023] = "" },
	[1023] = { [1011] = "", [1022] = "", [1012] = "" },
	[1027] = { [1034] = "", [1028] = "", [1033] = "", [1032] = "" },
	[1028] = { [1035] = "", [1027] = "", [1033] = "", [1034] = "", [1029] = "" },
	[1029] = { [1035] = "", [1028] = "", [1034] = "" },
	[1030] = { [1037] = "", [1036] = "", [1031] = "" },
	[1031] = { [1032] = "", [1036] = "", [1037] = "", [1038] = "", [1030] = "" },
	[1032] = { [1037] = "", [1039] = "", [1031] = "", [1027] = "", [1033] = "", [1038] = "" },
	[1033] = { [1032] = "", [1039] = "", [1038] = "", [1027] = "", [1040] = "", [1028] = "", [1034] = "" },
	[1034] = { [1035] = "", [1028] = "", [1039] = "", [1029] = "", [1027] = "", [1033] = "", [1040] = "", [1041] = "" },
	[1035] = { [1034] = "", [1028] = "", [1040] = "", [1041] = "", [1029] = "" },
	[1036] = { [3396] = "", [1031] = "", [1037] = "", [1030] = "" },
	[1037] = { [1032] = "", [1038] = "", [1031] = "", [1036] = "", [1030] = "" },
	[1038] = { [1032] = "", [1039] = "", [1031] = "", [1037] = "", [1033] = "" },
	[1039] = { [1032] = "", [1034] = "", [1038] = "", [1040] = "", [1033] = "" },
	[1040] = { [1034] = "", [1039] = "", [1041] = "", [1035] = "", [1033] = "" },
	[1041] = { [1034] = "", [1040] = "", [1035] = "" },
	[1048] = { [1049] = "", [1060] = "", [1059] = "" },
	[1049] = { [1060] = "", [1050] = "", [1059] = "", [1048] = "", [1061] = "" },
	[1050] = { [1060] = "", [1062] = "", [1051] = "", [1049] = "", [1061] = "" },
	[1051] = { [1050] = "", [1063] = "", [1062] = "", [1052] = "", [1061] = "" },
	[1052] = { [1064] = "", [1053] = "", [1063] = "", [1051] = "", [1062] = "" },
	[1053] = { [1064] = "", [1052] = "", [1063] = "", [1054] = "", [1065] = "" },
	[1054] = { [1055] = "", [1064] = "", [1053] = "", [1066] = "", [1065] = "" },
	[1055] = { [1054] = "", [1066] = "", [1067] = "", [1056] = "", [1065] = "" },
	[1056] = { [1055] = "", [1057] = "", [1066] = "", [1068] = "", [1067] = "" },
	[1057] = { [1067] = "", [1069] = "", [1068] = "", [1058] = "", [1056] = "" },
	[1058] = { [1068] = "", [1069] = "", [1057] = "" },
	[1059] = { [1070] = "", [1048] = "", [1071] = "", [1049] = "", [1060] = "" },
	[1060] = { [1070] = "", [1050] = "", [1048] = "", [1071] = "", [1072] = "", [1049] = "", [1061] = "", [1059] = "" },
	[1061] = { [1071] = "", [1051] = "", [1060] = "", [1050] = "", [1073] = "", [1049] = "", [1062] = "", [1072] = "" },
	[1062] = { [1072] = "", [1052] = "", [1073] = "", [1050] = "", [1063] = "", [1051] = "", [1074] = "", [1061] = "" },
	[1063] = { [1073] = "", [1053] = "", [1064] = "", [1052] = "", [1075] = "", [1051] = "", [1074] = "", [1062] = "" },
	[1064] = { [1074] = "", [1076] = "", [1075] = "", [1052] = "", [1063] = "", [1053] = "", [1054] = "", [1065] = "" },
	[1065] = { [1055] = "", [1076] = "", [1064] = "", [1053] = "", [1066] = "", [1077] = "", [1054] = "", [1075] = "" },
	[1066] = { [1055] = "", [1076] = "", [1056] = "", [1067] = "", [1078] = "", [1077] = "", [1054] = "", [1065] = "" },
	[1067] = { [1055] = "", [1077] = "", [1079] = "", [1057] = "", [1066] = "", [1068] = "", [1056] = "", [1078] = "" },
	[1068] = { [1067] = "", [1058] = "", [1079] = "", [1057] = "", [1078] = "", [1069] = "", [1056] = "", [1080] = "" },
	[1069] = { [1079] = "", [1057] = "", [1068] = "", [1058] = "", [1080] = "" },
	[1070] = { [1081] = "", [1071] = "", [1082] = "", [1060] = "", [1059] = "" },
	[1071] = { [1070] = "", [1081] = "", [1060] = "", [1072] = "", [1061] = "", [1082] = "", [1083] = "", [1059] = "" },
	[1072] = { [1083] = "", [1082] = "", [1060] = "", [1071] = "", [1084] = "", [1062] = "", [1073] = "", [1061] = "" },
	[1073] = { [1083] = "", [1085] = "", [1084] = "", [1072] = "", [1063] = "", [1062] = "", [1074] = "", [1061] = "" },
	[1074] = { [1084] = "", [1085] = "", [1075] = "", [1073] = "", [1063] = "", [1062] = "", [1064] = "", [1086] = "" },
	[1075] = { [1085] = "", [1076] = "", [1064] = "", [1086] = "", [1063] = "", [1087] = "", [1074] = "", [1065] = "" },
	[1076] = { [1088] = "", [1087] = "", [1064] = "", [1086] = "", [1066] = "", [1077] = "", [1075] = "", [1065] = "" },
	[1077] = { [1087] = "", [1076] = "", [1078] = "", [1089] = "", [1066] = "", [1088] = "", [1067] = "", [1065] = "" },
	[1078] = { [1088] = "", [1068] = "", [1079] = "", [1089] = "", [1066] = "", [1077] = "", [1067] = "", [1090] = "" },
	[1079] = { [1067] = "", [1069] = "", [1091] = "", [1089] = "", [1078] = "", [1068] = "", [1090] = "", [1080] = "" },
	[1080] = { [1079] = "", [1090] = "", [1068] = "", [1069] = "", [1091] = "" },
	[1081] = { [1070] = "", [1071] = "", [1082] = "", [1093] = "", [1092] = "" },
	[1082] = { [1070] = "", [1092] = "", [1081] = "", [1071] = "", [1072] = "", [1094] = "", [1083] = "", [1093] = "" },
	[1083] = { [1093] = "", [1073] = "", [1094] = "", [1071] = "", [1072] = "", [1082] = "", [1084] = "", [1095] = "" },
	[1084] = { [1083] = "", [1085] = "", [1094] = "", [1072] = "", [1096] = "", [1073] = "", [1074] = "", [1095] = "" },
	[1085] = { [1084] = "", [1097] = "", [1075] = "", [1073] = "", [1096] = "", [1086] = "", [1074] = "", [1095] = "" },
	[1086] = { [1096] = "", [1085] = "", [1075] = "", [1076] = "", [1097] = "", [1098] = "", [1074] = "", [1087] = "" },
	[1087] = { [1097] = "", [1076] = "", [1075] = "", [1086] = "", [1098] = "", [1088] = "", [1077] = "", [1099] = "" },
	[1088] = { [1098] = "", [1076] = "", [1099] = "", [1089] = "", [1078] = "", [1077] = "", [1100] = "", [1087] = "" },
	[1089] = { [1099] = "", [1079] = "", [1101] = "", [1090] = "", [1078] = "", [1088] = "", [1100] = "", [1077] = "" },
	[1090] = { [1100] = "", [1101] = "", [1079] = "", [1089] = "", [1078] = "", [1091] = "", [1102] = "", [1080] = "" },
	[1091] = { [1079] = "", [1101] = "", [1102] = "", [1090] = "", [1080] = "" },
	[1092] = { [1081] = "", [1082] = "", [1093] = "" },
	[1093] = { [1083] = "", [1081] = "", [1094] = "", [1082] = "", [1092] = "" },
	[1094] = { [1083] = "", [1084] = "", [1082] = "", [1095] = "", [1093] = "" },
	[1095] = { [1083] = "", [1085] = "", [1094] = "", [1084] = "", [1096] = "" },
	[1096] = { [1085] = "", [1086] = "", [1084] = "", [1097] = "", [1095] = "" },
	[1097] = { [1087] = "", [1086] = "", [1096] = "", [1098] = "", [1085] = "" },
	[1098] = { [1087] = "", [1099] = "", [1086] = "", [1097] = "", [1088] = "", [1110] = "" },
	[1099] = { [1087] = "", [1110] = "", [1089] = "", [1098] = "", [1088] = "", [1100] = "", [1111] = "" },
	[1100] = { [1110] = "", [1101] = "", [1099] = "", [1089] = "", [1112] = "", [1088] = "", [1090] = "", [1111] = "" },
	[1101] = { [1102] = "", [1113] = "", [1111] = "", [1089] = "", [1112] = "", [1091] = "", [1090] = "", [1100] = "" },
	[1102] = { [1113] = "", [1101] = "", [1112] = "", [1091] = "", [1090] = "", [3433] = "" },
	[1110] = { [1100] = "", [1099] = "", [1122] = "", [1098] = "", [1121] = "", [3464] = "Jump", [1111] = "" },
	[1111] = { [1122] = "", [1101] = "", [1099] = "", [1123] = "", [1112] = "", [1121] = "", [1100] = "", [1110] = "" },
	[1112] = { [1122] = "", [1113] = "", [1101] = "", [1102] = "", [1123] = "", [1124] = "", [1100] = "", [1111] = "" },
	[1113] = { [3433] = "", [1101] = "", [3431] = "", [1112] = "", [1124] = "", [1102] = "", [1123] = "" },
	[1121] = { [1133] = "", [1110] = "", [1111] = "", [1122] = "", [3464] = "Jump", [1132] = "" },
	[1122] = { [1134] = "", [1111] = "", [1110] = "", [1112] = "", [1123] = "", [1121] = "", [1133] = "", [1132] = "" },
	[1123] = { [1134] = "", [1113] = "", [1111] = "", [1135] = "", [1112] = "", [1124] = "", [1122] = "", [1133] = "" },
	[1124] = { [1134] = "", [1113] = "", [1135] = "", [1123] = "", [3431] = "", [3433] = "", [1112] = "" },
	[1132] = { [1143] = "", [1133] = "", [3464] = "Jump", [1121] = "", [1122] = "", [1144] = "" },
	[1133] = { [1134] = "", [1143] = "", [1145] = "", [1144] = "", [1123] = "", [1121] = "", [1122] = "", [1132] = "" },
	[1134] = { [1144] = "", [1145] = "", [1133] = "", [1135] = "", [1123] = "", [1124] = "", [1122] = "", [1146] = "" },
	[1135] = { [1134] = "", [1145] = "", [3433] = "", [1123] = "", [1124] = "", [3431] = "", [1146] = "" },
	[1143] = { [1154] = "", [1153] = "", [1133] = "", [3464] = "Jump", [1155] = "", [1144] = "", [1132] = "" },
	[1144] = { [1134] = "", [1143] = "", [1133] = "", [1154] = "", [1156] = "", [1155] = "", [1145] = "", [1132] = "" },
	[1145] = { [1134] = "", [1155] = "", [1133] = "", [1157] = "", [1135] = "", [1156] = "", [1144] = "", [1146] = "" },
	[1146] = { [1134] = "", [1145] = "", [1135] = "", [1156] = "", [3431] = "", [1157] = "" },
	[1147] = { [1159] = "", [1158] = "", [1148] = "" },
	[1148] = { [1147] = "", [1149] = "", [1158] = "", [1160] = "", [1159] = "" },
	[1149] = { [1150] = "", [1159] = "", [1160] = "", [1148] = "", [1161] = "" },
	[1150] = { [1161] = "", [1162] = "", [1160] = "", [1151] = "", [1149] = "" },
	[1151] = { [1150] = "", [1163] = "", [1152] = "", [1161] = "", [1162] = "" },
	[1152] = { [1163] = "", [1162] = "", [1151] = "", [1164] = "", [1153] = "" },
	[1153] = { [1164] = "", [1165] = "", [1152] = "", [1163] = "", [1143] = "", [1154] = "" },
	[1154] = { [1164] = "", [1153] = "", [1165] = "", [1143] = "", [1155] = "", [1144] = "", [1166] = "" },
	[1155] = { [1154] = "", [1143] = "", [1145] = "", [1165] = "", [1167] = "", [1156] = "", [1144] = "", [1166] = "" },
	[1156] = { [1167] = "", [1166] = "", [1145] = "", [1157] = "", [1168] = "", [1155] = "", [1144] = "", [1146] = "" },
	[1157] = { [1167] = "", [1145] = "", [1168] = "", [1156] = "", [3431] = "", [1146] = "" },
	[1158] = { [1169] = "", [1159] = "", [1170] = "", [1148] = "", [1147] = "" },
	[1159] = { [1169] = "", [1147] = "", [1149] = "", [1158] = "", [1160] = "", [1148] = "", [1171] = "", [1170] = "" },
	[1160] = { [1150] = "", [1159] = "", [1172] = "", [1170] = "", [1161] = "", [1148] = "", [1149] = "", [1171] = "" },
	[1161] = { [1171] = "", [1150] = "", [1172] = "", [1173] = "", [1160] = "", [1151] = "", [1149] = "", [1162] = "" },
	[1162] = { [1174] = "", [1161] = "", [1163] = "", [1152] = "", [1172] = "", [1151] = "", [1173] = "", [1150] = "" },
	[1163] = { [1174] = "", [1162] = "", [1175] = "", [1152] = "", [1173] = "", [1151] = "", [1153] = "", [1164] = "" },
	[1164] = { [1154] = "", [1153] = "", [1163] = "", [1152] = "", [1176] = "", [1174] = "", [1165] = "", [1175] = "" },
	[1165] = { [1154] = "", [1164] = "", [1175] = "", [1177] = "", [1176] = "", [1155] = "", [1153] = "", [1166] = "" },
	[1166] = { [1154] = "", [1178] = "", [1165] = "", [1156] = "", [1176] = "", [1155] = "", [1167] = "", [1177] = "" },
	[1167] = { [1177] = "", [1179] = "", [1178] = "", [1168] = "", [1157] = "", [1155] = "", [1156] = "", [1166] = "" },
	[1168] = { [1167] = "", [1179] = "", [1178] = "", [1157] = "", [1156] = "" },
	[1169] = { [1159] = "", [1158] = "", [1181] = "", [1170] = "", [1180] = "" },
	[1170] = { [1169] = "", [1159] = "", [1180] = "", [1158] = "", [1181] = "", [1160] = "", [1171] = "", [1182] = "" },
	[1171] = { [1181] = "", [1159] = "", [1172] = "", [1170] = "", [1160] = "", [1161] = "", [1183] = "", [1182] = "" },
	[1172] = { [1182] = "", [1161] = "", [1184] = "", [1162] = "", [1160] = "", [1173] = "", [1171] = "", [1183] = "" },
	[1173] = { [1174] = "", [1162] = "", [1172] = "", [1161] = "", [1163] = "", [1185] = "", [1184] = "", [1183] = "" },
	[1174] = { [1185] = "", [1173] = "", [1163] = "", [1184] = "", [1164] = "", [1175] = "", [1186] = "", [1162] = "" },
	[1175] = { [1174] = "", [1164] = "", [1163] = "", [1185] = "", [1176] = "", [1165] = "", [1186] = "", [1187] = "" },
	[1176] = { [1187] = "", [1164] = "", [1175] = "", [1188] = "", [1166] = "", [1165] = "", [1186] = "", [1177] = "" },
	[1177] = { [1167] = "", [1187] = "", [1165] = "", [1188] = "", [1176] = "", [1189] = "", [1178] = "", [1166] = "" },
	[1178] = { [1167] = "", [1179] = "", [1189] = "", [1168] = "", [1188] = "", [1177] = "", [1190] = "", [1166] = "" },
	[1179] = { [1167] = "", [1178] = "", [1168] = "", [1190] = "", [1189] = "" },
	[1180] = { [1169] = "", [1192] = "", [1170] = "", [1181] = "", [1191] = "" },
	[1181] = { [1169] = "", [1192] = "", [1191] = "", [1170] = "", [1193] = "", [1182] = "", [1171] = "", [1180] = "" },
	[1182] = { [1192] = "", [1194] = "", [1172] = "", [1170] = "", [1193] = "", [1181] = "", [1171] = "", [1183] = "" },
	[1183] = { [1195] = "", [1194] = "", [1172] = "", [1173] = "", [1193] = "", [1184] = "", [1171] = "", [1182] = "" },
	[1184] = { [1185] = "", [1173] = "", [1172] = "", [1194] = "", [1174] = "", [1196] = "", [1195] = "", [1183] = "" },
	[1185] = { [1196] = "", [1173] = "", [1184] = "", [1195] = "", [1197] = "", [1175] = "", [1186] = "", [1174] = "" },
	[1186] = { [1185] = "", [1196] = "", [1175] = "", [1176] = "", [1197] = "", [1198] = "", [1187] = "", [1174] = "" },
	[1187] = { [1197] = "", [1199] = "", [1175] = "", [1188] = "", [1176] = "", [1198] = "", [1186] = "", [1177] = "" },
	[1188] = { [1198] = "", [1199] = "", [1187] = "", [1178] = "", [1176] = "", [1200] = "", [1189] = "", [1177] = "" },
	[1189] = { [1199] = "", [1179] = "", [1178] = "", [1188] = "", [1201] = "", [1200] = "", [1190] = "", [1177] = "" },
	[1190] = { [1179] = "", [1189] = "", [1201] = "", [1200] = "", [1178] = "" },
	[1191] = { [1181] = "", [1192] = "", [1180] = "" },
	[1192] = { [1191] = "", [1193] = "", [1182] = "", [1181] = "", [1180] = "" },
	[1193] = { [1194] = "", [1181] = "", [1183] = "", [1192] = "", [1182] = "" },
	[1194] = { [1195] = "", [1184] = "", [1193] = "", [1183] = "", [1182] = "" },
	[1195] = { [1196] = "", [1194] = "", [1184] = "", [1185] = "", [1183] = "" },
	[1196] = { [1185] = "", [1195] = "", [1184] = "", [1197] = "", [1186] = "" },
	[1197] = { [1196] = "", [1198] = "", [1187] = "", [1186] = "", [1185] = "" },
	[1198] = { [1199] = "", [1187] = "", [1188] = "", [1197] = "", [1186] = "" },
	[1199] = { [1187] = "", [1188] = "", [1200] = "", [1189] = "", [1198] = "" },
	[1200] = { [1199] = "", [1189] = "", [1188] = "", [1201] = "", [1190] = "" },
	[1201] = { [3435] = "", [1200] = "", [1190] = "", [1189] = "" },
	[1202] = { [1214] = "", [1203] = "", [1213] = "" },
	[1203] = { [1204] = "", [1214] = "", [1213] = "", [1202] = "", [1215] = "" },
	[1204] = { [1205] = "", [1216] = "", [1214] = "", [1203] = "", [1215] = "" },
	[1205] = { [1217] = "", [1216] = "", [1206] = "", [1204] = "", [1215] = "" },
	[1206] = { [1218] = "", [1217] = "", [1205] = "", [1216] = "", [1207] = "" },
	[1207] = { [1218] = "", [1219] = "", [1217] = "", [1206] = "", [1208] = "" },
	[1208] = { [1220] = "", [1219] = "", [1209] = "", [2717] = "", [1218] = "", [2716] = "", [1207] = "" },
	[1209] = { [1220] = "", [1221] = "", [2718] = "", [1210] = "", [2717] = "", [2716] = "", [1208] = "", [1219] = "" },
	[1210] = { [1220] = "", [1221] = "", [1209] = "", [1211] = "", [2718] = "", [2717] = "", [1222] = "" },
	[1211] = { [1223] = "", [1221] = "", [1210] = "", [1222] = "" },
	[1213] = { [1225] = "", [1224] = "", [1214] = "", [1203] = "", [1202] = "" },
	[1214] = { [1225] = "", [1224] = "", [1204] = "", [1226] = "", [1203] = "", [1213] = "", [1202] = "", [1215] = "" },
	[1215] = { [1225] = "", [1205] = "", [1204] = "", [1214] = "", [1203] = "", [1216] = "", [1227] = "", [1226] = "" },
	[1216] = { [1226] = "", [1204] = "", [1205] = "", [1228] = "", [1217] = "", [1206] = "", [1227] = "", [1215] = "" },
	[1217] = { [1218] = "", [1227] = "", [1205] = "", [1216] = "", [1206] = "", [1207] = "", [1228] = "" },
	[1218] = { [1219] = "", [1217] = "", [1208] = "", [1206] = "", [1207] = "", [1228] = "" },
	[1219] = { [1218] = "", [1209] = "", [1208] = "", [1220] = "", [1207] = "", [1231] = "" },
	[1220] = { [1232] = "", [1219] = "", [1209] = "", [1210] = "", [1221] = "", [1208] = "", [1231] = "" },
	[1221] = { [1220] = "", [1231] = "", [1209] = "", [1210] = "", [1233] = "", [1211] = "", [1232] = "", [1222] = "" },
	[1222] = { [1232] = "", [1221] = "", [1211] = "", [1210] = "", [1233] = "", [1234] = "", [1223] = "" },
	[1223] = { [1211] = "", [1233] = "", [1234] = "", [1222] = "" },
	[1224] = { [1225] = "", [1236] = "", [1214] = "", [1213] = "", [1235] = "" },
	[1225] = { [1235] = "", [1224] = "", [1214] = "", [1215] = "", [1237] = "", [1213] = "", [1236] = "", [1226] = "" },
	[1226] = { [1225] = "", [1236] = "", [1214] = "", [1238] = "", [1216] = "", [1237] = "", [1227] = "", [1215] = "" },
	[1227] = { [1238] = "", [1228] = "", [1217] = "", [1226] = "", [1216] = "", [1237] = "", [1239] = "", [1215] = "" },
	[1228] = { [1218] = "", [1238] = "", [1217] = "", [1240] = "", [1216] = "", [1227] = "", [1239] = "" },
	[1231] = { [1220] = "", [1219] = "", [1232] = "", [1221] = "", [1241] = "", [1243] = "", [1242] = "" },
	[1232] = { [1220] = "", [1221] = "", [1242] = "", [1222] = "", [1243] = "", [1244] = "", [1233] = "", [1231] = "" },
	[1233] = { [1243] = "", [1221] = "", [1232] = "", [1223] = "", [1245] = "", [1244] = "", [1234] = "", [1222] = "" },
	[1234] = { [869] = "", [1223] = "", [1245] = "", [1244] = "", [1233] = "", [1222] = "" },
	[1235] = { [1225] = "", [1236] = "", [1246] = "", [1224] = "", [1247] = "" },
	[1236] = { [1225] = "", [1247] = "", [1224] = "", [1226] = "", [1246] = "", [1237] = "", [1248] = "", [1235] = "" },
	[1237] = { [1225] = "", [1236] = "", [1249] = "", [1247] = "", [1227] = "", [1238] = "", [1248] = "", [1226] = "" },
	[1238] = { [1248] = "", [1228] = "", [1249] = "", [1239] = "", [1250] = "", [1237] = "", [1227] = "", [1226] = "" },
	[1239] = { [1238] = "", [1249] = "", [1240] = "", [1250] = "", [1251] = "", [1227] = "", [1228] = "" },
	[1240] = { [1251] = "", [1250] = "", [1252] = "", [1241] = "", [1239] = "", [1228] = "" },
	[1241] = { [1253] = "", [1251] = "", [1240] = "", [1252] = "", [1242] = "", [1231] = "" },
	[1242] = { [1253] = "", [1252] = "", [1232] = "", [1243] = "", [1241] = "", [1254] = "", [1231] = "" },
	[1243] = { [1253] = "", [1233] = "", [1232] = "", [1255] = "", [1242] = "", [1244] = "", [1254] = "", [1231] = "" },
	[1244] = { [1256] = "", [1245] = "", [1232] = "", [1234] = "", [1243] = "", [1255] = "", [1254] = "", [1233] = "" },
	[1245] = { [1256] = "", [873] = "", [869] = "", [1233] = "", [1244] = "", [1255] = "", [1234] = "" },
	[1246] = { [1257] = "", [1247] = "", [1236] = "", [1258] = "", [1235] = "" },
	[1247] = { [1257] = "", [1236] = "", [1237] = "", [1259] = "", [1246] = "", [1258] = "", [1248] = "", [1235] = "" },
	[1248] = { [1238] = "", [1247] = "", [1249] = "", [1258] = "", [1236] = "", [1237] = "", [1260] = "", [1259] = "" },
	[1249] = { [1238] = "", [1248] = "", [1239] = "", [1261] = "", [1250] = "", [1237] = "", [1260] = "", [1259] = "" },
	[1250] = { [1238] = "", [1260] = "", [1249] = "", [1240] = "", [1251] = "", [1261] = "", [1239] = "", [1262] = "" },
	[1251] = { [1261] = "", [1252] = "", [1240] = "", [1263] = "", [1250] = "", [1241] = "", [1239] = "", [1262] = "" },
	[1252] = { [1251] = "", [1253] = "", [1240] = "", [1242] = "", [1263] = "", [1241] = "", [1264] = "", [1262] = "" },
	[1253] = { [1263] = "", [1243] = "", [1265] = "", [1242] = "", [1252] = "", [1264] = "", [1254] = "", [1241] = "" },
	[1254] = { [1253] = "", [1264] = "", [1244] = "", [1265] = "", [1242] = "", [1255] = "", [1243] = "", [1266] = "" },
	[1255] = { [1256] = "", [1265] = "", [1245] = "", [1267] = "", [1243] = "", [1244] = "", [1254] = "", [1266] = "" },
	[1256] = { [873] = "", [877] = "", [869] = "", [1267] = "", [1245] = "", [1255] = "", [1244] = "", [1266] = "" },
	[1257] = { [1247] = "", [1246] = "", [1258] = "", [1269] = "", [1268] = "" },
	[1258] = { [1247] = "", [1257] = "", [1248] = "", [1270] = "", [1246] = "", [1268] = "", [1269] = "", [1259] = "" },
	[1259] = { [1271] = "", [1247] = "", [1249] = "", [1270] = "", [1269] = "", [1258] = "", [1248] = "", [1260] = "" },
	[1260] = { [1271] = "", [1272] = "", [1249] = "", [1270] = "", [1250] = "", [1261] = "", [1248] = "", [1259] = "" },
	[1261] = { [1272] = "", [1271] = "", [1249] = "", [1251] = "", [1250] = "", [1273] = "", [1260] = "", [1262] = "" },
	[1262] = { [1251] = "", [1272] = "", [1252] = "", [1263] = "", [1250] = "", [1261] = "", [1274] = "", [1273] = "" },
	[1263] = { [1251] = "", [1273] = "", [1253] = "", [1275] = "", [1252] = "", [1264] = "", [1274] = "", [1262] = "" },
	[1264] = { [1253] = "", [1274] = "", [1265] = "", [1276] = "", [1252] = "", [1275] = "", [1254] = "", [1263] = "" },
	[1265] = { [1253] = "", [1277] = "", [1275] = "", [1255] = "", [1276] = "", [1264] = "", [1254] = "", [1266] = "" },
	[1266] = { [1256] = "", [1277] = "", [1276] = "", [1267] = "", [1265] = "", [1255] = "", [1254] = "", [1278] = "" },
	[1267] = { [1256] = "", [1277] = "", [873] = "", [877] = "", [1278] = "", [1255] = "", [881] = "", [1266] = "" },
	[1268] = { [1257] = "", [1280] = "", [1258] = "", [1269] = "", [1279] = "" },
	[1269] = { [1279] = "", [1257] = "", [1259] = "", [1270] = "", [1280] = "", [1258] = "", [1268] = "", [1281] = "" },
	[1270] = { [1271] = "", [1281] = "", [1260] = "", [1282] = "", [1280] = "", [1258] = "", [1269] = "", [1259] = "" },
	[1271] = { [1272] = "", [1281] = "", [1261] = "", [1270] = "", [1283] = "", [1282] = "", [1260] = "", [1259] = "" },
	[1272] = { [1271] = "", [1282] = "", [1262] = "", [1284] = "", [1260] = "", [1261] = "", [1283] = "", [1273] = "" },
	[1273] = { [1272] = "", [1285] = "", [1283] = "", [1284] = "", [1263] = "", [1261] = "", [1274] = "", [1262] = "" },
	[1274] = { [1286] = "", [1285] = "", [1264] = "", [1284] = "", [1263] = "", [1275] = "", [1273] = "", [1262] = "" },
	[1275] = { [1286] = "", [1285] = "", [1265] = "", [1287] = "", [1263] = "", [1264] = "", [1274] = "", [1276] = "" },
	[1276] = { [1286] = "", [1277] = "", [1264] = "", [1288] = "", [1265] = "", [1275] = "", [1287] = "", [1266] = "" },
	[1277] = { [1287] = "", [1289] = "", [1278] = "", [1267] = "", [1276] = "", [1265] = "", [1288] = "", [1266] = "" },
	[1278] = { [885] = "", [1277] = "", [881] = "", [1267] = "", [877] = "", [1289] = "", [1288] = "", [1266] = "" },
	[1279] = { [1291] = "", [1290] = "", [1280] = "", [1268] = "", [1269] = "" },
	[1280] = { [1291] = "", [1290] = "", [1292] = "", [1270] = "", [1281] = "", [1268] = "", [1269] = "", [1279] = "" },
	[1281] = { [1292] = "", [1291] = "", [1271] = "", [1270] = "", [1280] = "", [1282] = "", [1269] = "" },
	[1282] = { [1272] = "", [1270] = "", [1294] = "", [1271] = "", [1283] = "", [1281] = "" },
	[1283] = { [1271] = "", [1273] = "", [1284] = "", [1272] = "", [1282] = "", [1294] = "", [1295] = "" },
	[1284] = { [1272] = "", [1285] = "", [1294] = "", [1274] = "", [1296] = "", [1295] = "", [1283] = "", [1273] = "" },
	[1285] = { [1296] = "", [1295] = "", [1286] = "", [1284] = "", [1297] = "", [1275] = "", [1274] = "", [1273] = "" },
	[1286] = { [1298] = "", [1285] = "", [1296] = "", [1297] = "", [1276] = "", [1275] = "", [1274] = "", [1287] = "" },
	[1287] = { [1286] = "", [1277] = "", [1299] = "", [1297] = "", [1276] = "", [1275] = "", [1288] = "", [1298] = "" },
	[1288] = { [1298] = "", [1277] = "", [1278] = "", [1300] = "", [1276] = "", [1299] = "", [1287] = "", [1289] = "" },
	[1289] = { [889] = "", [1277] = "", [1288] = "", [881] = "", [1278] = "", [1299] = "", [1300] = "", [885] = "" },
	[1290] = { [1291] = "", [1302] = "", [1280] = "", [1301] = "", [1279] = "" },
	[1291] = { [1292] = "", [1302] = "", [1301] = "", [1290] = "", [1280] = "", [1281] = "", [1303] = "", [1279] = "" },
	[1292] = { [1291] = "", [1302] = "", [1304] = "", [1280] = "", [1303] = "", [1281] = "" },
	[1294] = { [1304] = "", [1306] = "", [1284] = "", [1283] = "", [1282] = "", [1305] = "", [1295] = "" },
	[1295] = { [1306] = "", [1285] = "", [1305] = "", [1284] = "", [1307] = "", [1296] = "", [1283] = "", [1294] = "" },
	[1296] = { [1307] = "", [1285] = "", [1306] = "", [1284] = "", [1286] = "", [1308] = "", [1297] = "", [1295] = "" },
	[1297] = { [1296] = "", [1308] = "", [1307] = "", [1286] = "", [1309] = "", [1298] = "", [1287] = "", [1285] = "" },
	[1298] = { [1286] = "", [1309] = "", [1310] = "", [1297] = "", [1308] = "", [1299] = "", [1287] = "", [1288] = "" },
	[1299] = { [1298] = "", [1289] = "", [1310] = "", [1309] = "", [1311] = "", [1300] = "", [1287] = "", [1288] = "" },
	[1300] = { [893] = "", [1289] = "", [1310] = "", [889] = "", [1311] = "", [1299] = "", [1288] = "", [885] = "" },
	[1301] = { [1291] = "", [1302] = "", [1313] = "", [1290] = "", [1312] = "" },
	[1302] = { [1291] = "", [1301] = "", [1313] = "", [1290] = "", [1314] = "", [1292] = "", [1303] = "", [1312] = "" },
	[1303] = { [1291] = "", [1302] = "", [1313] = "", [1315] = "", [1292] = "", [1314] = "", [1304] = "" },
	[1304] = { [1292] = "", [1314] = "", [1294] = "", [1315] = "", [1305] = "", [1303] = "", [1316] = "" },
	[1305] = { [1306] = "", [1317] = "", [1295] = "", [1315] = "", [1316] = "", [1294] = "", [1304] = "" },
	[1306] = { [1307] = "", [1316] = "", [1317] = "", [1296] = "", [1318] = "", [1305] = "", [1294] = "", [1295] = "" },
	[1307] = { [1306] = "", [1308] = "", [1317] = "", [1297] = "", [1318] = "", [1296] = "", [1319] = "", [1295] = "" },
	[1308] = { [1307] = "", [1309] = "", [1298] = "", [1297] = "", [1318] = "", [1320] = "", [1319] = "", [1296] = "" },
	[1309] = { [1298] = "", [1320] = "", [1310] = "", [1297] = "", [1299] = "", [1321] = "", [1319] = "", [1308] = "" },
	[1310] = { [1298] = "", [1309] = "", [1320] = "", [1300] = "", [1322] = "", [1321] = "", [1311] = "", [1299] = "" },
	[1311] = { [1321] = "", [893] = "", [1310] = "", [1322] = "", [897] = "", [1299] = "", [1300] = "", [889] = "" },
	[1312] = { [1301] = "", [1313] = "", [1302] = "" },
	[1313] = { [1301] = "", [1303] = "", [1302] = "", [1314] = "", [1312] = "" },
	[1314] = { [1302] = "", [1313] = "", [1315] = "", [1303] = "", [1304] = "" },
	[1315] = { [1305] = "", [1316] = "", [1314] = "", [1303] = "", [1304] = "" },
	[1316] = { [1306] = "", [1317] = "", [1315] = "", [1305] = "", [1304] = "" },
	[1317] = { [1306] = "", [1318] = "", [1307] = "", [1305] = "", [1316] = "" },
	[1318] = { [1306] = "", [1308] = "", [1317] = "", [1319] = "", [1307] = "" },
	[1319] = { [1307] = "", [1320] = "", [2179] = "", [1308] = "", [1318] = "", [2180] = "", [1309] = "", [2820] = "" },
	[1320] = { [2181] = "", [1309] = "", [1310] = "", [2180] = "", [2179] = "", [1321] = "", [1319] = "", [1308] = "" },
	[1321] = { [2182] = "", [1320] = "", [1310] = "", [1311] = "", [2180] = "", [2181] = "", [1322] = "", [1309] = "" },
	[1322] = { [2182] = "", [893] = "", [1310] = "", [2181] = "", [897] = "", [1321] = "", [1311] = "", [901] = "" },
	[1323] = { [1335] = "", [1334] = "", [3608] = "", [3609] = "", [3607] = "", [1324] = "" },
	[1324] = { [1335] = "", [1336] = "", [1334] = "", [1323] = "", [1325] = "" },
	[1325] = { [1324] = "", [1336] = "", [1326] = "", [1335] = "", [1337] = "" },
	[1326] = { [1336] = "", [1327] = "", [1338] = "", [1325] = "", [1337] = "" },
	[1327] = { [1339] = "", [1328] = "", [1326] = "", [1338] = "", [1337] = "" },
	[1328] = { [1329] = "", [1327] = "", [1339] = "", [1338] = "", [1340] = "" },
	[1329] = { [1339] = "", [1328] = "", [1340] = "", [1330] = "", [1341] = "" },
	[1330] = { [1331] = "", [1340] = "", [1329] = "", [1342] = "", [1341] = "" },
	[1331] = { [1330] = "", [1341] = "", [1343] = "", [1332] = "", [1342] = "" },
	[1332] = { [1331] = "", [1333] = "", [1343] = "", [1344] = "", [1342] = "" },
	[1333] = { [1343] = "", [1344] = "", [1332] = "" },
	[1334] = {
		[3608] = "",
		[1345] = "",
		[1323] = "",
		[3609] = "",
		[1346] = "",
		[1335] = "",
		[3611] = "",
		[1324] = "",
		[3610] = "",
	},
	[1335] = { [1324] = "", [1336] = "", [1334] = "", [1345] = "", [1323] = "", [1325] = "", [1346] = "", [1347] = "" },
	[1336] = { [1335] = "", [1346] = "", [1347] = "", [1348] = "", [1326] = "", [1324] = "", [1325] = "", [1337] = "" },
	[1337] = { [1347] = "", [1336] = "", [1349] = "", [1327] = "", [1326] = "", [1338] = "", [1325] = "", [1348] = "" },
	[1338] = { [1339] = "", [1328] = "", [1350] = "", [1327] = "", [1326] = "", [1348] = "", [1349] = "", [1337] = "" },
	[1339] = { [1329] = "", [1328] = "", [1350] = "", [1327] = "", [1349] = "", [1351] = "", [1338] = "", [1340] = "" },
	[1340] = { [1339] = "", [1328] = "", [1350] = "", [1330] = "", [1352] = "", [1329] = "", [1351] = "", [1341] = "" },
	[1341] = { [1329] = "", [1340] = "", [1331] = "", [1330] = "", [1352] = "", [1353] = "", [1351] = "", [1342] = "" },
	[1342] = { [1331] = "", [1352] = "", [1332] = "", [1330] = "", [1353] = "", [1343] = "", [1354] = "", [1341] = "" },
	[1343] = { [1354] = "", [1355] = "", [1333] = "", [1332] = "", [1353] = "", [1344] = "", [1331] = "", [1342] = "" },
	[1344] = { [1354] = "", [1332] = "", [1343] = "", [1333] = "", [1355] = "" },
	[1345] = {
		[3612] = "",
		[1357] = "",
		[1356] = "",
		[1442] = "Jump1",
		[1346] = "",
		[1335] = "",
		[3611] = "",
		[1334] = "",
		[3610] = "",
	},
	[1346] = { [1335] = "", [1357] = "", [1334] = "", [1356] = "", [1336] = "", [1358] = "", [1347] = "", [1345] = "" },
	[1347] = { [1335] = "", [1336] = "", [1359] = "", [1357] = "", [1337] = "", [1346] = "", [1358] = "", [1348] = "" },
	[1348] = { [1360] = "", [1336] = "", [1359] = "", [1358] = "", [1338] = "", [1349] = "", [1347] = "", [1337] = "" },
	[1349] = { [1360] = "", [1359] = "", [1350] = "", [1339] = "", [1361] = "", [1348] = "", [1338] = "", [1337] = "" },
	[1350] = { [1339] = "", [1362] = "", [1360] = "", [1340] = "", [1361] = "", [1351] = "", [1349] = "", [1338] = "" },
	[1351] = { [1339] = "", [1362] = "", [1350] = "", [1340] = "", [1352] = "", [1361] = "", [1341] = "", [1363] = "" },
	[1352] = { [1364] = "", [1362] = "", [1342] = "", [1340] = "", [1353] = "", [1363] = "", [1351] = "", [1341] = "" },
	[1353] = { [1364] = "", [1363] = "", [1354] = "", [1365] = "", [1352] = "", [1343] = "", [1342] = "", [1341] = "" },
	[1354] = { [1364] = "", [1366] = "", [1344] = "", [1365] = "", [1353] = "", [1343] = "", [1355] = "", [1342] = "" },
	[1355] = { [1354] = "", [1366] = "", [1344] = "", [1343] = "", [1365] = "" },
	[1356] = {
		[3612] = "",
		[1357] = "",
		[1368] = "",
		[1346] = "",
		[3613] = "",
		[3611] = "",
		[3614] = "",
		[1450] = "Jump1",
		[1367] = "",
		[1345] = "",
	},
	[1357] = { [1367] = "", [1345] = "", [1356] = "", [1347] = "", [1369] = "", [1368] = "", [1346] = "", [1358] = "" },
	[1358] = { [1370] = "", [1357] = "", [1359] = "", [1347] = "", [1369] = "", [1368] = "", [1346] = "", [1348] = "" },
	[1359] = { [1360] = "", [1369] = "", [1371] = "", [1349] = "", [1370] = "", [1358] = "", [1347] = "", [1348] = "" },
	[1360] = { [1370] = "", [1350] = "", [1359] = "", [1372] = "", [1361] = "", [1371] = "", [1349] = "", [1348] = "" },
	[1361] = { [1360] = "", [1362] = "", [1350] = "", [1371] = "", [1351] = "", [1373] = "", [1349] = "", [1372] = "" },
	[1362] = { [1374] = "", [1372] = "", [1350] = "", [1352] = "", [1361] = "", [1373] = "", [1351] = "", [1363] = "" },
	[1363] = { [1374] = "", [1362] = "", [1373] = "", [1375] = "", [1352] = "", [1353] = "", [1351] = "", [1364] = "" },
	[1364] = { [1354] = "", [1374] = "", [1376] = "", [1375] = "", [1352] = "", [1365] = "", [1353] = "", [1363] = "" },
	[1365] = { [1364] = "", [1366] = "", [1355] = "", [1375] = "", [1353] = "", [1377] = "", [1354] = "", [1376] = "" },
	[1366] = { [1354] = "", [1365] = "", [1377] = "", [1376] = "", [1355] = "" },
	[1367] = {
		[3612] = "",
		[1357] = "",
		[1356] = "",
		[1368] = "",
		[3613] = "",
		[1379] = "",
		[3614] = "",
		[1450] = "Jump1",
		[1458] = "Jump1",
		[3615] = "",
		[1378] = "",
	},
	[1368] = { [1367] = "", [1379] = "", [1356] = "", [1378] = "", [1369] = "", [1380] = "", [1358] = "", [1357] = "" },
	[1369] = { [1379] = "", [1357] = "", [1380] = "", [1359] = "", [1370] = "", [1368] = "", [1358] = "", [1381] = "" },
	[1370] = { [1360] = "", [1382] = "", [1359] = "", [1380] = "", [1381] = "", [1371] = "", [1358] = "", [1369] = "" },
	[1371] = { [1360] = "", [1382] = "", [1359] = "", [1381] = "", [1370] = "", [1361] = "", [1383] = "", [1372] = "" },
	[1372] = { [1360] = "", [1362] = "", [1371] = "", [1382] = "", [1383] = "", [1384] = "", [1373] = "", [1361] = "" },
	[1373] = { [1374] = "", [1362] = "", [1385] = "", [1383] = "", [1384] = "", [1363] = "", [1361] = "", [1372] = "" },
	[1374] = { [1364] = "", [1362] = "", [1385] = "", [1375] = "", [1384] = "", [1386] = "", [1373] = "", [1363] = "" },
	[1375] = { [1374] = "", [1365] = "", [1385] = "", [1387] = "", [1376] = "", [1386] = "", [1364] = "", [1363] = "" },
	[1376] = { [1364] = "", [1366] = "", [1375] = "", [1365] = "", [1377] = "", [1386] = "", [1387] = "", [1388] = "" },
	[1377] = { [1366] = "", [1365] = "", [1387] = "", [1388] = "", [1376] = "" },
	[1378] = {
		[3615] = "",
		[1389] = "",
		[1368] = "",
		[1390] = "",
		[3616] = "",
		[1379] = "",
		[3614] = "",
		[1458] = "Jump1",
		[1466] = "Jump1",
		[3617] = "",
		[1367] = "",
	},
	[1379] = { [1367] = "", [1389] = "", [1378] = "", [1380] = "", [1369] = "", [1368] = "", [1390] = "", [1391] = "" },
	[1380] = { [1381] = "", [1379] = "", [1370] = "", [1392] = "", [1369] = "", [1368] = "", [1390] = "", [1391] = "" },
	[1381] = { [1370] = "", [1392] = "", [1380] = "", [1371] = "", [1369] = "", [1393] = "", [1382] = "", [1391] = "" },
	[1382] = { [1393] = "", [1392] = "", [1371] = "", [1394] = "", [1381] = "", [1383] = "", [1370] = "", [1372] = "" },
	[1383] = { [1393] = "", [1382] = "", [1371] = "", [1384] = "", [1394] = "", [1395] = "", [1373] = "", [1372] = "" },
	[1384] = { [1374] = "", [1394] = "", [1395] = "", [1396] = "", [1383] = "", [1385] = "", [1373] = "", [1372] = "" },
	[1385] = { [1374] = "", [1397] = "", [1395] = "", [1375] = "", [1384] = "", [1386] = "", [1373] = "", [1396] = "" },
	[1386] = { [1374] = "", [1387] = "", [1385] = "", [1375] = "", [1396] = "", [1398] = "", [1397] = "", [1376] = "" },
	[1387] = { [1397] = "", [1388] = "", [1399] = "", [1375] = "", [1377] = "", [1386] = "", [1398] = "", [1376] = "" },
	[1388] = { [1387] = "", [1377] = "", [1399] = "", [1398] = "", [1376] = "" },
	[1389] = {
		[1401] = "",
		[1378] = "",
		[3618] = "",
		[1390] = "",
		[3616] = "",
		[1379] = "",
		[3617] = "",
		[1466] = "Jump1",
		[1474] = "Jump1",
		[1400] = "",
		[3615] = "",
	},
	[1390] = {
		[1401] = "",
		[1389] = "",
		[1402] = "",
		[1400] = "",
		[1379] = "",
		[3551] = "",
		[1378] = "",
		[1380] = "",
		[1391] = "",
	},
	[1391] = {
		[1401] = "",
		[1402] = "",
		[1390] = "",
		[1392] = "",
		[3551] = "",
		[1403] = "",
		[1381] = "",
		[1380] = "",
		[1379] = "",
		[3550] = "",
	},
	[1392] = {
		[1382] = "",
		[1393] = "",
		[3549] = "",
		[3551] = "",
		[3550] = "",
		[1402] = "",
		[1403] = "",
		[1381] = "",
		[1404] = "",
		[1380] = "",
		[1391] = "",
	},
	[1393] = {
		[1382] = "",
		[3547] = "",
		[3548] = "",
		[3549] = "",
		[3551] = "",
		[3550] = "",
		[1392] = "",
		[1383] = "",
		[1403] = "",
		[1394] = "",
		[1404] = "",
		[1381] = "",
		[1405] = "",
	},
	[1394] = {
		[1406] = "",
		[1382] = "",
		[1395] = "",
		[3546] = "",
		[3549] = "",
		[3547] = "",
		[3548] = "",
		[1393] = "",
		[1383] = "",
		[1404] = "",
		[1384] = "",
		[1405] = "",
	},
	[1395] = {
		[1406] = "",
		[3547] = "",
		[1385] = "",
		[3546] = "",
		[1407] = "",
		[3548] = "",
		[3545] = "",
		[1394] = "",
		[1384] = "",
		[1383] = "",
		[1396] = "",
		[1405] = "",
	},
	[1396] = {
		[1406] = "",
		[3547] = "",
		[1385] = "",
		[3544] = "",
		[1386] = "",
		[1407] = "",
		[3545] = "",
		[3546] = "",
		[1384] = "",
		[1395] = "",
		[1397] = "",
		[1408] = "",
	},
	[1397] = {
		[1385] = "",
		[1387] = "",
		[3544] = "",
		[1386] = "",
		[3543] = "",
		[1407] = "",
		[3542] = "",
		[1396] = "",
		[1409] = "",
		[1398] = "",
		[1408] = "",
	},
	[1398] = {
		[1410] = "",
		[1387] = "",
		[1386] = "",
		[1388] = "",
		[3542] = "",
		[3541] = "",
		[1408] = "",
		[1409] = "",
		[1397] = "",
		[1399] = "",
	},
	[1399] = { [1410] = "", [1387] = "", [1409] = "", [1398] = "", [1388] = "" },
	[1400] = {
		[3533] = "",
		[1389] = "",
		[3535] = "",
		[3534] = "",
		[1390] = "",
		[2152] = "",
		[2153] = "",
		[3617] = "",
		[2158] = "",
		[1401] = "",
		[3618] = "",
	},
	[1401] = {
		[3533] = "",
		[1389] = "",
		[1402] = "",
		[3535] = "",
		[3534] = "",
		[3536] = "",
		[1390] = "",
		[2152] = "",
		[1400] = "",
		[2153] = "",
		[1391] = "",
	},
	[1402] = {
		[1401] = "",
		[3536] = "",
		[1390] = "",
		[3563] = "",
		[1392] = "",
		[2153] = "",
		[1403] = "",
		[3537] = "",
		[3531] = "",
		[1391] = "",
	},
	[1403] = {
		[1393] = "",
		[3561] = "",
		[3524] = "",
		[3563] = "",
		[1392] = "",
		[3562] = "",
		[1404] = "",
		[1402] = "",
		[1391] = "",
	},
	[1404] = { [3561] = "", [1392] = "", [1393] = "", [1403] = "", [1394] = "", [3562] = "", [3560] = "", [1405] = "" },
	[1405] = { [1406] = "", [3561] = "", [1393] = "", [3560] = "", [1394] = "", [1404] = "", [1395] = "", [3559] = "" },
	[1406] = { [1407] = "", [3559] = "", [1395] = "", [3560] = "", [1394] = "", [3558] = "", [1396] = "", [1405] = "" },
	[1407] = { [1406] = "", [1395] = "", [1397] = "", [1396] = "", [3558] = "", [1408] = "", [3559] = "" },
	[1408] = { [1407] = "", [1398] = "", [3558] = "", [1396] = "", [3556] = "", [1397] = "", [1409] = "" },
	[1409] = { [3557] = "", [1410] = "", [3566] = "", [1408] = "", [1399] = "", [1397] = "", [1398] = "" },
	[1410] = { [1398] = "", [3565] = "", [3554] = "", [1399] = "", [1409] = "", [3555] = "" },
	[1411] = { [1420] = "", [1412] = "", [1419] = "" },
	[1412] = { [1421] = "", [1419] = "", [1413] = "", [1420] = "", [1411] = "" },
	[1413] = { [1414] = "", [1421] = "", [1420] = "", [1412] = "", [1422] = "" },
	[1414] = { [1422] = "", [1413] = "", [1421] = "", [1423] = "", [1415] = "" },
	[1415] = { [1414] = "", [1422] = "", [1416] = "", [1424] = "", [1423] = "" },
	[1416] = { [1425] = "", [1417] = "", [1423] = "", [1424] = "", [1415] = "" },
	[1417] = { [1425] = "", [1418] = "", [1416] = "", [1426] = "", [1424] = "" },
	[1418] = { [1323] = "", [1425] = "", [1426] = "", [1417] = "" },
	[1419] = { [1428] = "", [1412] = "", [1427] = "", [1420] = "", [1411] = "" },
	[1420] = { [1428] = "", [1412] = "", [1419] = "", [1427] = "", [1413] = "", [1421] = "", [1429] = "", [1411] = "" },
	[1421] = { [1414] = "", [1412] = "", [1428] = "", [1430] = "", [1420] = "", [1422] = "", [1429] = "", [1413] = "" },
	[1422] = { [1414] = "", [1430] = "", [1421] = "", [1415] = "", [1413] = "", [1431] = "", [1429] = "", [1423] = "" },
	[1423] = { [1414] = "", [1422] = "", [1430] = "", [1416] = "", [1432] = "", [1424] = "", [1431] = "", [1415] = "" },
	[1424] = { [1431] = "", [1425] = "", [1417] = "", [1433] = "", [1432] = "", [1416] = "", [1423] = "", [1415] = "" },
	[1425] = { [1432] = "", [1434] = "", [1418] = "", [1417] = "", [1416] = "", [1433] = "", [1426] = "", [1424] = "" },
	[1426] = { [1434] = "", [1334] = "", [1417] = "", [1418] = "", [1323] = "", [1433] = "", [1425] = "" },
	[1427] = { [1428] = "", [1419] = "", [1420] = "", [1435] = "" },
	[1428] = { [1435] = "", [1421] = "", [1427] = "", [1419] = "", [1420] = "", [1429] = "", [1437] = "" },
	[1429] = { [1428] = "", [1421] = "", [1422] = "", [1420] = "", [1438] = "", [1430] = "", [1437] = "" },
	[1430] = { [1439] = "", [1422] = "", [1437] = "", [1423] = "", [1438] = "", [1421] = "", [1429] = "", [1431] = "" },
	[1431] = { [1439] = "", [1430] = "", [1438] = "", [1424] = "", [1432] = "", [1422] = "", [1423] = "" },
	[1432] = { [1439] = "", [1425] = "", [1424] = "", [1433] = "", [1431] = "", [1423] = "" },
	[1433] = { [1425] = "", [1426] = "", [1434] = "", [1432] = "", [1442] = "", [1424] = "" },
	[1434] = { [1345] = "", [1425] = "", [1334] = "", [1433] = "", [1323] = "", [1442] = "", [1426] = "" },
	[1435] = { [1428] = "", [1427] = "", [1444] = "", [1443] = "" },
	[1437] = { [1428] = "", [1430] = "", [1444] = "", [3606] = "", [1438] = "", [1429] = "", [1445] = "" },
	[1438] = { [1439] = "", [1430] = "", [3606] = "", [1445] = "", [1431] = "", [1429] = "", [1437] = "" },
	[1439] = { [1430] = "", [3606] = "", [1438] = "", [1448] = "", [1432] = "", [1431] = "" },
	[1442] = { [1449] = "", [1434] = "", [1334] = "", [1433] = "", [1356] = "", [1345] = "", [1450] = "" },
	[1443] = { [1435] = "", [1451] = "", [1444] = "", [1452] = "" },
	[1444] = { [1435] = "", [1451] = "", [1437] = "", [1445] = "", [1453] = "", [1443] = "", [1452] = "" },
	[1445] = { [1452] = "", [1453] = "", [3606] = "", [1438] = "", [1444] = "", [1437] = "" },
	[1448] = { [1449] = "", [3606] = "", [1457] = "", [1439] = "", [1456] = "" },
	[1449] = { [1456] = "", [1450] = "", [1442] = "", [1458] = "", [1448] = "", [1457] = "" },
	[1450] = { [1449] = "", [1458] = "", [1356] = "", [1367] = "", [1345] = "", [1442] = "", [1457] = "" },
	[1451] = { [1443] = "", [1444] = "", [1460] = "", [1452] = "", [1459] = "" },
	[1452] = { [1444] = "", [1451] = "", [1443] = "", [1461] = "", [1445] = "", [1460] = "", [1453] = "", [1459] = "" },
	[1453] = { [1462] = "", [1460] = "", [1444] = "", [3606] = "", [1445] = "", [1461] = "", [1452] = "" },
	[1456] = { [1449] = "", [1465] = "", [3606] = "", [1463] = "", [1457] = "", [1464] = "", [1448] = "" },
	[1457] = { [1449] = "", [1465] = "", [1464] = "", [1450] = "", [1466] = "", [1458] = "", [1456] = "", [1448] = "" },
	[1458] = { [1449] = "", [1466] = "", [1356] = "", [1378] = "", [1367] = "", [1457] = "", [1465] = "", [1450] = "" },
	[1459] = { [1451] = "", [1468] = "", [1460] = "", [1467] = "", [1452] = "" },
	[1460] = { [1469] = "", [1451] = "", [1468] = "", [1459] = "", [1453] = "", [1461] = "", [1467] = "", [1452] = "" },
	[1461] = { [1469] = "", [1468] = "", [1453] = "", [3606] = "", [1470] = "", [1460] = "", [1462] = "", [1452] = "" },
	[1462] = { [1471] = "", [1469] = "", [1453] = "", [3606] = "", [1463] = "", [1470] = "", [1461] = "" },
	[1463] = { [1462] = "", [3606] = "", [1472] = "", [1471] = "", [1470] = "", [1464] = "", [1456] = "" },
	[1464] = { [1471] = "", [1465] = "", [1473] = "", [1472] = "", [3606] = "", [1463] = "", [1457] = "", [1456] = "" },
	[1465] = { [1474] = "", [1466] = "", [1473] = "", [1472] = "", [1458] = "", [1457] = "", [1464] = "", [1456] = "" },
	[1466] = { [1474] = "", [1458] = "", [1473] = "", [1389] = "", [1378] = "", [1457] = "", [1367] = "", [1465] = "" },
	[1467] = { [1476] = "", [1475] = "", [1460] = "", [1468] = "", [1459] = "" },
	[1468] = { [1476] = "", [1477] = "", [1461] = "", [1475] = "", [1469] = "", [1460] = "", [1467] = "", [1459] = "" },
	[1469] = { [1462] = "", [1477] = "", [1468] = "", [1476] = "", [1461] = "", [1460] = "", [1470] = "", [1478] = "" },
	[1470] = { [1469] = "", [1477] = "", [1461] = "", [1471] = "", [1479] = "", [1463] = "", [1462] = "", [1478] = "" },
	[1471] = { [1462] = "", [1478] = "", [1480] = "", [1472] = "", [1464] = "", [1470] = "", [1463] = "", [1479] = "" },
	[1472] = { [1471] = "", [1465] = "", [1480] = "", [1479] = "", [1481] = "", [1463] = "", [1473] = "", [1464] = "" },
	[1473] = { [1474] = "", [1465] = "", [1481] = "", [1472] = "", [1480] = "", [1466] = "", [1482] = "", [1464] = "" },
	[1474] = { [1482] = "", [1466] = "", [1473] = "", [1400] = "", [1389] = "", [1378] = "", [1481] = "", [1465] = "" },
	[1475] = { [1476] = "", [1468] = "", [3631] = "", [3632] = "", [1467] = "", [3472] = "" },
	[1476] = { [1469] = "", [1477] = "", [1468] = "", [2103] = "", [1475] = "", [1467] = "", [3472] = "" },
	[1477] = {
		[1469] = "",
		[1468] = "",
		[1470] = "",
		[3472] = "",
		[1476] = "",
		[2103] = "",
		[2106] = "",
		[2105] = "",
		[3468] = "",
		[1478] = "",
	},
	[1478] = {
		[1469] = "",
		[1477] = "",
		[2105] = "",
		[1470] = "",
		[3472] = "",
		[1471] = "",
		[3468] = "",
		[2107] = "",
		[2106] = "",
		[2103] = "",
		[1479] = "",
	},
	[1479] = {
		[2106] = "",
		[2105] = "",
		[1472] = "",
		[1470] = "",
		[3472] = "",
		[1471] = "",
		[2103] = "",
		[1480] = "",
		[2149] = "",
		[2148] = "",
		[2107] = "",
		[3468] = "",
		[1478] = "",
	},
	[1480] = {
		[2148] = "",
		[1481] = "",
		[2149] = "",
		[1471] = "",
		[3468] = "",
		[1473] = "",
		[2106] = "",
		[2158] = "",
		[2153] = "",
		[1472] = "",
		[1479] = "",
	},
	[1481] = {
		[2158] = "",
		[1472] = "",
		[2154] = "",
		[2152] = "",
		[1474] = "",
		[2153] = "",
		[2107] = "",
		[2156] = "",
		[1482] = "",
		[1480] = "",
		[1473] = "",
	},
	[1482] = {
		[2158] = "",
		[1389] = "",
		[2155] = "",
		[2154] = "",
		[2159] = "",
		[1400] = "",
		[1473] = "",
		[2107] = "",
		[2156] = "",
		[1474] = "",
		[1481] = "",
		[2153] = "",
	},
	[1483] = { [1486] = "", [1487] = "", [1484] = "" },
	[1484] = { [1485] = "", [1487] = "", [1488] = "", [1486] = "", [400] = "", [1483] = "" },
	[1485] = { [401] = "", [1487] = "", [1488] = "", [412] = "", [400] = "", [1484] = "" },
	[1486] = { [1487] = "", [1489] = "", [1484] = "", [1490] = "", [1483] = "" },
	[1487] = { [1486] = "", [1491] = "", [1490] = "", [1489] = "", [1488] = "", [1485] = "", [1484] = "", [1483] = "" },
	[1488] = { [1485] = "", [1491] = "", [1487] = "", [424] = "", [412] = "", [1490] = "", [400] = "", [1484] = "" },
	[1489] = { [1493] = "", [1490] = "", [1487] = "", [1486] = "", [1492] = "" },
	[1490] = { [1493] = "", [1491] = "", [1487] = "", [1489] = "", [1488] = "", [1492] = "", [1494] = "", [1486] = "" },
	[1491] = { [1493] = "", [1494] = "", [1490] = "", [436] = "", [1488] = "", [1487] = "", [412] = "", [424] = "" },
	[1492] = { [1493] = "", [1490] = "", [1489] = "", [1495] = "", [1496] = "" },
	[1493] = { [1495] = "", [1494] = "", [1490] = "", [1489] = "", [1491] = "", [1496] = "", [1497] = "", [1492] = "" },
	[1494] = { [1493] = "", [1491] = "", [1490] = "", [1496] = "", [448] = "", [436] = "", [1497] = "", [424] = "" },
	[1495] = { [1493] = "", [1498] = "", [1492] = "", [1496] = "", [1499] = "" },
	[1496] = { [1493] = "", [1494] = "", [1492] = "", [1498] = "", [1500] = "", [1497] = "", [1495] = "", [1499] = "" },
	[1497] = { [1500] = "", [1494] = "", [1499] = "", [1496] = "", [460] = "", [1493] = "", [436] = "", [448] = "" },
	[1498] = { [1501] = "", [1499] = "", [1496] = "", [1495] = "", [1502] = "" },
	[1499] = { [1500] = "", [1498] = "", [1501] = "", [1496] = "", [1497] = "", [1503] = "", [1495] = "", [1502] = "" },
	[1500] = { [460] = "", [472] = "", [1499] = "", [1496] = "", [1502] = "", [1503] = "", [1497] = "", [448] = "" },
	[1501] = { [1505] = "", [1498] = "", [1499] = "", [1504] = "", [1502] = "" },
	[1502] = { [1505] = "", [1498] = "", [1499] = "", [1506] = "", [1504] = "", [1503] = "", [1500] = "", [1501] = "" },
	[1503] = { [1500] = "", [484] = "", [1499] = "", [1506] = "", [472] = "", [460] = "", [1502] = "", [1505] = "" },
	[1504] = { [1501] = "", [1508] = "", [1507] = "", [1502] = "", [1505] = "" },
	[1505] = { [1501] = "", [1507] = "", [1508] = "", [1506] = "", [1503] = "", [1504] = "", [1502] = "", [1509] = "" },
	[1506] = { [1505] = "", [1508] = "", [1509] = "", [484] = "", [472] = "", [1503] = "", [1502] = "", [496] = "" },
	[1507] = { [1505] = "", [1508] = "", [1510] = "", [1504] = "", [1511] = "" },
	[1508] = { [1507] = "", [1510] = "", [1509] = "", [1506] = "", [1512] = "", [1511] = "", [1505] = "", [1504] = "" },
	[1509] = { [1512] = "", [1508] = "", [1506] = "", [1505] = "", [1511] = "", [484] = "", [496] = "" },
	[1510] = { [1514] = "", [1508] = "", [1511] = "", [1507] = "", [1513] = "" },
	[1511] = { [1514] = "", [1507] = "", [1508] = "", [1510] = "", [1509] = "", [1515] = "", [1512] = "", [1513] = "" },
	[1512] = { [1514] = "", [520] = "", [1508] = "", [1509] = "", [1511] = "", [1515] = "", [496] = "" },
	[1513] = { [1514] = "", [1511] = "", [1510] = "" },
	[1514] = { [1512] = "", [520] = "", [1510] = "", [3167] = "", [1511] = "", [1515] = "", [1513] = "" },
	[1515] = { [1514] = "", [520] = "", [532] = "", [1511] = "", [1512] = "", [3167] = "" },
	[1517] = { [1528] = "", [1526] = "", [1527] = "", [1518] = "" },
	[1518] = { [1517] = "", [1519] = "", [1529] = "", [1527] = "", [1528] = "" },
	[1519] = { [1528] = "", [1520] = "", [1518] = "", [1530] = "", [1529] = "" },
	[1520] = { [1531] = "", [1519] = "", [3193] = "", [1530] = "", [3194] = "", [1529] = "", [1521] = "" },
	[1521] = { [1531] = "", [1532] = "", [1520] = "", [1530] = "", [1522] = "", [3194] = "", [3193] = "" },
	[1522] = { [1531] = "", [1532] = "", [1523] = "", [1533] = "", [1521] = "" },
	[1523] = { [1534] = "", [1533] = "", [1522] = "", [1532] = "" },
	[1526] = { [1517] = "", [1527] = "", [1537] = "", [1536] = "" },
	[1527] = { [1517] = "", [1526] = "", [1518] = "", [1537] = "", [1536] = "", [1538] = "", [1528] = "" },
	[1528] = { [1517] = "", [1519] = "", [1537] = "", [1518] = "", [1538] = "", [1529] = "", [1539] = "", [1527] = "" },
	[1529] = { [1528] = "", [1519] = "", [1520] = "", [1518] = "", [1540] = "", [1538] = "", [1539] = "", [1530] = "" },
	[1530] = { [1531] = "", [1519] = "", [1520] = "", [1529] = "", [1540] = "", [1541] = "", [1539] = "", [1521] = "" },
	[1531] = { [1542] = "", [1541] = "", [1520] = "", [1530] = "", [1540] = "", [1522] = "", [1532] = "", [1521] = "" },
	[1532] = { [1531] = "", [1541] = "", [1523] = "", [1542] = "", [1533] = "", [1522] = "", [1543] = "", [1521] = "" },
	[1533] = { [1542] = "", [1532] = "", [1523] = "", [1544] = "", [1534] = "", [1522] = "", [1543] = "" },
	[1534] = { [1545] = "", [1543] = "", [1523] = "", [1533] = "", [1544] = "" },
	[1536] = { [1547] = "", [1526] = "", [1546] = "", [1537] = "", [1527] = "" },
	[1537] = { [1547] = "", [1526] = "", [1546] = "", [1527] = "", [1538] = "", [1536] = "", [1528] = "", [1548] = "" },
	[1538] = { [1528] = "", [1547] = "", [1529] = "", [1527] = "", [1537] = "", [1548] = "", [1539] = "", [1549] = "" },
	[1539] = { [1528] = "", [1550] = "", [1530] = "", [1529] = "", [1538] = "", [1548] = "", [1540] = "", [1549] = "" },
	[1540] = { [1531] = "", [1541] = "", [1549] = "", [1529] = "", [1551] = "", [1530] = "", [1539] = "", [1550] = "" },
	[1541] = { [1531] = "", [1532] = "", [1551] = "", [1530] = "", [1540] = "", [1552] = "", [1542] = "", [1550] = "" },
	[1542] = { [1531] = "", [1541] = "", [1551] = "", [1533] = "", [1552] = "", [1553] = "", [1543] = "", [1532] = "" },
	[1543] = { [1554] = "", [1532] = "", [1534] = "", [1533] = "", [1552] = "", [1544] = "", [1553] = "", [1542] = "" },
	[1544] = { [1545] = "", [1534] = "", [1553] = "", [1533] = "", [1555] = "", [1543] = "", [1554] = "" },
	[1545] = { [1534] = "", [1544] = "", [1554] = "", [1555] = "" },
	[1546] = { [1547] = "", [1536] = "", [1537] = "", [1557] = "", [1556] = "" },
	[1547] = { [1556] = "", [1538] = "", [1558] = "", [1546] = "", [1537] = "", [1557] = "", [1548] = "", [1536] = "" },
	[1548] = { [1547] = "", [1557] = "", [1538] = "", [1558] = "", [1537] = "", [1559] = "", [1539] = "", [1549] = "" },
	[1549] = { [1548] = "", [1540] = "", [1560] = "", [1558] = "", [1538] = "", [1559] = "", [1539] = "", [1550] = "" },
	[1550] = { [1551] = "", [1541] = "", [1560] = "", [1561] = "", [1540] = "", [1559] = "", [1539] = "", [1549] = "" },
	[1551] = { [1562] = "", [1541] = "", [1560] = "", [1542] = "", [1540] = "", [1552] = "", [1561] = "", [1550] = "" },
	[1552] = { [1551] = "", [1541] = "", [1553] = "", [1542] = "", [1562] = "", [1563] = "", [1543] = "", [1561] = "" },
	[1553] = { [1562] = "", [1563] = "", [1544] = "", [1542] = "", [1552] = "", [1564] = "", [1543] = "", [1554] = "" },
	[1554] = { [1545] = "", [1553] = "", [1563] = "", [1544] = "", [1565] = "", [1555] = "", [1543] = "", [1564] = "" },
	[1555] = { [1545] = "", [1554] = "", [1544] = "", [1565] = "", [1564] = "" },
	[1556] = { [1547] = "", [410] = "", [1546] = "", [3195] = "", [1557] = "", [423] = "", [411] = "" },
	[1557] = { [1556] = "", [411] = "", [1546] = "", [3195] = "", [1548] = "", [1547] = "", [1558] = "" },
	[1558] = { [1547] = "", [1559] = "", [1557] = "", [1548] = "", [1549] = "" },
	[1559] = { [1560] = "", [1558] = "", [1548] = "", [1550] = "", [1549] = "" },
	[1560] = { [1561] = "", [1551] = "", [1559] = "", [1550] = "", [1549] = "" },
	[1561] = { [1560] = "", [1562] = "", [1552] = "", [1551] = "", [1550] = "" },
	[1562] = { [1563] = "", [1551] = "", [1553] = "", [1552] = "", [1561] = "" },
	[1563] = { [1564] = "", [1562] = "", [1554] = "", [1552] = "", [1553] = "" },
	[1564] = { [1554] = "", [1565] = "", [1553] = "", [1555] = "", [1563] = "" },
	[1565] = { [1554] = "", [1555] = "", [1564] = "" },
	[1566] = { [1570] = "", [1567] = "", [1569] = "" },
	[1567] = { [1566] = "", [1568] = "", [1570] = "", [1569] = "", [1571] = "" },
	[1568] = { [1571] = "", [1567] = "", [1570] = "" },
	[1569] = { [1566] = "", [1573] = "", [3145] = "", [1567] = "", [1570] = "" },
	[1570] = { [1566] = "", [1573] = "", [1569] = "", [1568] = "", [1571] = "", [1567] = "", [1574] = "" },
	[1571] = { [1573] = "", [1568] = "", [1570] = "", [1567] = "", [1574] = "" },
	[1573] = { [3145] = "", [1571] = "", [1569] = "", [1576] = "", [1570] = "", [1577] = "", [1574] = "" },
	[1574] = { [1573] = "", [1577] = "", [1571] = "", [1576] = "", [1570] = "" },
	[1576] = { [3146] = "", [1573] = "", [1580] = "", [1577] = "", [3149] = "Jump", [3145] = "", [1574] = "" },
	[1577] = { [1573] = "", [1580] = "", [1576] = "", [1574] = "" },
	[1580] = { [1583] = "", [1576] = "", [3146] = "", [1577] = "" },
	[1583] = { [3151] = "Jump", [3146] = "", [3144] = "", [1580] = "", [1585] = "", [1586] = "" },
	[1585] = { [1583] = "", [1587] = "", [3144] = "", [1589] = "", [3143] = "", [1588] = "", [1586] = "" },
	[1586] = { [1583] = "", [1588] = "", [1589] = "", [410] = "", [1585] = "" },
	[1587] = { [3143] = "", [1588] = "", [409] = "", [407] = "", [408] = "", [1585] = "" },
	[1588] = { [410] = "", [1587] = "", [409] = "", [1589] = "", [1586] = "", [408] = "", [1585] = "" },
	[1589] = { [1588] = "", [410] = "", [409] = "", [411] = "", [1586] = "", [1585] = "" },
	[1590] = { [1593] = "", [1591] = "", [1592] = "" },
	[1591] = { [1593] = "", [1566] = "", [1590] = "", [1592] = "" },
	[1592] = { [1593] = "", [1591] = "", [1590] = "", [1594] = "", [1595] = "" },
	[1593] = { [1595] = "", [1591] = "", [1592] = "", [1590] = "", [1594] = "", [1569] = "" },
	[1594] = { [1595] = "", [1597] = "", [1592] = "", [1596] = "", [1593] = "" },
	[1595] = { [1593] = "", [1597] = "", [1592] = "", [1594] = "", [1596] = "" },
	[1596] = { [1595] = "", [1597] = "", [1599] = "", [1594] = "", [1598] = "" },
	[1597] = { [1595] = "", [1598] = "", [1599] = "", [1596] = "", [3150] = "", [1594] = "" },
	[1598] = { [1600] = "", [1597] = "", [1599] = "", [1596] = "", [1601] = "" },
	[1599] = { [1600] = "", [1597] = "", [3149] = "", [1598] = "", [1596] = "", [1601] = "" },
	[1600] = { [1614] = "", [1598] = "", [1599] = "", [1603] = "", [1602] = "", [1601] = "" },
	[1601] = { [1600] = "", [1598] = "", [1599] = "", [3148] = "", [1603] = "", [1602] = "" },
	[1602] = {
		[1604] = "",
		[1603] = "",
		[1601] = "",
		[3147] = "",
		[1614] = "",
		[1605] = "",
		[1613] = "",
		[1600] = "",
		[1623] = "",
	},
	[1603] = { [1600] = "", [1605] = "", [1614] = "", [1604] = "", [1602] = "", [1601] = "" },
	[1604] = { [1623] = "", [1614] = "", [1622] = "", [1605] = "", [406] = "", [1603] = "", [1602] = "", [407] = "" },
	[1605] = { [1587] = "", [1623] = "", [1604] = "", [408] = "", [1602] = "", [1603] = "", [407] = "" },
	[1606] = { [3157] = "", [1615] = "", [1607] = "", [1616] = "", [3158] = "" },
	[1607] = { [3157] = "", [3158] = "", [1617] = "", [1615] = "", [1606] = "", [1616] = "", [1608] = "" },
	[1608] = {
		[3152] = "",
		[1607] = "",
		[3154] = "",
		[3158] = "",
		[1617] = "",
		[3157] = "",
		[1618] = "",
		[1616] = "",
		[1609] = "",
	},
	[1609] = {
		[3152] = "",
		[3155] = "",
		[1608] = "",
		[3154] = "",
		[1610] = "",
		[1619] = "",
		[1618] = "",
		[3158] = "",
		[1617] = "",
	},
	[1610] = { [1620] = "", [1619] = "", [1611] = "", [1618] = "", [1609] = "" },
	[1611] = { [1620] = "", [1621] = "", [1619] = "", [1612] = "", [1610] = "" },
	[1612] = { [1620] = "", [1621] = "", [1611] = "", [1622] = "", [1613] = "" },
	[1613] = { [1614] = "", [1622] = "", [1612] = "", [1621] = "", [1602] = "", [1623] = "" },
	[1614] = { [1604] = "", [1603] = "", [1613] = "", [1600] = "", [1622] = "", [1602] = "", [1623] = "" },
	[1615] = { [1484] = "", [1607] = "", [1606] = "", [1616] = "", [1483] = "" },
	[1616] = { [1485] = "", [1606] = "", [1617] = "", [1615] = "", [1607] = "", [1608] = "", [1484] = "" },
	[1617] = { [1485] = "", [400] = "", [1607] = "", [1618] = "", [1608] = "", [1616] = "", [1609] = "" },
	[1618] = { [401] = "", [1619] = "", [1617] = "", [1610] = "", [1608] = "", [400] = "", [1609] = "" },
	[1619] = { [1620] = "", [401] = "", [402] = "", [1611] = "", [1618] = "", [1610] = "", [1609] = "" },
	[1620] = { [403] = "", [1621] = "", [1619] = "", [1611] = "", [402] = "", [1612] = "", [1610] = "" },
	[1621] = { [1620] = "", [1622] = "", [404] = "", [1611] = "", [403] = "", [1612] = "", [1613] = "" },
	[1622] = { [405] = "", [1614] = "", [1621] = "", [1604] = "", [1612] = "", [404] = "", [1623] = "", [1613] = "" },
	[1623] = { [405] = "", [1614] = "", [1622] = "", [1604] = "", [406] = "", [1605] = "", [1602] = "", [1613] = "" },
	[1624] = { [1625] = "", [1629] = "", [1628] = "" },
	[1625] = { [1626] = "", [1629] = "", [1630] = "", [1628] = "", [1624] = "" },
	[1626] = { [1631] = "", [1629] = "", [1625] = "", [1630] = "", [1627] = "" },
	[1627] = { [1631] = "", [1626] = "", [1630] = "", [1641] = "", [1636] = "Jump" },
	[1628] = { [1624] = "", [1632] = "", [1629] = "", [1625] = "", [1633] = "" },
	[1629] = { [1632] = "", [1624] = "", [1633] = "", [1628] = "", [1625] = "", [1630] = "", [1626] = "", [1634] = "" },
	[1630] = { [1631] = "", [1626] = "", [1633] = "", [1629] = "", [1625] = "", [1635] = "", [1627] = "", [1634] = "" },
	[1631] = {
		[1641] = "Jump",
		[1626] = "",
		[1646] = "",
		[1636] = "",
		[1634] = "",
		[1630] = "",
		[1627] = "",
		[1635] = "",
	},
	[1632] = { [1633] = "", [1628] = "", [3163] = "", [1629] = "", [3160] = "", [3159] = "" },
	[1633] = { [1632] = "", [1628] = "", [3163] = "", [1630] = "", [1629] = "", [1634] = "" },
	[1634] = { [1631] = "", [3164] = "", [1633] = "", [1629] = "", [3155] = "", [1630] = "", [3163] = "", [1635] = "" },
	[1635] = { [1631] = "", [1651] = "", [1646] = "Jump", [3164] = "", [1630] = "", [1641] = "", [1634] = "" },
	[1636] = { [1631] = "", [1637] = "", [1641] = "", [1627] = "" },
	[1637] = { [1638] = "", [1641] = "", [1636] = "" },
	[1638] = { [1644] = "", [1639] = "", [1637] = "" },
	[1639] = { [1644] = "", [1640] = "", [1638] = "", [1645] = "" },
	[1640] = { [1644] = "", [1639] = "", [1592] = "", [1590] = "", [1645] = "" },
	[1641] = { [1631] = "", [1637] = "", [1646] = "", [1635] = "", [1627] = "", [1636] = "" },
	[1644] = { [1639] = "", [1640] = "", [1650] = "", [1638] = "", [1649] = "", [1645] = "" },
	[1645] = { [1644] = "", [1640] = "", [1592] = "", [1639] = "", [1594] = "", [1649] = "", [1650] = "" },
	[1646] = { [1631] = "", [1651] = "", [1635] = "", [1652] = "", [3165] = "", [1641] = "" },
	[1649] = { [1650] = "", [1645] = "", [1655] = "", [1644] = "" },
	[1650] = { [1644] = "", [1596] = "", [1594] = "", [1655] = "", [1649] = "", [1645] = "" },
	[1651] = { [3166] = "", [1635] = "", [1646] = "", [1652] = "", [3165] = "", [1656] = "", [1657] = "" },
	[1652] = { [1658] = "", [1651] = "", [1646] = "", [1656] = "", [1657] = "" },
	[1655] = { [1650] = "", [1598] = "", [1659] = "", [1596] = "", [1649] = "", [1660] = "" },
	[1656] = { [1651] = "", [3166] = "", [1652] = "", [1662] = "", [3165] = "", [1661] = "", [1657] = "" },
	[1657] = { [1658] = "", [1651] = "", [1661] = "", [1652] = "", [1662] = "", [1656] = "", [1663] = "" },
	[1658] = { [1662] = "", [1652] = "", [1663] = "", [1659] = "", [1664] = "", [1657] = "" },
	[1659] = { [1658] = "", [1665] = "", [1663] = "", [1655] = "", [1664] = "", [1660] = "" },
	[1660] = { [1600] = "", [1598] = "", [1664] = "", [1655] = "", [1665] = "", [1659] = "" },
	[1661] = { [3166] = "", [1611] = "", [1662] = "", [1656] = "", [1610] = "", [1657] = "" },
	[1662] = { [1658] = "", [1612] = "", [1611] = "", [1663] = "", [1656] = "", [1661] = "", [1657] = "" },
	[1663] = { [1658] = "", [1613] = "", [1612] = "", [1662] = "", [1659] = "", [1664] = "", [1657] = "" },
	[1664] = { [1658] = "", [1614] = "", [1613] = "", [1663] = "", [1660] = "", [1665] = "", [1659] = "" },
	[1665] = { [1600] = "", [1614] = "", [1602] = "", [1660] = "", [1664] = "", [1659] = "" },
	[1667] = { [1668] = "", [1671] = "" },
	[1668] = { [1667] = "", [1669] = "" },
	[1669] = { [1668] = "", [1675] = "" },
	[1671] = { [1667] = "", [1676] = "" },
	[1675] = { [1680] = "", [1669] = "" },
	[1676] = { [1681] = "", [1671] = "", [1682] = "" },
	[1680] = { [1675] = "", [1685] = "", [1684] = "" },
	[1681] = { [1687] = "", [1682] = "", [1676] = "", [1686] = "" },
	[1682] = { [1681] = "", [1688] = "", [1683] = "", [1686] = "", [1676] = "", [1687] = "" },
	[1683] = { [1687] = "", [1688] = "", [1689] = "", [1682] = "", [1684] = "" },
	[1684] = { [1690] = "", [1688] = "", [1683] = "", [1689] = "", [1685] = "", [1680] = "" },
	[1685] = { [1690] = "", [1689] = "", [1680] = "", [1684] = "" },
	[1686] = { [1681] = "", [1692] = "", [1682] = "", [1691] = "", [1687] = "" },
	[1687] = { [1681] = "", [1688] = "", [1683] = "", [1692] = "", [1691] = "", [1682] = "", [1693] = "", [1686] = "" },
	[1688] = { [1692] = "", [1684] = "", [1683] = "", [1689] = "", [1694] = "", [1682] = "", [1693] = "", [1687] = "" },
	[1689] = { [1693] = "", [1688] = "", [1683] = "", [1690] = "", [1685] = "", [1694] = "", [1695] = "", [1684] = "" },
	[1690] = { [1689] = "", [1685] = "", [1694] = "", [1695] = "", [1684] = "" },
	[1691] = { [1692] = "", [1687] = "", [3193] = "", [1686] = "" },
	[1692] = { [1691] = "", [1688] = "", [3193] = "", [3194] = "", [1693] = "", [1687] = "", [1686] = "" },
	[1693] = { [1688] = "", [3193] = "", [1692] = "", [3194] = "", [1694] = "", [1689] = "", [1687] = "" },
	[1694] = { [1688] = "", [1689] = "", [3194] = "", [1693] = "", [1690] = "", [1695] = "" },
	[1695] = { [3194] = "", [1694] = "", [1690] = "", [1689] = "" },
	[1696] = { [1697] = "", [1704] = "", [1703] = "" },
	[1697] = { [1704] = "", [1698] = "", [1705] = "", [1696] = "", [1703] = "" },
	[1698] = { [1704] = "", [1699] = "", [1705] = "", [1697] = "", [1706] = "" },
	[1699] = { [1698] = "", [1707] = "", [1705] = "", [1706] = "", [1700] = "" },
	[1700] = { [1699] = "", [1707] = "", [1706] = "", [1701] = "", [1708] = "" },
	[1701] = { [1702] = "", [1708] = "", [1709] = "", [1700] = "", [1707] = "" },
	[1702] = { [1709] = "", [1701] = "", [1708] = "" },
	[1703] = { [1704] = "", [1696] = "", [1697] = "", [1710] = "", [1711] = "" },
	[1704] = { [1710] = "", [1698] = "", [1712] = "", [1703] = "", [1696] = "", [1705] = "", [1697] = "", [1711] = "" },
	[1705] = { [1704] = "", [1698] = "", [1697] = "", [1699] = "", [1712] = "", [1706] = "", [1713] = "", [1711] = "" },
	[1706] = { [1714] = "", [1698] = "", [1707] = "", [1705] = "", [1712] = "", [1700] = "", [1713] = "", [1699] = "" },
	[1707] = { [1714] = "", [1699] = "", [1708] = "", [1715] = "", [1713] = "", [1706] = "", [1700] = "", [1701] = "" },
	[1708] = { [1702] = "", [1714] = "", [1707] = "", [1715] = "", [1709] = "", [1716] = "", [1701] = "", [1700] = "" },
	[1709] = { [1702] = "", [1708] = "", [1715] = "", [1716] = "", [1701] = "", [2998] = "" },
	[1710] = { [1717] = "", [1703] = "", [1718] = "", [1704] = "", [1711] = "" },
	[1711] = { [1704] = "", [1717] = "", [1719] = "", [1703] = "", [1710] = "", [1718] = "", [1705] = "", [1712] = "" },
	[1712] = { [1704] = "", [1718] = "", [1719] = "", [1705] = "", [1720] = "", [1706] = "", [1713] = "", [1711] = "" },
	[1713] = { [1714] = "", [1721] = "", [1707] = "", [1705] = "", [1712] = "", [1706] = "", [1719] = "", [1720] = "" },
	[1714] = { [1708] = "", [1721] = "", [1707] = "", [1715] = "", [1722] = "", [1706] = "", [1713] = "", [1720] = "" },
	[1715] = { [1714] = "", [1721] = "", [1707] = "", [1709] = "", [1722] = "", [1716] = "", [1723] = "", [1708] = "" },
	[1716] = { [2999] = "", [1708] = "", [1715] = "", [1723] = "", [2998] = "", [1722] = "", [1709] = "" },
	[1717] = { [1725] = "", [1710] = "", [1718] = "", [1724] = "", [1711] = "" },
	[1718] = { [1717] = "", [1724] = "", [1719] = "", [1725] = "", [1710] = "", [1712] = "", [1726] = "", [1711] = "" },
	[1719] = { [1720] = "", [1713] = "", [1727] = "", [1725] = "", [1712] = "", [1718] = "", [1726] = "", [1711] = "" },
	[1720] = { [1728] = "", [1721] = "", [1719] = "", [1726] = "", [1712] = "", [1714] = "", [1713] = "", [1727] = "" },
	[1721] = { [1728] = "", [1727] = "", [1715] = "", [1729] = "", [1722] = "", [1714] = "", [1713] = "", [1720] = "" },
	[1722] = { [1714] = "", [1721] = "", [1728] = "", [1715] = "", [1723] = "", [1716] = "", [1730] = "", [1729] = "" },
	[1723] = { [1730] = "", [3000] = "", [2999] = "", [1715] = "", [1722] = "", [1716] = "", [2998] = "", [1729] = "" },
	[1724] = { [1717] = "", [1731] = "", [1725] = "", [1718] = "", [1732] = "" },
	[1725] = { [1717] = "", [1731] = "", [1732] = "", [1719] = "", [1726] = "", [1718] = "", [1724] = "", [1733] = "" },
	[1726] = { [1732] = "", [1720] = "", [1719] = "", [1725] = "", [1734] = "", [1718] = "", [1727] = "", [1733] = "" },
	[1727] = { [1728] = "", [1721] = "", [1719] = "", [1733] = "", [1734] = "", [1735] = "", [1726] = "", [1720] = "" },
	[1728] = { [1734] = "", [1721] = "", [1722] = "", [1729] = "", [1736] = "", [1735] = "", [1727] = "", [1720] = "" },
	[1729] = { [1728] = "", [1721] = "", [1722] = "", [1723] = "", [1736] = "", [1737] = "", [1730] = "", [1735] = "" },
	[1730] = { [2999] = "", [1737] = "", [1736] = "", [1729] = "", [1722] = "", [3000] = "", [3001] = "", [1723] = "" },
	[1731] = { [1739] = "", [1732] = "", [1738] = "", [1724] = "", [1725] = "" },
	[1732] = { [1739] = "", [1738] = "", [1731] = "", [1725] = "", [1726] = "", [1740] = "", [1724] = "", [1733] = "" },
	[1733] = { [1740] = "", [1739] = "", [1732] = "", [1725] = "", [1734] = "", [1727] = "", [1726] = "", [1741] = "" },
	[1734] = { [1741] = "", [1740] = "", [1728] = "", [1726] = "", [1735] = "", [1742] = "", [1727] = "", [1733] = "" },
	[1735] = { [1728] = "", [1741] = "", [1736] = "", [1729] = "", [1734] = "", [1742] = "", [1727] = "", [1743] = "" },
	[1736] = { [1728] = "", [1737] = "", [1744] = "", [1729] = "", [1730] = "", [1742] = "", [1743] = "", [1735] = "" },
	[1737] = { [1730] = "", [3000] = "", [1743] = "", [1729] = "", [1736] = "", [3002] = "", [3001] = "", [1744] = "" },
	[1738] = { [1739] = "", [1746] = "", [1731] = "", [1745] = "", [1732] = "" },
	[1739] = { [1740] = "", [1746] = "", [1732] = "", [1738] = "", [1745] = "", [1733] = "", [1731] = "", [1747] = "" },
	[1740] = { [1739] = "", [1748] = "", [1732] = "", [1746] = "", [1734] = "", [1741] = "", [1747] = "", [1733] = "" },
	[1741] = { [1740] = "", [1748] = "", [1747] = "", [1735] = "", [1734] = "", [1742] = "", [1749] = "", [1733] = "" },
	[1742] = { [1741] = "", [1749] = "", [1748] = "", [1736] = "", [1734] = "", [1743] = "", [1750] = "", [1735] = "" },
	[1743] = { [1749] = "", [1737] = "", [1751] = "", [1744] = "", [1736] = "", [1742] = "", [1750] = "", [1735] = "" },
	[1744] = { [3003] = "", [1737] = "", [1750] = "", [3001] = "", [1736] = "", [3002] = "", [1751] = "", [1743] = "" },
	[1745] = { [1752] = "", [1746] = "", [1738] = "", [1739] = "", [1753] = "" },
	[1746] = { [1739] = "", [1752] = "", [1740] = "", [1738] = "", [1745] = "", [1754] = "", [1753] = "", [1747] = "" },
	[1747] = { [1739] = "", [1746] = "", [1753] = "", [1754] = "", [1741] = "", [1755] = "", [1748] = "", [1740] = "" },
	[1748] = { [1740] = "", [1749] = "", [1756] = "", [1754] = "", [1742] = "", [1755] = "", [1741] = "", [1747] = "" },
	[1749] = { [1741] = "", [1748] = "", [1756] = "", [1755] = "", [1743] = "", [1742] = "", [1750] = "", [1757] = "" },
	[1750] = { [1744] = "", [1749] = "", [1756] = "", [1758] = "", [1757] = "", [1742] = "", [1751] = "", [1743] = "" },
	[1751] = { [1758] = "", [3003] = "", [1744] = "", [1757] = "", [3004] = "", [3002] = "", [1750] = "", [1743] = "" },
	[1752] = { [1760] = "", [1753] = "", [1745] = "", [1746] = "", [1759] = "" },
	[1753] = { [1752] = "", [1760] = "", [1759] = "", [1754] = "", [1745] = "", [1746] = "", [1761] = "", [1747] = "" },
	[1754] = { [1760] = "", [1746] = "", [1748] = "", [1753] = "", [1761] = "", [1755] = "", [1762] = "", [1747] = "" },
	[1755] = { [1749] = "", [1748] = "", [1756] = "", [1754] = "", [1761] = "", [1763] = "", [1762] = "", [1747] = "" },
	[1756] = { [1762] = "", [1748] = "", [1749] = "", [1763] = "", [1764] = "", [1755] = "", [1750] = "", [1757] = "" },
	[1757] = { [1765] = "", [1749] = "", [1756] = "", [1763] = "", [1751] = "", [1764] = "", [1750] = "", [1758] = "" },
	[1758] = { [1765] = "", [3003] = "", [3005] = "", [1750] = "", [3004] = "", [1764] = "", [1751] = "", [1757] = "" },
	[1759] = { [1752] = "", [1760] = "", [1753] = "" },
	[1760] = { [1752] = "", [1753] = "", [1761] = "", [1754] = "", [1759] = "" },
	[1761] = { [1760] = "", [1753] = "", [1755] = "", [1762] = "", [1754] = "" },
	[1762] = { [1756] = "", [1754] = "", [1761] = "", [1755] = "", [3081] = "", [1763] = "" },
	[1763] = { [3080] = "", [1756] = "", [3081] = "", [1764] = "", [1755] = "", [1762] = "", [1757] = "" },
	[1764] = { [1765] = "", [1756] = "", [1763] = "", [3080] = "", [1758] = "", [1757] = "" },
	[1765] = { [3005] = "", [3004] = "", [1764] = "", [1758] = "", [1757] = "" },
	[1766] = { [1771] = "", [1767] = "", [1772] = "" },
	[1767] = { [1766] = "", [1773] = "", [1768] = "", [1771] = "", [1772] = "" },
	[1768] = { [1767] = "", [1769] = "", [1773] = "", [1774] = "", [1772] = "" },
	[1769] = { [1773] = "", [1770] = "", [1775] = "", [1774] = "", [1768] = "" },
	[1770] = { [1769] = "", [2997] = "", [1775] = "", [1774] = "" },
	[1771] = { [1777] = "", [1767] = "", [1776] = "", [1766] = "", [1772] = "" },
	[1772] = { [1777] = "", [1766] = "", [1767] = "", [1776] = "", [1773] = "", [1778] = "", [1771] = "", [1768] = "" },
	[1773] = { [1778] = "", [1777] = "", [1767] = "", [1779] = "", [1769] = "", [1772] = "", [1774] = "", [1768] = "" },
	[1774] = { [1779] = "", [1778] = "", [1770] = "", [1769] = "", [1773] = "", [1780] = "", [1775] = "", [1768] = "" },
	[1775] = { [1779] = "", [2997] = "", [2996] = "", [1769] = "", [1780] = "", [1774] = "", [1770] = "" },
	[1776] = { [1777] = "", [1782] = "", [1772] = "", [1771] = "", [1781] = "" },
	[1777] = { [1778] = "", [1781] = "", [1773] = "", [1776] = "", [1782] = "", [1783] = "", [1771] = "", [1772] = "" },
	[1778] = { [1777] = "", [1782] = "", [1773] = "", [1784] = "", [1783] = "", [1779] = "", [1774] = "", [1772] = "" },
	[1779] = { [1778] = "", [1785] = "", [1783] = "", [1775] = "", [1784] = "", [1780] = "", [1774] = "", [1773] = "" },
	[1780] = { [1779] = "", [1785] = "", [2997] = "", [1784] = "", [2996] = "", [1774] = "", [1775] = "" },
	[1781] = { [1777] = "", [1776] = "", [1782] = "", [2995] = "", [1786] = "", [1787] = "" },
	[1782] = { [1777] = "", [1786] = "", [1778] = "", [1776] = "", [1783] = "", [1788] = "", [1787] = "", [1781] = "" },
	[1783] = { [1777] = "", [1778] = "", [1779] = "", [1784] = "", [1782] = "", [1789] = "", [1787] = "", [1788] = "" },
	[1784] = { [1778] = "", [1785] = "", [1788] = "", [1790] = "", [1783] = "", [1789] = "", [1780] = "", [1779] = "" },
	[1785] = { [1779] = "", [2997] = "", [1790] = "", [1784] = "", [1780] = "", [2996] = "", [1789] = "" },
	[1786] = { [1782] = "", [1787] = "", [1781] = "" },
	[1787] = { [1792] = "", [1788] = "", [1783] = "", [1793] = "", [1782] = "", [1786] = "", [1781] = "" },
	[1788] = { [1793] = "", [1792] = "", [1784] = "", [1794] = "", [1782] = "", [1789] = "", [1787] = "", [1783] = "" },
	[1789] = { [1788] = "", [1785] = "", [1793] = "", [1790] = "", [1783] = "", [1784] = "", [1795] = "", [1794] = "" },
	[1790] = { [2997] = "", [1785] = "", [2996] = "", [1784] = "", [1789] = "", [1795] = "", [1794] = "" },
	[1792] = { [1793] = "", [1798] = "", [1797] = "", [1788] = "", [1787] = "" },
	[1793] = { [1792] = "", [1798] = "", [1799] = "", [1797] = "", [1794] = "", [1789] = "", [1787] = "", [1788] = "" },
	[1794] = { [1793] = "", [1800] = "", [1798] = "", [1790] = "", [1788] = "", [1789] = "", [1795] = "", [1799] = "" },
	[1795] = { [1799] = "", [1800] = "", [1790] = "", [1794] = "", [1789] = "", [2996] = "" },
	[1797] = { [1792] = "", [1803] = "", [1802] = "", [1793] = "", [1801] = "", [1798] = "" },
	[1798] = { [1792] = "", [1802] = "", [1804] = "", [1797] = "", [1794] = "", [1799] = "", [1793] = "", [1803] = "" },
	[1799] = { [1793] = "", [1798] = "", [1803] = "", [1804] = "", [1794] = "", [1805] = "", [1795] = "", [1800] = "" },
	[1800] = { [1799] = "", [1804] = "", [1794] = "", [2921] = "", [1795] = "", [1805] = "" },
	[1801] = { [1807] = "", [1806] = "", [1802] = "", [2999] = "", [2998] = "", [1797] = "" },
	[1802] = { [1807] = "", [1806] = "", [1797] = "", [1808] = "", [1798] = "", [1801] = "", [1803] = "" },
	[1803] = { [1799] = "", [1798] = "", [1807] = "", [1797] = "", [1808] = "", [1802] = "", [1804] = "", [1809] = "" },
	[1804] = { [1803] = "", [1798] = "", [1808] = "", [1800] = "", [1810] = "", [1805] = "", [1799] = "", [1809] = "" },
	[1805] = { [1799] = "", [1800] = "", [1804] = "", [1810] = "", [2921] = "", [2920] = "", [1809] = "" },
	[1806] = { [1807] = "", [3000] = "", [2999] = "", [1802] = "", [2998] = "", [1812] = "", [1801] = "", [1811] = "" },
	[1807] = { [1803] = "", [1806] = "", [1811] = "", [1802] = "", [1808] = "", [1813] = "", [1801] = "", [1812] = "" },
	[1808] = { [1807] = "", [1814] = "", [1812] = "", [1802] = "", [1804] = "", [1813] = "", [1803] = "", [1809] = "" },
	[1809] = { [1803] = "", [1814] = "", [1813] = "", [1804] = "", [1808] = "", [1805] = "", [1815] = "", [1810] = "" },
	[1810] = { [1805] = "", [1815] = "", [2915] = "", [1804] = "", [1814] = "", [2921] = "", [2920] = "", [1809] = "" },
	[1811] = { [1807] = "", [1816] = "", [1806] = "", [1817] = "", [3000] = "", [2999] = "", [3001] = "", [1812] = "" },
	[1812] = { [1807] = "", [1806] = "", [1816] = "", [1817] = "", [1808] = "", [1818] = "", [1813] = "", [1811] = "" },
	[1813] = { [1807] = "", [1814] = "", [1809] = "", [1817] = "", [1808] = "", [1818] = "", [1819] = "", [1812] = "" },
	[1814] = { [1808] = "", [1815] = "", [1810] = "", [1813] = "", [1819] = "", [1818] = "", [1820] = "", [1809] = "" },
	[1815] = { [1814] = "", [2920] = "", [2915] = "", [1810] = "", [1819] = "", [1820] = "", [1809] = "" },
	[1816] = { [3000] = "", [1812] = "", [1821] = "", [1817] = "", [1822] = "", [3002] = "", [3001] = "", [1811] = "" },
	[1817] = { [1823] = "", [1816] = "", [1821] = "", [1813] = "", [1822] = "", [1818] = "", [1812] = "", [1811] = "" },
	[1818] = { [1823] = "", [1814] = "", [1822] = "", [1813] = "", [1819] = "", [1824] = "", [1817] = "", [1812] = "" },
	[1819] = { [1823] = "", [1814] = "", [1815] = "", [1813] = "", [1825] = "", [1818] = "", [1820] = "", [1824] = "" },
	[1820] = { [1815] = "", [3023] = "", [3017] = "", [1819] = "", [1825] = "", [1814] = "", [1824] = "" },
	[1821] = { [3003] = "", [1826] = "", [3001] = "", [1817] = "", [1822] = "", [3002] = "", [1827] = "", [1816] = "" },
	[1822] = { [1823] = "", [1816] = "", [1821] = "", [1817] = "", [1826] = "", [1818] = "", [1827] = "", [1828] = "" },
	[1823] = { [1824] = "", [1829] = "", [1819] = "", [1817] = "", [1822] = "", [1818] = "", [1827] = "", [1828] = "" },
	[1824] = { [1823] = "", [1829] = "", [1830] = "", [1825] = "", [1819] = "", [1818] = "", [1820] = "", [1828] = "" },
	[1825] = { [1829] = "", [1830] = "", [3023] = "", [1819] = "", [3017] = "", [1820] = "", [1824] = "" },
	[1826] = { [3011] = "", [3003] = "", [1821] = "", [3008] = "", [1822] = "", [3002] = "", [1827] = "", [3004] = "" },
	[1827] = { [1823] = "", [1826] = "", [1821] = "", [1822] = "", [3012] = "", [3011] = "", [1828] = "" },
	[1828] = { [1823] = "", [1829] = "", [3013] = "", [1822] = "", [3012] = "", [1827] = "", [1824] = "" },
	[1829] = { [1823] = "", [1830] = "", [1828] = "", [3013] = "", [1825] = "", [3014] = "", [1824] = "" },
	[1830] = { [1829] = "", [2990] = "", [3017] = "", [3015] = "", [1825] = "", [3014] = "", [1824] = "" },
	[1831] = { [1838] = "", [1832] = "", [3212] = "", [1839] = "" },
	[1832] = { [1840] = "", [1831] = "", [1839] = "", [1833] = "", [3212] = "", [3211] = "", [1838] = "" },
	[1833] = { [3237] = "Jump1", [1840] = "", [1839] = "", [3293] = "Jump", [1832] = "", [3211] = "", [1841] = "" },
	[1838] = { [1831] = "", [1839] = "", [1845] = "", [1832] = "", [3212] = "", [1846] = "" },
	[1839] = {
		[1847] = "",
		[3212] = "",
		[1833] = "",
		[1840] = "",
		[1831] = "",
		[3211] = "",
		[1838] = "",
		[1832] = "",
		[1845] = "",
		[1846] = "",
	},
	[1840] = { [3211] = "", [1847] = "", [1848] = "", [1839] = "", [1833] = "", [1832] = "", [1846] = "", [1841] = "" },
	[1841] = { [1847] = "", [1840] = "", [1848] = "", [1833] = "", [1842] = "", [1849] = "" },
	[1842] = { [1848] = "", [1841] = "", [1843] = "", [1850] = "", [1849] = "" },
	[1843] = { [1844] = "", [1851] = "", [1842] = "", [1850] = "", [1849] = "" },
	[1844] = { [1851] = "", [1843] = "", [1850] = "" },
	[1845] = { [1846] = "", [1839] = "", [1838] = "", [1852] = "", [3209] = "", [1853] = "" },
	[1846] = { [1854] = "", [1847] = "", [1840] = "", [1839] = "", [1845] = "", [1852] = "", [1838] = "", [1853] = "" },
	[1847] = { [1853] = "", [1840] = "", [1846] = "", [1839] = "", [1841] = "", [1854] = "", [1848] = "", [1855] = "" },
	[1848] = { [1854] = "", [1840] = "", [1841] = "", [1856] = "", [1842] = "", [1849] = "", [1847] = "", [1855] = "" },
	[1849] = { [1841] = "", [1857] = "", [1848] = "", [1843] = "", [1842] = "", [1850] = "", [1856] = "", [1855] = "" },
	[1850] = { [1856] = "", [1844] = "", [1851] = "", [1843] = "", [1857] = "", [1858] = "", [1842] = "", [1849] = "" },
	[1851] = { [1858] = "", [1843] = "", [1844] = "", [1850] = "", [1857] = "" },
	[1852] = { [3209] = "", [1846] = "", [3206] = "", [1845] = "", [1860] = "", [1853] = "", [1859] = "" },
	[1853] = { [1852] = "", [1854] = "", [1846] = "", [1861] = "", [1845] = "", [1860] = "", [1847] = "", [1859] = "" },
	[1854] = { [1862] = "", [1847] = "", [1846] = "", [1861] = "", [1848] = "", [1860] = "", [1855] = "", [1853] = "" },
	[1855] = { [1861] = "", [1847] = "", [1848] = "", [1862] = "", [1854] = "", [1863] = "", [1856] = "", [1849] = "" },
	[1856] = { [1864] = "", [1863] = "", [1848] = "", [1862] = "", [1857] = "", [1850] = "", [1855] = "", [1849] = "" },
	[1857] = { [1851] = "", [1863] = "", [1856] = "", [1865] = "", [1864] = "", [1850] = "", [1858] = "", [1849] = "" },
	[1858] = { [1865] = "", [1857] = "", [1850] = "", [1864] = "", [1851] = "" },
	[1859] = { [3209] = "", [1860] = "", [3206] = "", [1867] = "", [1866] = "", [1852] = "", [1853] = "" },
	[1860] = { [1866] = "", [1854] = "", [1859] = "", [1861] = "", [1867] = "", [1852] = "", [1868] = "", [1853] = "" },
	[1861] = { [1855] = "", [1854] = "", [1869] = "", [1862] = "", [1867] = "", [1860] = "", [1868] = "", [1853] = "" },
	[1862] = { [1863] = "", [1854] = "", [1869] = "", [1861] = "", [1856] = "", [1870] = "", [1868] = "", [1855] = "" },
	[1863] = { [1869] = "", [1870] = "", [1856] = "", [1862] = "", [1864] = "", [1857] = "", [1871] = "", [1855] = "" },
	[1864] = { [1870] = "", [1863] = "", [1856] = "", [1858] = "", [1871] = "", [1872] = "", [1865] = "", [1857] = "" },
	[1865] = { [1858] = "", [1864] = "", [1871] = "", [1857] = "", [1872] = "" },
	[1866] = { [1874] = "", [1873] = "", [1867] = "", [1860] = "", [3206] = "", [1859] = "" },
	[1867] = { [1874] = "", [1873] = "", [1875] = "", [1861] = "", [1860] = "", [1866] = "", [1868] = "", [1859] = "" },
	[1868] = { [1874] = "", [1862] = "", [1869] = "", [1861] = "", [1867] = "", [1860] = "", [1875] = "", [1876] = "" },
	[1869] = { [1875] = "", [1870] = "", [1876] = "", [1861] = "", [1877] = "", [1863] = "", [1868] = "", [1862] = "" },
	[1870] = { [1876] = "", [1863] = "", [1869] = "", [1862] = "", [1877] = "", [1864] = "", [1878] = "", [1871] = "" },
	[1871] = { [1877] = "", [1870] = "", [1872] = "", [1865] = "", [1864] = "", [1879] = "", [1863] = "", [1878] = "" },
	[1872] = { [1879] = "", [1865] = "", [1871] = "", [1878] = "", [1864] = "" },
	[1873] = { [1874] = "", [1867] = "", [1880] = "", [1881] = "", [1866] = "" },
	[1874] = { [1880] = "", [1868] = "", [1882] = "", [1873] = "", [1867] = "", [1866] = "", [1881] = "", [1875] = "" },
	[1875] = { [1874] = "", [1881] = "", [1882] = "", [1869] = "", [1867] = "", [1883] = "", [1868] = "", [1876] = "" },
	[1876] = { [1882] = "", [1870] = "", [1869] = "", [1883] = "", [1877] = "", [1884] = "", [1868] = "", [1875] = "" },
	[1877] = { [1883] = "", [1870] = "", [1876] = "", [1878] = "", [1871] = "", [1884] = "", [1885] = "", [1869] = "" },
	[1878] = { [1879] = "", [1870] = "", [1886] = "", [1872] = "", [1877] = "", [1884] = "", [1885] = "", [1871] = "" },
	[1879] = { [1878] = "", [1886] = "", [1871] = "", [1885] = "", [1872] = "" },
	[1880] = { [1874] = "", [1888] = "", [1873] = "", [1887] = "", [1881] = "" },
	[1881] = { [1874] = "", [1887] = "", [1888] = "", [1873] = "", [1889] = "", [1880] = "", [1875] = "", [1882] = "" },
	[1882] = { [1874] = "", [1888] = "", [1883] = "", [1876] = "", [1889] = "", [1890] = "", [1881] = "", [1875] = "" },
	[1883] = { [1889] = "", [1890] = "", [1876] = "", [1891] = "", [1877] = "", [1884] = "", [1875] = "", [1882] = "" },
	[1884] = { [1892] = "", [1878] = "", [1883] = "", [1890] = "", [1877] = "", [1885] = "", [1891] = "", [1876] = "" },
	[1885] = { [1892] = "", [1878] = "", [1886] = "", [1879] = "", [1877] = "", [1884] = "", [1891] = "", [1893] = "" },
	[1886] = { [1892] = "", [1879] = "", [1893] = "", [1885] = "", [1878] = "" },
	[1887] = { [1888] = "", [1895] = "", [1880] = "", [1881] = "", [1894] = "" },
	[1888] = { [1894] = "", [1896] = "", [1882] = "", [1889] = "", [1895] = "", [1887] = "", [1881] = "", [1880] = "" },
	[1889] = { [1895] = "", [1883] = "", [1882] = "", [1888] = "", [1896] = "", [1890] = "", [1881] = "", [1897] = "" },
	[1890] = { [1896] = "", [1882] = "", [1883] = "", [1898] = "", [1889] = "", [1884] = "", [1891] = "", [1897] = "" },
	[1891] = { [1892] = "", [1883] = "", [1890] = "", [1899] = "", [1898] = "", [1884] = "", [1885] = "", [1897] = "" },
	[1892] = { [1899] = "", [1900] = "", [1886] = "", [1898] = "", [1893] = "", [1884] = "", [1891] = "", [1885] = "" },
	[1893] = { [1892] = "", [1900] = "", [1886] = "", [3252] = "", [3243] = "", [1885] = "", [1899] = "" },
	[1894] = { [1895] = "", [1887] = "", [1888] = "" },
	[1895] = { [1888] = "", [1896] = "", [1887] = "", [1889] = "", [1894] = "" },
	[1896] = { [1888] = "", [1895] = "", [1890] = "", [1889] = "", [1897] = "" },
	[1897] = { [1890] = "", [1896] = "", [1889] = "", [1891] = "", [1898] = "" },
	[1898] = { [1899] = "", [1890] = "", [1892] = "", [1891] = "", [1897] = "" },
	[1899] = { [1892] = "", [1900] = "", [1898] = "", [3241] = "", [1891] = "", [1893] = "" },
	[1900] = { [1892] = "", [3242] = "", [1893] = "", [3243] = "", [3241] = "", [1899] = "" },
	[1906] = { [1911] = "", [1907] = "", [1912] = "" },
	[1907] = { [1911] = "", [1913] = "", [1906] = "", [1912] = "", [1908] = "" },
	[1908] = { [1914] = "", [1909] = "", [1907] = "", [1912] = "", [1913] = "" },
	[1909] = { [1914] = "", [1913] = "", [1915] = "", [1910] = "", [1908] = "" },
	[1910] = { [1914] = "", [1909] = "", [1915] = "" },
	[1911] = { [1916] = "", [1906] = "", [1907] = "", [1912] = "", [1917] = "" },
	[1912] = { [1917] = "", [1911] = "", [1916] = "", [1906] = "", [1907] = "", [1918] = "", [1913] = "", [1908] = "" },
	[1913] = { [1917] = "", [1918] = "", [1919] = "", [1909] = "", [1907] = "", [1914] = "", [1912] = "", [1908] = "" },
	[1914] = { [1910] = "", [1918] = "", [1920] = "", [1909] = "", [1913] = "", [1915] = "", [1919] = "", [1908] = "" },
	[1915] = { [1914] = "", [1909] = "", [1952] = "", [1919] = "", [1910] = "", [1920] = "" },
	[1916] = { [1922] = "", [1911] = "", [1921] = "", [1912] = "", [1917] = "" },
	[1917] = { [1922] = "", [1911] = "", [1916] = "", [1921] = "", [1913] = "", [1918] = "", [1912] = "", [1923] = "" },
	[1918] = { [1922] = "", [1914] = "", [1919] = "", [1917] = "", [1913] = "", [1924] = "", [1912] = "", [1923] = "" },
	[1919] = { [1923] = "", [1918] = "", [1915] = "", [1925] = "", [1913] = "", [1924] = "", [1914] = "", [1920] = "" },
	[1920] = { [1914] = "", [1925] = "", [1924] = "", [1919] = "", [1915] = "" },
	[1921] = { [1922] = "", [1916] = "", [1917] = "", [1927] = "", [1926] = "" },
	[1922] = { [1926] = "", [1918] = "", [1916] = "", [1917] = "", [1928] = "", [1921] = "", [1927] = "", [1923] = "" },
	[1923] = { [1922] = "", [1918] = "", [1927] = "", [1917] = "", [1928] = "", [1924] = "", [1919] = "", [1929] = "" },
	[1924] = { [1928] = "", [1918] = "", [1920] = "", [1929] = "", [1925] = "", [1930] = "", [1919] = "", [1923] = "" },
	[1925] = { [1929] = "", [1930] = "", [1924] = "", [1919] = "", [1920] = "" },
	[1926] = { [1922] = "", [1932] = "", [1927] = "", [1921] = "", [1931] = "" },
	[1927] = { [1922] = "", [1932] = "", [1926] = "", [1921] = "", [1928] = "", [1931] = "", [1923] = "", [1933] = "" },
	[1928] = { [1922] = "", [1932] = "", [1927] = "", [1929] = "", [1934] = "", [1924] = "", [1933] = "", [1923] = "" },
	[1929] = { [1933] = "", [1925] = "", [1935] = "", [1930] = "", [1934] = "", [1924] = "", [1928] = "", [1923] = "" },
	[1930] = { [1929] = "", [1925] = "", [1935] = "", [1934] = "", [1924] = "" },
	[1931] = { [1932] = "", [1927] = "", [1926] = "" },
	[1932] = { [3253] = "", [1927] = "", [3254] = "", [1931] = "", [1928] = "", [1926] = "", [1933] = "" },
	[1933] = { [3253] = "", [1932] = "", [1927] = "", [1929] = "", [1934] = "", [3254] = "", [1928] = "" },
	[1934] = { [3253] = "", [3254] = "", [1929] = "", [1928] = "", [1935] = "", [1930] = "", [1933] = "" },
	[1935] = { [1930] = "", [1934] = "", [1929] = "" },
	[1936] = { [1940] = "", [1937] = "" },
	[1937] = { [1936] = "", [1938] = "" },
	[1938] = { [1937] = "", [1943] = "", [1939] = "" },
	[1939] = { [1938] = "", [1943] = "" },
	[1940] = { [1936] = "", [1945] = "", [1944] = "" },
	[1943] = { [1947] = "", [1946] = "", [1938] = "", [1939] = "" },
	[1944] = { [1948] = "", [1940] = "", [1945] = "", [1949] = "" },
	[1945] = { [1948] = "", [1940] = "", [1946] = "", [1944] = "", [1949] = "", [1950] = "" },
	[1946] = { [1947] = "", [1950] = "", [1945] = "", [1949] = "", [1943] = "", [1951] = "" },
	[1947] = { [1950] = "", [1946] = "", [1951] = "", [1943] = "" },
	[1948] = { [1945] = "", [1944] = "", [1953] = "", [1949] = "", [1952] = "" },
	[1949] = { [1948] = "", [1950] = "", [1945] = "", [1944] = "", [1953] = "", [1946] = "", [1954] = "", [1952] = "" },
	[1950] = { [1947] = "", [1955] = "", [1945] = "", [1953] = "", [1949] = "", [1951] = "", [1954] = "", [1946] = "" },
	[1951] = { [1947] = "", [1955] = "", [1946] = "", [1954] = "", [1950] = "" },
	[1952] = { [1957] = "", [1915] = "", [1953] = "", [1956] = "", [1949] = "", [1948] = "" },
	[1953] = { [1948] = "", [1950] = "", [1957] = "", [1958] = "", [1949] = "", [1956] = "", [1954] = "", [1952] = "" },
	[1954] = { [1958] = "", [1950] = "", [1957] = "", [1959] = "", [1953] = "", [1955] = "", [1951] = "", [1949] = "" },
	[1955] = { [1958] = "", [1950] = "", [1959] = "", [1984] = "", [1982] = "", [1951] = "", [1954] = "" },
	[1956] = { [1957] = "", [1953] = "", [3290] = "", [1961] = "", [3305] = "", [1952] = "" },
	[1957] = { [1958] = "", [1962] = "", [1961] = "", [1953] = "", [1956] = "", [1954] = "", [1952] = "" },
	[1958] = { [1957] = "", [1962] = "", [1961] = "", [1959] = "", [1953] = "", [1955] = "", [1954] = "", [1963] = "" },
	[1959] = { [1958] = "", [1955] = "", [1984] = "", [1986] = "", [1963] = "", [1982] = "", [1954] = "", [1962] = "" },
	[1961] = { [1958] = "", [1962] = "", [1965] = "", [3290] = "", [3305] = "", [1956] = "", [1966] = "", [1957] = "" },
	[1962] = { [1957] = "", [1959] = "", [1965] = "", [1961] = "", [1963] = "", [1967] = "", [1966] = "", [1958] = "" },
	[1963] = { [1958] = "", [1962] = "", [1984] = "", [1959] = "", [1967] = "", [1986] = "", [1966] = "", [1988] = "" },
	[1965] = { [3291] = "", [1962] = "", [1970] = "", [1961] = "", [3304] = "", [3290] = "", [1966] = "", [1969] = "" },
	[1966] = { [1970] = "", [1962] = "", [1965] = "", [1961] = "", [1967] = "", [1963] = "", [1969] = "", [1971] = "" },
	[1967] = { [1986] = "", [1962] = "", [1970] = "", [1988] = "", [1963] = "", [1990] = "", [1966] = "", [1971] = "" },
	[1969] = { [3291] = "", [1970] = "", [1974] = "", [1973] = "", [1966] = "", [1965] = "" },
	[1970] = { [1969] = "", [1967] = "", [1965] = "", [1975] = "", [1974] = "", [1973] = "", [1966] = "", [1971] = "" },
	[1971] = { [1988] = "", [1990] = "", [1970] = "", [1992] = "", [1967] = "", [1974] = "", [1966] = "", [1975] = "" },
	[1973] = { [3291] = "", [1970] = "", [1978] = "", [1974] = "", [1977] = "", [1969] = "" },
	[1974] = { [1977] = "", [1975] = "", [1970] = "", [1978] = "", [1979] = "", [1973] = "", [1969] = "", [1971] = "" },
	[1975] = { [1990] = "", [1992] = "", [1970] = "", [1978] = "", [1979] = "", [1994] = "", [1974] = "", [1971] = "" },
	[1977] = { [3260] = "", [3257] = "", [1978] = "", [1973] = "", [1974] = "" },
	[1978] = { [2344] = "", [2343] = "", [1975] = "", [1979] = "", [1973] = "", [1977] = "", [1974] = "" },
	[1979] = { [2344] = "", [2343] = "", [1975] = "", [1978] = "", [1974] = "", [1996] = "", [1994] = "" },
	[1980] = { [1982] = "", [1981] = "" },
	[1981] = { [1980] = "", [1982] = "" },
	[1982] = { [1984] = "", [1980] = "", [1981] = "", [1985] = "" },
	[1984] = { [1987] = "", [1986] = "", [1982] = "", [1985] = "" },
	[1985] = { [1984] = "", [1987] = "", [1986] = "", [1982] = "" },
	[1986] = { [1984] = "", [1987] = "", [1988] = "", [1985] = "", [1989] = "" },
	[1987] = { [1984] = "", [1986] = "", [1988] = "", [1989] = "", [1985] = "" },
	[1988] = { [1987] = "", [1990] = "", [1986] = "", [1991] = "", [1989] = "" },
	[1989] = { [1987] = "", [1990] = "", [1986] = "", [1991] = "", [1988] = "" },
	[1990] = { [1988] = "", [1993] = "", [1992] = "", [1991] = "", [1989] = "" },
	[1991] = { [1990] = "", [1988] = "", [1993] = "", [1992] = "", [1989] = "" },
	[1992] = { [1990] = "", [1991] = "", [1993] = "", [1995] = "", [1994] = "" },
	[1993] = { [1990] = "", [1991] = "", [1994] = "", [3466] = "", [1995] = "", [1992] = "" },
	[1994] = { [1997] = "", [1992] = "", [1993] = "", [1996] = "", [1995] = "" },
	[1995] = { [1997] = "", [2842] = "", [1992] = "", [1994] = "", [3466] = "", [1996] = "", [1993] = "" },
	[1996] = { [2804] = "", [1997] = "", [1994] = "", [2348] = "", [1995] = "", [2347] = "" },
	[1997] = { [2804] = "", [2842] = "", [1994] = "", [1996] = "", [1995] = "" },
	[1998] = { [1999] = "", [2005] = "", [1843] = "", [1850] = "", [2006] = "" },
	[1999] = { [2006] = "", [2005] = "", [1998] = "" },
	[2005] = { [1857] = "", [2006] = "", [1843] = "", [2013] = "", [2012] = "", [1850] = "", [1998] = "", [1999] = "" },
	[2006] = { [2012] = "", [1999] = "", [2005] = "", [2013] = "", [1998] = "" },
	[2010] = { [2017] = "", [2011] = "", [2018] = "" },
	[2011] = { [1956] = "", [2010] = "", [2018] = "", [2017] = "", [1952] = "" },
	[2012] = { [1864] = "", [2020] = "", [2005] = "", [2013] = "", [1857] = "", [2019] = "", [1850] = "", [2006] = "" },
	[2013] = { [2019] = "", [2020] = "", [2005] = "", [2012] = "", [2006] = "" },
	[2017] = { [2024] = "", [2010] = "", [2023] = "", [2011] = "", [3292] = "", [2018] = "" },
	[2018] = { [1961] = "", [2024] = "", [2010] = "", [2017] = "", [2011] = "", [1956] = "", [3292] = "" },
	[2019] = { [1871] = "", [2020] = "", [1864] = "", [2013] = "", [2012] = "", [2027] = "", [1857] = "", [2026] = "" },
	[2020] = { [2026] = "", [2019] = "", [2013] = "", [2012] = "", [2027] = "", [2021] = "", [2028] = "" },
	[2021] = { [2020] = "", [2022] = "", [2028] = "", [3296] = "Jump1", [2029] = "", [2027] = "" },
	[2022] = { [2021] = "", [3295] = "Jump1", [2028] = "", [2023] = "", [2029] = "", [2030] = "" },
	[2023] = { [2024] = "", [2031] = "", [3294] = "Jump1", [2030] = "", [2029] = "", [2017] = "", [2022] = "" },
	[2024] = { [2031] = "", [2018] = "", [2023] = "", [3292] = "", [2030] = "", [2017] = "" },
	[2026] = { [2033] = "", [2020] = "", [1878] = "", [1871] = "", [2034] = "", [2027] = "", [1864] = "", [2019] = "" },
	[2027] = { [2033] = "", [2020] = "", [2021] = "", [2035] = "", [2034] = "", [2019] = "", [2026] = "", [2028] = "" },
	[2028] = { [2034] = "", [2020] = "", [2022] = "", [2035] = "", [2029] = "", [2021] = "", [2036] = "", [2027] = "" },
	[2029] = { [2023] = "", [2035] = "", [2022] = "", [2030] = "", [2037] = "", [2021] = "", [2036] = "", [2028] = "" },
	[2030] = { [2031] = "", [2024] = "", [2022] = "", [2023] = "", [2029] = "", [2038] = "", [2036] = "", [2037] = "" },
	[2031] = { [2039] = "", [2038] = "", [2037] = "", [2023] = "", [3292] = "", [2030] = "", [2024] = "" },
	[2033] = { [2026] = "", [1878] = "", [1871] = "", [2041] = "", [2034] = "", [2027] = "", [1885] = "", [2040] = "" },
	[2034] = { [2033] = "", [2035] = "", [2040] = "", [2041] = "", [2026] = "", [2027] = "", [2042] = "", [2028] = "" },
	[2035] = { [2042] = "", [2041] = "", [2029] = "", [2043] = "", [2034] = "", [2027] = "", [2036] = "", [2028] = "" },
	[2036] = { [2042] = "", [2035] = "", [2030] = "", [2043] = "", [2029] = "", [2044] = "", [2037] = "", [2028] = "" },
	[2037] = { [2043] = "", [2045] = "", [2031] = "", [2030] = "", [2029] = "", [2044] = "", [2036] = "", [2038] = "" },
	[2038] = { [2031] = "", [2039] = "", [2045] = "", [2037] = "", [2030] = "", [2046] = "", [2044] = "", [3292] = "" },
	[2039] = { [2045] = "", [2031] = "", [3292] = "", [2046] = "", [1973] = "", [1969] = "", [2038] = "" },
	[2040] = { [2033] = "", [1878] = "", [2041] = "", [2034] = "", [1885] = "" },
	[2041] = { [2033] = "", [2035] = "", [2034] = "", [2042] = "", [2040] = "" },
	[2042] = { [2035] = "", [2041] = "", [2034] = "", [2036] = "", [2043] = "" },
	[2043] = { [2042] = "", [2035] = "", [2044] = "", [2036] = "", [2037] = "" },
	[2044] = { [2043] = "", [2045] = "", [2038] = "", [2036] = "", [2037] = "" },
	[2045] = { [2039] = "", [2046] = "", [2044] = "", [2038] = "", [2037] = "" },
	[2046] = { [2039] = "", [2045] = "", [1973] = "", [1977] = "", [2038] = "" },
	[2047] = { [2048] = "", [2051] = "", [2052] = "" },
	[2048] = { [2052] = "", [2105] = "", [2053] = "", [2049] = "", [2051] = "", [2047] = "" },
	[2049] = { [2106] = "", [2048] = "", [2054] = "", [2053] = "", [2050] = "", [2105] = "", [2052] = "" },
	[2050] = { [2106] = "", [2105] = "", [2053] = "", [2049] = "", [2107] = "", [2054] = "" },
	[2051] = { [2056] = "", [2047] = "", [2048] = "", [2052] = "", [2055] = "" },
	[2052] = {
		[2048] = "",
		[2047] = "",
		[2051] = "",
		[3635] = "",
		[2056] = "",
		[2053] = "",
		[2049] = "",
		[2055] = "",
		[2057] = "",
	},
	[2053] = { [2056] = "", [2052] = "", [2054] = "", [2050] = "", [2049] = "", [2048] = "", [2057] = "" },
	[2054] = { [2053] = "", [2050] = "", [2049] = "", [2057] = "" },
	[2055] = { [2056] = "", [2052] = "", [2060] = "", [2051] = "", [2059] = "" },
	[2056] = { [2059] = "", [2052] = "", [2053] = "", [2057] = "", [2061] = "", [2060] = "", [2051] = "", [2055] = "" },
	[2057] = { [2053] = "", [2056] = "", [2054] = "", [2061] = "", [2062] = "", [2060] = "", [2052] = "" },
	[2059] = { [2056] = "", [2064] = "", [3468] = "", [3467] = "", [2063] = "", [2060] = "", [2055] = "" },
	[2060] = { [2063] = "", [2056] = "", [2064] = "", [2057] = "", [2061] = "", [2065] = "", [2059] = "", [2055] = "" },
	[2061] = { [2064] = "", [2056] = "", [2065] = "", [2062] = "", [2066] = "", [2060] = "", [2057] = "" },
	[2062] = { [2065] = "", [2061] = "", [2066] = "", [2057] = "" },
	[2063] = { [2068] = "", [2067] = "", [2064] = "", [2060] = "", [2059] = "" },
	[2064] = { [2068] = "", [2067] = "", [2065] = "", [2069] = "", [2061] = "", [2063] = "", [2060] = "", [2059] = "" },
	[2065] = { [2068] = "", [2062] = "", [2064] = "", [2070] = "", [2061] = "", [2066] = "", [2060] = "", [2069] = "" },
	[2066] = { [2065] = "", [2070] = "", [2061] = "", [2062] = "", [2069] = "" },
	[2067] = { [2068] = "", [2072] = "", [2064] = "", [2071] = "", [3466] = "", [2063] = "" },
	[2068] = { [2073] = "", [2067] = "", [2064] = "", [2065] = "", [2071] = "", [2069] = "", [2072] = "", [2063] = "" },
	[2069] = { [2068] = "", [2072] = "", [2064] = "", [2070] = "", [2074] = "", [2066] = "", [2073] = "", [2065] = "" },
	[2070] = { [2065] = "", [2074] = "", [2066] = "", [2073] = "", [2069] = "" },
	[2071] = { [2068] = "", [2067] = "", [2842] = "", [2072] = "" },
	[2072] = { [2068] = "", [2067] = "", [2073] = "", [2071] = "", [2069] = "" },
	[2073] = { [2068] = "", [2072] = "", [2074] = "", [2070] = "", [2069] = "" },
	[2074] = { [2070] = "", [2073] = "", [2069] = "" },
	[2075] = { [2079] = "", [2078] = "", [2076] = "" },
	[2076] = { [2077] = "", [2075] = "", [2080] = "", [2078] = "", [2079] = "" },
	[2077] = { [2080] = "", [2079] = "", [2076] = "" },
	[2078] = { [2075] = "", [2079] = "", [2082] = "", [2081] = "", [2076] = "" },
	[2079] = { [3465] = "", [2077] = "", [2082] = "", [2081] = "", [2075] = "", [2080] = "", [2078] = "", [2076] = "" },
	[2080] = { [2120] = "", [2077] = "", [2079] = "", [2082] = "", [3465] = "", [2076] = "" },
	[2081] = { [2082] = "", [2079] = "", [2084] = "", [2078] = "", [2085] = "" },
	[2082] = { [3465] = "", [2079] = "", [2084] = "", [2085] = "", [2080] = "", [2078] = "", [2081] = "" },
	[2084] = { [2085] = "", [2087] = "", [2088] = "", [2081] = "", [2082] = "" },
	[2085] = { [2082] = "", [2087] = "", [2088] = "", [2084] = "", [2081] = "", [3465] = "" },
	[2087] = { [2090] = "", [2085] = "", [2088] = "", [2091] = "", [2084] = "" },
	[2088] = { [2090] = "", [2085] = "", [2087] = "", [2084] = "", [3465] = "", [2091] = "" },
	[2090] = { [2093] = "", [2094] = "", [2087] = "", [2088] = "", [2091] = "" },
	[2091] = { [2090] = "", [2093] = "", [2094] = "", [2087] = "", [2088] = "" },
	[2093] = { [2090] = "", [2094] = "", [2097] = "", [2091] = "", [2096] = "" },
	[2094] = { [2090] = "", [2093] = "", [3469] = "", [2096] = "", [2097] = "", [2091] = "" },
	[2096] = { [2093] = "", [2094] = "", [2100] = "", [2097] = "", [2099] = "" },
	[2097] = { [2093] = "", [2096] = "", [2100] = "", [3469] = "", [2099] = "", [2094] = "" },
	[2099] = { [2103] = "", [2096] = "", [2100] = "", [2097] = "", [3472] = "" },
	[2100] = { [2103] = "", [2096] = "", [3468] = "", [3469] = "", [2097] = "", [2099] = "", [3472] = "" },
	[2103] = { [2107] = "", [3468] = "", [2105] = "", [2100] = "", [2106] = "", [2099] = "", [3472] = "" },
	[2105] = { [2106] = "", [2048] = "", [2103] = "", [2049] = "", [2050] = "", [3472] = "" },
	[2106] = { [2107] = "", [2103] = "", [2105] = "", [3468] = "", [2049] = "", [2050] = "", [3472] = "" },
	[2107] = { [2106] = "", [2103] = "", [3468] = "", [2050] = "" },
	[2120] = { [2121] = "", [3465] = "", [2080] = "" },
	[2121] = { [2122] = "", [2120] = "" },
	[2122] = { [2123] = "", [2121] = "" },
	[2123] = { [2124] = "", [2122] = "" },
	[2124] = { [2123] = "", [2125] = "" },
	[2125] = { [2126] = "", [2124] = "" },
	[2126] = { [2125] = "", [2127] = "" },
	[2127] = { [2126] = "", [2128] = "" },
	[2128] = { [2127] = "", [2129] = "" },
	[2129] = { [2130] = "", [2128] = "" },
	[2130] = { [2129] = "", [2131] = "" },
	[2131] = { [2130] = "" },
	[2144] = { [2148] = "", [2149] = "", [2145] = "" },
	[2145] = { [2146] = "", [2149] = "", [2144] = "", [2150] = "", [2148] = "" },
	[2146] = { [2147] = "", [2149] = "", [2151] = "", [2150] = "", [2145] = "" },
	[2147] = { [2146] = "", [2151] = "", [2150] = "" },
	[2148] = {
		[3471] = "",
		[2149] = "",
		[2144] = "",
		[2152] = "",
		[3470] = "",
		[3468] = "",
		[3469] = "",
		[2153] = "",
		[2145] = "",
	},
	[2149] = { [2148] = "", [2152] = "", [2153] = "", [2146] = "", [2144] = "", [2154] = "", [2150] = "", [2145] = "" },
	[2150] = { [2146] = "", [2153] = "", [2155] = "", [2149] = "", [2147] = "", [2154] = "", [2151] = "", [2145] = "" },
	[2151] = { [2146] = "", [2155] = "", [2154] = "", [2150] = "", [2147] = "" },
	[2152] = { [2148] = "", [3468] = "", [2153] = "", [2149] = "", [2156] = "", [2157] = "", [2107] = "" },
	[2153] = { [2148] = "", [2156] = "", [2150] = "", [2149] = "", [2158] = "", [2154] = "", [2157] = "", [2152] = "" },
	[2154] = { [2158] = "", [2157] = "", [2153] = "", [2149] = "", [2151] = "", [2159] = "", [2150] = "", [2155] = "" },
	[2155] = { [2158] = "", [2159] = "", [2154] = "", [2150] = "", [2151] = "" },
	[2156] = { [2153] = "", [2100] = "", [2050] = "", [2157] = "", [2152] = "" },
	[2157] = { [2158] = "", [2153] = "", [3471] = "", [3470] = "", [2156] = "", [2154] = "", [2152] = "" },
	[2158] = { [3470] = "", [2155] = "", [3471] = "", [2153] = "", [2154] = "", [2159] = "", [2157] = "" },
	[2159] = { [2158] = "", [3471] = "", [3470] = "", [2154] = "", [2155] = "" },
	[2168] = {
		[3623] = "Jump1",
		[3622] = "Jump1",
		[2170] = "",
		[3604] = "",
		[2172] = "",
		[3605] = "",
		[2171] = "",
		[2169] = "",
	},
	[2169] = { [2172] = "", [3604] = "", [2168] = "", [3605] = "", [2171] = "" },
	[2170] = { [2174] = "", [3624] = "Jump1", [2168] = "", [3623] = "Jump1", [2171] = "", [2173] = "" },
	[2171] = {
		[2174] = "",
		[2175] = "",
		[2173] = "",
		[2169] = "",
		[2168] = "",
		[3623] = "Jump1",
		[2172] = "",
		[2170] = "",
	},
	[2172] = { [2174] = "", [2175] = "", [2168] = "", [2171] = "", [2169] = "" },
	[2173] = {
		[2174] = "",
		[3624] = "Jump1",
		[2176] = "",
		[3623] = "Jump1",
		[3620] = "",
		[2177] = "",
		[2171] = "",
		[2170] = "",
	},
	[2174] = { [2176] = "", [2175] = "", [2178] = "", [2173] = "", [2172] = "", [2177] = "", [2171] = "", [2170] = "" },
	[2175] = { [2174] = "", [2178] = "", [2172] = "", [2177] = "", [2171] = "" },
	[2176] = { [2174] = "", [807] = "", [3624] = "Jump1", [3620] = "", [806] = "", [2177] = "", [2173] = "" },
	[2177] = { [807] = "", [2178] = "", [2173] = "", [2174] = "", [2175] = "", [2176] = "", [808] = "" },
	[2178] = { [2174] = "", [808] = "", [2177] = "", [809] = "", [2175] = "" },
	[2179] = { [2820] = "", [2180] = "", [2819] = "", [1320] = "", [2183] = "", [1319] = "", [2184] = "" },
	[2180] = { [1321] = "", [2183] = "", [2179] = "", [1320] = "", [2185] = "", [2181] = "", [1319] = "", [2184] = "" },
	[2181] = { [1322] = "", [2180] = "", [2185] = "", [1321] = "", [1320] = "", [2186] = "", [2182] = "", [2184] = "" },
	[2182] = { [1322] = "", [1321] = "", [2185] = "", [905] = "", [897] = "", [2186] = "", [901] = "", [2181] = "" },
	[2183] = { [2180] = "", [2179] = "", [2188] = "", [2184] = "", [2818] = "", [2819] = "", [2187] = "" },
	[2184] = { [2183] = "", [2180] = "", [2179] = "", [2188] = "", [2189] = "", [2181] = "", [2185] = "", [2187] = "" },
	[2185] = { [2188] = "", [2180] = "", [2186] = "", [2190] = "", [2189] = "", [2181] = "", [2182] = "", [2184] = "" },
	[2186] = { [901] = "", [905] = "", [2185] = "", [2190] = "", [2189] = "", [2181] = "", [2182] = "", [909] = "" },
	[2187] = { [2183] = "", [2818] = "", [2188] = "", [2191] = "", [2184] = "", [2819] = "", [2192] = "" },
	[2188] = { [2191] = "", [2183] = "", [2185] = "", [2193] = "", [2189] = "", [2192] = "", [2187] = "", [2184] = "" },
	[2189] = { [2192] = "", [2194] = "", [2185] = "", [2188] = "", [2193] = "", [2186] = "", [2190] = "", [2184] = "" },
	[2190] = { [2193] = "", [909] = "", [2185] = "", [905] = "", [2189] = "", [2186] = "", [913] = "", [2194] = "" },
	[2191] = { [2362] = "", [2195] = "", [2364] = "", [2188] = "", [2196] = "", [2192] = "", [2187] = "" },
	[2192] = { [2189] = "", [2195] = "", [2197] = "", [2188] = "", [2191] = "", [2193] = "", [2196] = "", [2187] = "" },
	[2193] = { [2196] = "", [2190] = "", [2194] = "", [2188] = "", [2189] = "", [2198] = "", [2197] = "", [2192] = "" },
	[2194] = { [917] = "", [2197] = "", [2189] = "", [2190] = "", [2193] = "", [2198] = "", [913] = "", [909] = "" },
	[2195] = { [2362] = "", [2200] = "", [2364] = "", [2192] = "", [2191] = "", [2366] = "", [2199] = "", [2196] = "" },
	[2196] = { [2199] = "", [2195] = "", [2193] = "", [2197] = "", [2191] = "", [2201] = "", [2200] = "", [2192] = "" },
	[2197] = { [2202] = "", [2196] = "", [2194] = "", [2201] = "", [2193] = "", [2198] = "", [2200] = "", [2192] = "" },
	[2198] = { [2202] = "", [921] = "", [917] = "", [2197] = "", [2193] = "", [2201] = "", [913] = "", [2194] = "" },
	[2199] = { [2195] = "", [2364] = "", [2366] = "", [2200] = "", [2196] = "" },
	[2200] = { [2195] = "", [2201] = "", [2197] = "", [2199] = "", [2196] = "" },
	[2201] = { [2202] = "", [2197] = "", [2198] = "", [2200] = "", [2196] = "" },
	[2202] = { [2197] = "", [921] = "", [2198] = "", [917] = "", [2201] = "" },
	[2203] = { [2210] = "", [2211] = "", [2808] = "", [2358] = "", [2204] = "" },
	[2204] = { [2210] = "", [2211] = "", [2205] = "", [2359] = "", [2212] = "", [2203] = "", [2358] = "", [2808] = "" },
	[2205] = {
		[2211] = "",
		[2355] = "",
		[2206] = "",
		[2359] = "",
		[2204] = "",
		[2212] = "",
		[2360] = "",
		[2358] = "",
		[2213] = "",
	},
	[2206] = { [2360] = "", [2205] = "", [2359] = "", [2214] = "", [2212] = "", [2207] = "", [2358] = "", [2213] = "" },
	[2207] = {
		[2360] = "",
		[2856] = "",
		[2206] = "",
		[2208] = "",
		[2213] = "",
		[2214] = "",
		[2855] = "",
		[2359] = "",
		[2357] = "",
		[2215] = "",
	},
	[2208] = { [2360] = "", [2856] = "", [2214] = "", [2207] = "", [2846] = "", [2215] = "" },
	[2210] = { [2211] = "", [2217] = "", [2203] = "", [2218] = "", [2204] = "" },
	[2211] = { [2210] = "", [2212] = "", [2219] = "", [2217] = "", [2205] = "", [2218] = "", [2203] = "", [2204] = "" },
	[2212] = { [2213] = "", [2205] = "", [2219] = "", [2211] = "", [2206] = "", [2218] = "", [2220] = "", [2204] = "" },
	[2213] = { [2221] = "", [2212] = "", [2219] = "", [2214] = "", [2206] = "", [2207] = "", [2220] = "", [2205] = "" },
	[2214] = { [2220] = "", [2222] = "", [2206] = "", [2215] = "", [2221] = "", [2207] = "", [2208] = "", [2213] = "" },
	[2215] = { [2221] = "", [2222] = "", [2214] = "", [2207] = "", [2208] = "", [2846] = "" },
	[2217] = { [2210] = "", [2211] = "" },
	[2218] = { [2210] = "", [2211] = "", [2224] = "", [2212] = "", [2226] = "", [2219] = "", [2225] = "" },
	[2219] = { [2225] = "", [2212] = "", [2227] = "", [2211] = "", [2226] = "", [2218] = "", [2220] = "", [2213] = "" },
	[2220] = { [2214] = "", [2212] = "", [2219] = "", [2228] = "", [2221] = "", [2226] = "", [2227] = "", [2213] = "" },
	[2221] = { [2215] = "", [2222] = "", [2227] = "", [2214] = "", [2229] = "", [2228] = "", [2220] = "", [2213] = "" },
	[2222] = { [2228] = "", [2214] = "", [2221] = "", [2229] = "", [2215] = "" },
	[2224] = { [2232] = "", [2231] = "", [2218] = "", [2812] = "", [2225] = "" },
	[2225] = { [2219] = "", [2232] = "", [2231] = "", [2218] = "", [2224] = "", [2226] = "", [2233] = "" },
	[2226] = { [2233] = "", [2232] = "", [2219] = "", [2234] = "", [2227] = "", [2218] = "", [2220] = "", [2225] = "" },
	[2227] = { [2233] = "", [2235] = "", [2219] = "", [2228] = "", [2221] = "", [2226] = "", [2220] = "", [2234] = "" },
	[2228] = { [2229] = "", [2222] = "", [2227] = "", [2235] = "", [2221] = "", [2236] = "", [2220] = "", [2234] = "" },
	[2229] = { [2235] = "", [2222] = "", [2228] = "", [2221] = "", [2236] = "" },
	[2231] = { [2232] = "", [2814] = "", [2239] = "", [2812] = "", [2224] = "", [2238] = "", [2225] = "" },
	[2232] = { [2238] = "", [2240] = "", [2226] = "", [2231] = "", [2233] = "", [2224] = "", [2239] = "", [2225] = "" },
	[2233] = { [2239] = "", [2232] = "", [2227] = "", [2241] = "", [2234] = "", [2226] = "", [2240] = "", [2225] = "" },
	[2234] = { [2228] = "", [2240] = "", [2227] = "", [2241] = "", [2242] = "", [2226] = "", [2235] = "", [2233] = "" },
	[2235] = { [2241] = "", [2229] = "", [2227] = "", [2228] = "", [2243] = "", [2242] = "", [2236] = "", [2234] = "" },
	[2236] = { [2242] = "", [2243] = "", [2228] = "", [2229] = "", [2235] = "" },
	[2238] = { [2239] = "", [2232] = "", [2809] = "", [2231] = "", [872] = "", [2812] = "", [2245] = "", [2246] = "" },
	[2239] = { [2240] = "", [2232] = "", [2233] = "", [2231] = "", [2247] = "", [2238] = "", [2245] = "", [2246] = "" },
	[2240] = { [2246] = "", [2232] = "", [2234] = "", [2239] = "", [2247] = "", [2248] = "", [2241] = "", [2233] = "" },
	[2241] = { [2247] = "", [2240] = "", [2235] = "", [2242] = "", [2248] = "", [2249] = "", [2234] = "", [2233] = "" },
	[2242] = { [2248] = "", [2249] = "", [2243] = "", [2235] = "", [2250] = "", [2241] = "", [2236] = "", [2234] = "" },
	[2243] = { [2249] = "", [2235] = "", [2250] = "", [2236] = "", [2242] = "" },
	[2245] = { [2253] = "", [2809] = "", [876] = "", [2239] = "", [2252] = "", [2238] = "", [872] = "", [2246] = "" },
	[2246] = { [2253] = "", [2240] = "", [2252] = "", [2239] = "", [2247] = "", [2238] = "", [2245] = "", [2254] = "" },
	[2247] = { [2254] = "", [2240] = "", [2253] = "", [2239] = "", [2248] = "", [2241] = "", [2255] = "", [2246] = "" },
	[2248] = { [2254] = "", [2240] = "", [2242] = "", [2241] = "", [2247] = "", [2256] = "", [2255] = "", [2249] = "" },
	[2249] = { [2250] = "", [2256] = "", [2243] = "", [2241] = "", [2248] = "", [2257] = "", [2255] = "", [2242] = "" },
	[2250] = { [2249] = "", [2243] = "", [2242] = "", [2256] = "", [2257] = "" },
	[2252] = { [2253] = "", [2259] = "", [872] = "", [876] = "", [2246] = "", [2245] = "", [2260] = "" },
	[2253] = { [2254] = "", [2247] = "", [2259] = "", [2261] = "", [2252] = "", [2260] = "", [2245] = "", [2246] = "" },
	[2254] = { [2253] = "", [2260] = "", [2248] = "", [2262] = "", [2247] = "", [2255] = "", [2261] = "", [2246] = "" },
	[2255] = { [2254] = "", [2256] = "", [2248] = "", [2249] = "", [2247] = "", [2263] = "", [2261] = "", [2262] = "" },
	[2256] = { [2262] = "", [2263] = "", [2250] = "", [2264] = "", [2248] = "", [2257] = "", [2255] = "", [2249] = "" },
	[2257] = { [2256] = "", [2263] = "", [2250] = "", [2264] = "", [2249] = "" },
	[2259] = { [2253] = "", [2267] = "", [2252] = "", [2260] = "" },
	[2260] = { [2253] = "", [2268] = "", [2259] = "", [2254] = "", [2252] = "", [2261] = "", [2267] = "" },
	[2261] = { [2253] = "", [2267] = "", [2269] = "", [2268] = "", [2262] = "", [2254] = "", [2255] = "", [2260] = "" },
	[2262] = { [2254] = "", [2263] = "", [2269] = "", [2268] = "", [2256] = "", [2255] = "", [2261] = "", [2270] = "" },
	[2263] = { [2269] = "", [2256] = "", [2271] = "", [2264] = "", [2262] = "", [2257] = "", [2255] = "", [2270] = "" },
	[2264] = { [2270] = "", [2256] = "", [2271] = "", [2263] = "", [2257] = "" },
	[2267] = { [2268] = "", [2274] = "", [2259] = "", [2275] = "", [2261] = "", [2260] = "" },
	[2268] = { [2274] = "", [2267] = "", [2269] = "", [2276] = "", [2262] = "", [2275] = "", [2261] = "", [2260] = "" },
	[2269] = { [2268] = "", [2263] = "", [2275] = "", [2270] = "", [2262] = "", [2277] = "", [2261] = "", [2276] = "" },
	[2270] = { [2271] = "", [2263] = "", [2269] = "", [2278] = "", [2262] = "", [2277] = "", [2264] = "", [2276] = "" },
	[2271] = { [2277] = "", [2263] = "", [2278] = "", [2264] = "", [2270] = "" },
	[2273] = { [2280] = "", [892] = "", [2848] = "", [2274] = "" },
	[2274] = { [2268] = "", [2280] = "", [2282] = "", [2273] = "", [2275] = "", [2848] = "", [2267] = "" },
	[2275] = { [2268] = "", [2282] = "", [2269] = "", [2276] = "", [2283] = "", [2274] = "", [2267] = "" },
	[2276] = { [2268] = "", [2284] = "", [2269] = "", [2282] = "", [2275] = "", [2283] = "", [2277] = "", [2270] = "" },
	[2277] = { [2285] = "", [2284] = "", [2269] = "", [2271] = "", [2278] = "", [2283] = "", [2276] = "", [2270] = "" },
	[2278] = { [2284] = "", [2271] = "", [2277] = "", [2285] = "", [2270] = "" },
	[2280] = { [2849] = "", [892] = "", [2273] = "", [2848] = "", [2287] = "", [896] = "", [2274] = "" },
	[2282] = { [2289] = "", [2290] = "", [2847] = "", [2283] = "", [2275] = "", [2276] = "", [2274] = "" },
	[2283] = { [2289] = "", [2284] = "", [2282] = "", [2291] = "", [2277] = "", [2275] = "", [2290] = "", [2276] = "" },
	[2284] = { [2290] = "", [2292] = "", [2285] = "", [2291] = "", [2278] = "", [2283] = "", [2277] = "", [2276] = "" },
	[2285] = { [2284] = "", [2291] = "", [2292] = "", [2278] = "", [2277] = "" },
	[2287] = { [2849] = "", [2280] = "", [892] = "", [2294] = "", [2848] = "", [2295] = "", [896] = "", [900] = "" },
	[2289] = { [2847] = "", [2290] = "", [2295] = "", [2296] = "", [2283] = "", [2282] = "", [2297] = "" },
	[2290] = { [2296] = "", [2289] = "", [2282] = "", [2291] = "", [2284] = "", [2283] = "", [2298] = "", [2297] = "" },
	[2291] = { [2285] = "", [2284] = "", [2290] = "", [2292] = "", [2299] = "", [2283] = "", [2298] = "", [2297] = "" },
	[2292] = { [2284] = "", [2285] = "", [2291] = "", [2299] = "", [2298] = "" },
	[2294] = { [2849] = "", [2302] = "", [2287] = "", [900] = "", [896] = "", [2295] = "" },
	[2295] = { [2303] = "", [2289] = "", [2296] = "", [2294] = "", [2287] = "", [2849] = "", [2302] = "" },
	[2296] = { [2303] = "", [2289] = "", [2290] = "", [2302] = "", [2295] = "", [2304] = "", [2297] = "" },
	[2297] = { [2303] = "", [2289] = "", [2296] = "", [2291] = "", [2305] = "", [2304] = "", [2298] = "", [2290] = "" },
	[2298] = { [2306] = "", [2292] = "", [2290] = "", [2291] = "", [2305] = "", [2304] = "", [2299] = "", [2297] = "" },
	[2299] = { [2306] = "", [2291] = "", [2305] = "", [2292] = "", [2298] = "" },
	[2302] = { [2303] = "", [2310] = "", [2296] = "", [2294] = "", [2309] = "", [2295] = "" },
	[2303] = { [2309] = "", [2302] = "", [2296] = "", [2310] = "", [2311] = "", [2295] = "", [2304] = "", [2297] = "" },
	[2304] = { [2303] = "", [2310] = "", [2296] = "", [2305] = "", [2311] = "", [2312] = "", [2298] = "", [2297] = "" },
	[2305] = { [2306] = "", [2311] = "", [2312] = "", [2313] = "", [2299] = "", [2304] = "", [2298] = "", [2297] = "" },
	[2306] = { [2312] = "", [2313] = "", [2299] = "", [2305] = "", [2298] = "" },
	[2309] = { [2316] = "", [2302] = "", [2303] = "", [2315] = "", [2310] = "", [2317] = "" },
	[2310] = { [2303] = "", [2302] = "", [2316] = "", [2304] = "", [2311] = "", [2309] = "", [2317] = "", [2318] = "" },
	[2311] = { [2303] = "", [2310] = "", [2312] = "", [2319] = "", [2305] = "", [2304] = "", [2317] = "", [2318] = "" },
	[2312] = { [2306] = "", [2305] = "", [2313] = "", [2319] = "", [2311] = "", [2304] = "", [2320] = "", [2318] = "" },
	[2313] = { [2306] = "", [2319] = "", [2312] = "", [2321] = "", [2305] = "", [2320] = "" },
	[2315] = { [2316] = "", [2323] = "", [2309] = "", [2322] = "" },
	[2316] = { [2324] = "", [2310] = "", [2323] = "", [2315] = "", [2322] = "", [2317] = "", [2309] = "" },
	[2317] = { [2324] = "", [2310] = "", [2323] = "", [2325] = "", [2311] = "", [2309] = "", [2316] = "", [2318] = "" },
	[2318] = { [2324] = "", [2310] = "", [2312] = "", [2319] = "", [2311] = "", [2325] = "", [2317] = "", [2326] = "" },
	[2319] = { [2320] = "", [2313] = "", [2312] = "", [2326] = "", [2311] = "", [2325] = "", [2318] = "" },
	[2320] = { [2326] = "", [2313] = "", [2319] = "", [2321] = "", [2312] = "" },
	[2321] = { [2313] = "", [2731] = "MultiJump", [2730] = "MultiJump", [2320] = "" },
	[2322] = { [2316] = "", [2323] = "", [2315] = "", [2330] = "", [2329] = "" },
	[2323] = { [2316] = "", [2324] = "", [2322] = "", [2315] = "", [2330] = "", [2331] = "", [2317] = "", [2329] = "" },
	[2324] = { [2316] = "", [2331] = "", [2323] = "", [2332] = "", [2330] = "", [2325] = "", [2317] = "", [2318] = "" },
	[2325] = { [2324] = "", [2319] = "", [2331] = "", [2332] = "", [2333] = "", [2326] = "", [2317] = "", [2318] = "" },
	[2326] = { [2333] = "", [2729] = "Jump", [2319] = "", [2320] = "", [2325] = "", [2332] = "", [2318] = "" },
	[2329] = { [2336] = "", [2322] = "", [2323] = "", [2330] = "", [2337] = "" },
	[2330] = { [2324] = "", [2338] = "", [2323] = "", [2336] = "", [2331] = "", [2337] = "", [2322] = "", [2329] = "" },
	[2331] = { [2324] = "", [2338] = "", [2323] = "", [2332] = "", [2330] = "", [2325] = "", [2337] = "", [2339] = "" },
	[2332] = { [2324] = "", [2338] = "", [2339] = "", [2326] = "", [2340] = "", [2325] = "", [2333] = "", [2331] = "" },
	[2333] = { [2340] = "", [2332] = "", [2326] = "", [2325] = "", [2339] = "", [2729] = "Jump" },
	[2336] = { [2330] = "", [2337] = "", [2329] = "" },
	[2337] = { [2338] = "", [2331] = "", [2330] = "", [2336] = "", [2329] = "" },
	[2338] = { [2339] = "", [2332] = "", [2330] = "", [2337] = "", [2795] = "", [2331] = "" },
	[2339] = { [2333] = "", [2338] = "", [2331] = "", [2332] = "", [2340] = "" },
	[2340] = { [2333] = "", [2339] = "", [2332] = "" },
	[2343] = { [2344] = "", [2346] = "", [2347] = "" },
	[2344] = { [2347] = "", [2343] = "", [2348] = "", [2346] = "" },
	[2346] = { [2347] = "", [2343] = "", [2349] = "", [2344] = "", [2350] = "" },
	[2347] = { [2350] = "", [2346] = "", [2351] = "", [2349] = "", [2344] = "", [2348] = "", [2343] = "" },
	[2348] = { [2347] = "", [2350] = "", [2344] = "", [2351] = "" },
	[2349] = { [2350] = "", [2352] = "", [2353] = "", [2805] = "", [2347] = "", [2346] = "" },
	[2350] = { [2347] = "", [2346] = "", [2353] = "", [2352] = "", [2349] = "", [2354] = "", [2348] = "", [2351] = "" },
	[2351] = { [2350] = "", [2354] = "", [2353] = "", [2348] = "", [2347] = "" },
	[2352] = { [2350] = "", [2805] = "", [2353] = "", [2355] = "", [2349] = "", [2356] = "" },
	[2353] = { [2350] = "", [2352] = "", [2354] = "", [2356] = "", [2349] = "", [2355] = "", [2357] = "", [2351] = "" },
	[2354] = { [2350] = "", [2353] = "", [2356] = "", [2851] = "", [2858] = "", [2357] = "", [2351] = "" },
	[2355] = {
		[2805] = "",
		[2359] = "",
		[2808] = "",
		[2205] = "",
		[2353] = "",
		[2356] = "",
		[2807] = "",
		[2358] = "",
		[2352] = "",
	},
	[2356] = { [2358] = "", [2352] = "", [2353] = "", [2355] = "", [2354] = "", [2360] = "", [2359] = "", [2357] = "" },
	[2357] = { [2858] = "", [2360] = "", [2354] = "", [2356] = "", [2851] = "", [2207] = "", [2359] = "", [2353] = "" },
	[2358] = {
		[2355] = "",
		[2206] = "",
		[2203] = "",
		[2359] = "",
		[2204] = "",
		[2205] = "",
		[2356] = "",
		[2807] = "",
		[2808] = "",
	},
	[2359] = {
		[2360] = "",
		[2355] = "",
		[2206] = "",
		[2357] = "",
		[2204] = "",
		[2205] = "",
		[2356] = "",
		[2207] = "",
		[2358] = "",
	},
	[2360] = {
		[2850] = "",
		[2796] = "",
		[2206] = "",
		[2359] = "",
		[2205] = "",
		[2855] = "",
		[2356] = "",
		[2858] = "",
		[2207] = "",
		[2208] = "",
		[2357] = "",
	},
	[2361] = { [2362] = "", [283] = "", [2364] = "", [2363] = "", [288] = "" },
	[2362] = { [2195] = "", [2364] = "", [2191] = "", [2363] = "", [2361] = "" },
	[2363] = { [2362] = "", [288] = "", [2364] = "", [2854] = "", [283] = "", [2366] = "", [2361] = "", [293] = "" },
	[2364] = { [2362] = "", [2195] = "", [2854] = "", [2199] = "", [2191] = "", [2363] = "", [2361] = "", [2366] = "" },
	[2366] = { [2195] = "", [2364] = "", [2363] = "", [2199] = "", [2854] = "" },
	[2367] = { [2375] = "", [2374] = "", [2861] = "Jump", [2200] = "", [2368] = "", [2199] = "" },
	[2368] = { [2376] = "", [2369] = "", [2374] = "", [2201] = "", [2367] = "", [2200] = "", [2375] = "" },
	[2369] = { [2376] = "", [2370] = "", [2201] = "", [2202] = "", [2375] = "", [2368] = "", [2377] = "" },
	[2370] = { [2376] = "", [2369] = "", [2378] = "", [2202] = "", [2371] = "", [921] = "", [2377] = "" },
	[2371] = {
		[2375] = "",
		[2370] = "",
		[2372] = "",
		[2378] = "",
		[2382] = "",
		[2859] = "",
		[2377] = "",
		[922] = "",
		[921] = "",
		[2379] = "",
	},
	[2372] = { [2379] = "", [2380] = "", [2378] = "", [923] = "", [922] = "", [2373] = "", [2371] = "" },
	[2373] = { [924] = "", [2379] = "", [2380] = "", [2372] = "", [923] = "" },
	[2374] = { [2375] = "", [2861] = "Jump", [2382] = "", [2367] = "", [2368] = "", [2381] = "" },
	[2375] = {
		[2383] = "",
		[2382] = "",
		[2368] = "",
		[2381] = "",
		[2376] = "",
		[2369] = "",
		[2374] = "",
		[2367] = "",
		[2371] = "",
	},
	[2376] = { [2375] = "", [2383] = "", [2369] = "", [2370] = "", [2382] = "", [2384] = "", [2368] = "", [2377] = "" },
	[2377] = { [2376] = "", [2370] = "", [2383] = "", [2378] = "", [2369] = "", [2384] = "", [2385] = "", [2371] = "" },
	[2378] = { [2377] = "", [2370] = "", [2372] = "", [2386] = "", [2379] = "", [2384] = "", [2385] = "", [2371] = "" },
	[2379] = { [2386] = "", [2373] = "", [2372] = "", [2378] = "", [2380] = "", [2385] = "", [2371] = "" },
	[2380] = { [2379] = "", [2372] = "", [2386] = "", [2373] = "" },
	[2381] = { [2375] = "", [2875] = "", [2374] = "", [2382] = "", [2861] = "Jump" },
	[2382] = { [2376] = "", [2383] = "", [2374] = "", [2371] = "", [2375] = "", [2860] = "", [2381] = "" },
	[2383] = { [2375] = "", [2876] = "", [2376] = "", [2382] = "", [2384] = "", [2377] = "" },
	[2384] = { [2376] = "", [2383] = "", [2378] = "", [2385] = "", [2377] = "" },
	[2385] = { [2379] = "", [2378] = "", [2384] = "", [2386] = "", [2377] = "" },
	[2386] = { [2379] = "", [2380] = "", [2378] = "", [2385] = "" },
	[2388] = { [2389] = "", [2398] = "", [2397] = "" },
	[2389] = { [2388] = "", [2390] = "", [2397] = "", [2398] = "", [2399] = "" },
	[2390] = { [2391] = "", [2400] = "", [2389] = "", [2398] = "", [2399] = "" },
	[2391] = { [2390] = "", [2400] = "", [2392] = "", [2399] = "", [2401] = "" },
	[2392] = { [2391] = "", [158] = "", [2393] = "", [2980] = "", [2402] = "", [2400] = "", [2401] = "" },
	[2393] = {
		[159] = "",
		[2403] = "",
		[2394] = "",
		[158] = "",
		[2980] = "",
		[2402] = "",
		[153] = "",
		[2392] = "",
		[2401] = "",
	},
	[2394] = { [2404] = "", [158] = "", [2393] = "", [159] = "", [2402] = "", [2403] = "", [2395] = "", [160] = "" },
	[2395] = { [2404] = "", [160] = "", [2396] = "", [2405] = "", [161] = "", [2403] = "", [159] = "", [2394] = "" },
	[2396] = { [2404] = "", [162] = "", [2903] = "", [2405] = "", [161] = "", [2902] = "", [2395] = "", [160] = "" },
	[2397] = { [2388] = "", [2406] = "", [2389] = "", [2407] = "", [2398] = "" },
	[2398] = { [2388] = "", [2408] = "", [2406] = "", [2397] = "", [2389] = "", [2407] = "", [2399] = "", [2390] = "" },
	[2399] = { [2391] = "", [2408] = "", [2400] = "", [2407] = "", [2389] = "", [2398] = "", [2409] = "", [2390] = "" },
	[2400] = { [2391] = "", [2409] = "", [2408] = "", [2392] = "", [2410] = "", [2390] = "", [2399] = "", [2401] = "" },
	[2401] = { [2391] = "", [2411] = "", [2400] = "", [2409] = "", [2410] = "", [2393] = "", [2402] = "", [2392] = "" },
	[2402] = { [2410] = "", [2411] = "", [2393] = "", [2394] = "", [2392] = "", [2403] = "", [2412] = "", [2401] = "" },
	[2403] = { [2404] = "", [2411] = "", [2393] = "", [2395] = "", [2402] = "", [2413] = "", [2412] = "", [2394] = "" },
	[2404] = { [2412] = "", [2414] = "", [2396] = "", [2405] = "", [2413] = "", [2403] = "", [2395] = "", [2394] = "" },
	[2405] = { [2404] = "", [2903] = "", [2396] = "", [2902] = "", [161] = "", [2414] = "", [2395] = "", [2413] = "" },
	[2406] = { [2397] = "", [2398] = "", [2407] = "", [2416] = "", [2415] = "" },
	[2407] = { [2415] = "", [2408] = "", [2416] = "", [2397] = "", [2417] = "", [2398] = "", [2399] = "", [2406] = "" },
	[2408] = { [2416] = "", [2409] = "", [2400] = "", [2418] = "", [2417] = "", [2407] = "", [2399] = "", [2398] = "" },
	[2409] = { [2417] = "", [2408] = "", [2400] = "", [2418] = "", [2410] = "", [2419] = "", [2399] = "", [2401] = "" },
	[2410] = { [2420] = "", [2409] = "", [2400] = "", [2418] = "", [2419] = "", [2402] = "", [2411] = "", [2401] = "" },
	[2411] = { [2420] = "", [2421] = "", [2419] = "", [2402] = "", [2410] = "", [2403] = "", [2412] = "", [2401] = "" },
	[2412] = { [2404] = "", [2411] = "", [2420] = "", [2422] = "", [2402] = "", [2403] = "", [2421] = "", [2413] = "" },
	[2413] = { [2404] = "", [2421] = "", [2414] = "", [2405] = "", [2423] = "", [2422] = "", [2412] = "", [2403] = "" },
	[2414] = { [2404] = "", [2405] = "", [2423] = "", [2422] = "", [2902] = "", [2413] = "" },
	[2415] = { [2406] = "", [2407] = "", [2424] = "", [2425] = "", [2416] = "" },
	[2416] = { [2424] = "", [2408] = "", [2426] = "", [2406] = "", [2417] = "", [2407] = "", [2425] = "", [2415] = "" },
	[2417] = { [2425] = "", [2408] = "", [2409] = "", [2416] = "", [2427] = "", [2407] = "", [2426] = "", [2418] = "" },
	[2418] = { [2417] = "", [2409] = "", [2410] = "", [2428] = "", [2427] = "", [2419] = "", [2426] = "", [2408] = "" },
	[2419] = { [2420] = "", [2409] = "", [2427] = "", [2418] = "", [2410] = "", [2411] = "", [2429] = "", [2428] = "" },
	[2420] = { [2430] = "", [2429] = "", [2410] = "", [2428] = "", [2419] = "", [2421] = "", [2412] = "", [2411] = "" },
	[2421] = { [2430] = "", [2411] = "", [2429] = "", [2420] = "", [2431] = "", [2422] = "", [2412] = "", [2413] = "" },
	[2422] = { [2431] = "", [2421] = "", [2430] = "", [2432] = "", [2423] = "", [2414] = "", [2412] = "", [2413] = "" },
	[2423] = { [2431] = "", [2902] = "", [2432] = "", [2422] = "", [2414] = "", [2413] = "" },
	[2424] = { [2434] = "", [2416] = "", [2433] = "", [2415] = "", [2425] = "" },
	[2425] = { [2433] = "", [2435] = "", [2434] = "", [2416] = "", [2417] = "", [2415] = "", [2426] = "", [2424] = "" },
	[2426] = { [2436] = "", [2418] = "", [2434] = "", [2416] = "", [2417] = "", [2435] = "", [2425] = "", [2427] = "" },
	[2427] = { [2428] = "", [2419] = "", [2437] = "", [2418] = "", [2436] = "", [2435] = "", [2426] = "", [2417] = "" },
	[2428] = { [2420] = "", [2429] = "", [2437] = "", [2418] = "", [2427] = "", [2438] = "", [2436] = "", [2419] = "" },
	[2429] = { [2420] = "", [2439] = "", [2437] = "", [2428] = "", [2419] = "", [2438] = "", [2421] = "", [2430] = "" },
	[2430] = { [2420] = "", [2429] = "", [2438] = "", [2431] = "", [2440] = "", [2422] = "", [2421] = "", [2439] = "" },
	[2431] = { [2430] = "", [2440] = "", [2439] = "", [2421] = "", [2423] = "", [2422] = "", [2441] = "", [2432] = "" },
	[2432] = { [2431] = "", [2440] = "", [2902] = "", [2423] = "", [2422] = "", [2441] = "" },
	[2433] = { [2434] = "", [2443] = "", [2442] = "", [2425] = "", [2424] = "" },
	[2434] = { [2442] = "", [2426] = "", [2443] = "", [2444] = "", [2433] = "", [2424] = "", [2425] = "", [2435] = "" },
	[2435] = { [2445] = "", [2443] = "", [2434] = "", [2427] = "", [2436] = "", [2444] = "", [2425] = "", [2426] = "" },
	[2436] = { [2445] = "", [2444] = "", [2437] = "", [2446] = "", [2427] = "", [2435] = "", [2426] = "", [2428] = "" },
	[2437] = { [2445] = "", [2429] = "", [2447] = "", [2428] = "", [2436] = "", [2438] = "", [2427] = "", [2446] = "" },
	[2438] = { [2430] = "", [2429] = "", [2437] = "", [2428] = "", [2448] = "", [2446] = "", [2439] = "", [2447] = "" },
	[2439] = { [2430] = "", [2429] = "", [2447] = "", [2431] = "", [2448] = "", [2438] = "", [2449] = "", [2440] = "" },
	[2440] = { [2430] = "", [2449] = "", [2448] = "", [2439] = "", [2450] = "", [2431] = "", [2441] = "", [2432] = "" },
	[2441] = { [2431] = "", [2440] = "", [2450] = "", [2449] = "", [2432] = "" },
	[2442] = { [2443] = "", [2433] = "", [2452] = "", [2434] = "", [2451] = "" },
	[2443] = { [2442] = "", [2435] = "", [2434] = "", [2444] = "", [2433] = "", [2452] = "", [2453] = "", [2451] = "" },
	[2444] = { [2445] = "", [2452] = "", [2443] = "", [2454] = "", [2436] = "", [2435] = "", [2453] = "", [2434] = "" },
	[2445] = { [2453] = "", [2437] = "", [2444] = "", [2446] = "", [2436] = "", [2435] = "", [2454] = "", [2455] = "" },
	[2446] = { [2445] = "", [2454] = "", [2437] = "", [2447] = "", [2436] = "", [2438] = "", [2456] = "", [2455] = "" },
	[2447] = { [2457] = "", [2439] = "", [2437] = "", [2446] = "", [2448] = "", [2438] = "", [2456] = "", [2455] = "" },
	[2448] = { [2458] = "", [2439] = "", [2447] = "", [2457] = "", [2440] = "", [2438] = "", [2456] = "", [2449] = "" },
	[2449] = { [2457] = "", [2440] = "", [2450] = "", [2458] = "", [2448] = "", [2459] = "", [2441] = "", [2439] = "" },
	[2450] = { [2837] = "", [2440] = "", [2459] = "", [2839] = "", [2458] = "", [2441] = "", [2449] = "" },
	[2451] = { [2461] = "", [2443] = "", [2442] = "", [2452] = "", [2460] = "" },
	[2452] = { [2462] = "", [2460] = "", [2443] = "", [2444] = "", [2461] = "", [2442] = "", [2453] = "", [2451] = "" },
	[2453] = { [2462] = "", [2461] = "", [2443] = "", [2445] = "", [2444] = "", [2452] = "", [2454] = "", [2463] = "" },
	[2454] = { [2445] = "", [2462] = "", [2444] = "", [2446] = "", [2464] = "", [2455] = "", [2453] = "", [2463] = "" },
	[2455] = { [2445] = "", [2464] = "", [2447] = "", [2446] = "", [2465] = "", [2456] = "", [2454] = "", [2463] = "" },
	[2456] = { [2457] = "", [2466] = "", [2447] = "", [2446] = "", [2465] = "", [2448] = "", [2464] = "", [2455] = "" },
	[2457] = { [2465] = "", [2466] = "", [2447] = "", [2458] = "", [2448] = "", [2449] = "", [2456] = "", [2467] = "" },
	[2458] = { [2468] = "", [2449] = "", [2466] = "", [2457] = "", [2448] = "", [2450] = "", [2459] = "", [2467] = "" },
	[2459] = { [2468] = "", [2449] = "", [2839] = "", [2458] = "", [2450] = "", [2837] = "", [2836] = "", [2467] = "" },
	[2460] = { [103] = "", [2452] = "", [2461] = "", [2451] = "" },
	[2461] = { [2462] = "", [103] = "", [104] = "", [2460] = "", [2452] = "", [2453] = "", [2451] = "" },
	[2462] = { [2454] = "", [103] = "", [2461] = "", [104] = "", [105] = "", [2452] = "", [2453] = "", [2463] = "" },
	[2463] = { [2462] = "", [106] = "", [104] = "", [2454] = "", [105] = "", [2464] = "", [2453] = "", [2455] = "" },
	[2464] = { [2456] = "", [106] = "", [105] = "", [107] = "", [2465] = "", [2463] = "", [2454] = "", [2455] = "" },
	[2465] = { [108] = "", [2466] = "", [107] = "", [2457] = "", [106] = "", [2464] = "", [2456] = "", [2455] = "" },
	[2466] = { [109] = "", [2467] = "", [107] = "", [2457] = "", [2465] = "", [2458] = "", [2456] = "", [108] = "" },
	[2467] = { [2468] = "", [2466] = "", [110] = "", [2457] = "", [2459] = "", [2458] = "", [109] = "", [108] = "" },
	[2468] = { [2837] = "", [2836] = "", [110] = "", [2458] = "", [2459] = "", [109] = "", [2467] = "" },
	[2470] = { [2471] = "", [2330] = "", [2331] = "", [2329] = "", [2476] = "", [2475] = "", [2477] = "" },
	[2471] = { [2330] = "", [2329] = "", [2331] = "", [2332] = "", [2476] = "", [2478] = "", [2477] = "", [2470] = "" },
	[2473] = { [2333] = "", [2480] = "", [2331] = "", [2332] = "", [2479] = "", [2474] = "" },
	[2474] = { [2333] = "", [2480] = "", [2473] = "", [2332] = "", [2479] = "", [2734] = "" },
	[2475] = { [923] = "", [2379] = "", [2481] = "", [2372] = "", [2476] = "", [2373] = "", [2482] = "", [2470] = "" },
	[2476] = { [2471] = "", [2483] = "", [2481] = "", [2477] = "", [2475] = "", [2482] = "", [2470] = "" },
	[2477] = { [2471] = "", [2482] = "", [2483] = "", [2484] = "", [2476] = "", [2478] = "", [2470] = "" },
	[2478] = { [2484] = "", [2483] = "", [2471] = "", [2479] = "", [2485] = "", [2477] = "" },
	[2479] = { [2484] = "", [2480] = "", [2473] = "", [2474] = "", [2486] = "", [2485] = "", [2478] = "" },
	[2480] = { [2740] = "", [2473] = "", [2734] = "", [2479] = "", [2485] = "", [2486] = "", [2474] = "" },
	[2481] = { [2373] = "", [2379] = "", [2372] = "", [2476] = "", [2488] = "", [2475] = "", [2482] = "", [2487] = "" },
	[2482] = { [2489] = "", [2487] = "", [2481] = "", [2477] = "", [2475] = "", [2488] = "", [2476] = "", [2483] = "" },
	[2483] = { [2489] = "", [2488] = "", [2478] = "", [2490] = "", [2476] = "", [2484] = "", [2482] = "", [2477] = "" },
	[2484] = { [2489] = "", [2483] = "", [2491] = "", [2490] = "", [2479] = "", [2485] = "", [2478] = "", [2477] = "" },
	[2485] = { [2484] = "", [2480] = "", [2490] = "", [2479] = "", [2491] = "", [2486] = "", [2478] = "" },
	[2486] = { [2740] = "", [2480] = "", [2733] = "", [2479] = "", [2485] = "", [2491] = "" },
	[2487] = {
		[2481] = "",
		[2385] = "",
		[648] = "",
		[2379] = "",
		[658] = "",
		[2488] = "",
		[3637] = "",
		[2482] = "",
		[3641] = "",
	},
	[2488] = {
		[2489] = "",
		[3637] = "",
		[3663] = "",
		[3641] = "",
		[3640] = "",
		[2481] = "",
		[3639] = "",
		[2483] = "",
		[2482] = "",
		[2487] = "",
	},
	[2489] = {
		[2484] = "",
		[3637] = "",
		[3641] = "",
		[3640] = "",
		[2490] = "",
		[3639] = "",
		[2488] = "",
		[2482] = "",
		[2483] = "",
	},
	[2490] = { [2489] = "", [2484] = "", [3639] = "", [2485] = "", [2491] = "", [2483] = "" },
	[2491] = { [2490] = "", [3639] = "", [2485] = "", [2486] = "", [2484] = "" },
	[2493] = { [2494] = "", [2502] = "", [2503] = "" },
	[2494] = { [2493] = "", [2502] = "", [2503] = "", [2504] = "", [2495] = "" },
	[2495] = { [2503] = "", [2496] = "", [2504] = "", [2505] = "", [2494] = "" },
	[2496] = { [2497] = "", [2506] = "", [2495] = "", [2505] = "", [2504] = "" },
	[2497] = { [2498] = "", [2496] = "", [2506] = "", [2505] = "", [2507] = "" },
	[2498] = { [2497] = "", [2499] = "", [2507] = "", [2506] = "", [2508] = "" },
	[2499] = { [2498] = "", [2507] = "", [2509] = "", [2500] = "", [2508] = "" },
	[2500] = { [2499] = "", [2509] = "", [2501] = "", [2510] = "", [2508] = "" },
	[2501] = { [2509] = "", [2510] = "", [2500] = "" },
	[2502] = { [2493] = "", [2494] = "", [2503] = "", [2511] = "", [2512] = "" },
	[2503] = { [2511] = "", [2493] = "", [2502] = "", [2495] = "", [2504] = "", [2494] = "", [2513] = "", [2512] = "" },
	[2504] = { [2512] = "", [2503] = "", [2494] = "", [2505] = "", [2496] = "", [2495] = "", [2513] = "", [2514] = "" },
	[2505] = { [2495] = "", [2497] = "", [2506] = "", [2515] = "", [2496] = "", [2504] = "", [2513] = "", [2514] = "" },
	[2506] = { [2507] = "", [2497] = "", [2498] = "", [2515] = "", [2496] = "", [2516] = "", [2505] = "", [2514] = "" },
	[2507] = { [2515] = "", [2497] = "", [2499] = "", [2498] = "", [2516] = "", [2517] = "", [2506] = "", [2508] = "" },
	[2508] = { [2516] = "", [2507] = "", [2499] = "", [2498] = "", [2517] = "", [2518] = "", [2509] = "", [2500] = "" },
	[2509] = { [2510] = "", [2501] = "", [2499] = "", [2519] = "", [2517] = "", [2518] = "", [2508] = "", [2500] = "" },
	[2510] = { [2501] = "", [2509] = "", [2518] = "", [2519] = "", [2500] = "" },
	[2511] = { [2520] = "", [2503] = "", [2521] = "", [2502] = "", [2512] = "" },
	[2512] = { [2520] = "", [2504] = "", [2502] = "", [2521] = "", [2522] = "", [2511] = "", [2513] = "", [2503] = "" },
	[2513] = { [2521] = "", [2503] = "", [2523] = "", [2514] = "", [2522] = "", [2504] = "", [2505] = "", [2512] = "" },
	[2514] = { [2522] = "", [2506] = "", [2524] = "", [2515] = "", [2523] = "", [2504] = "", [2513] = "", [2505] = "" },
	[2515] = { [2523] = "", [2507] = "", [2524] = "", [2516] = "", [2506] = "", [2525] = "", [2505] = "", [2514] = "" },
	[2516] = { [2526] = "", [2507] = "", [2524] = "", [2515] = "", [2506] = "", [2525] = "", [2517] = "", [2508] = "" },
	[2517] = { [2525] = "", [2527] = "", [2518] = "", [2509] = "", [2516] = "", [2526] = "", [2507] = "", [2508] = "" },
	[2518] = { [2528] = "", [2510] = "", [2527] = "", [2509] = "", [2517] = "", [2526] = "", [2519] = "", [2508] = "" },
	[2519] = { [2510] = "", [2509] = "", [2527] = "", [2528] = "", [2518] = "" },
	[2520] = { [2530] = "", [2529] = "", [2521] = "", [2511] = "", [2512] = "" },
	[2521] = { [2529] = "", [2530] = "", [2520] = "", [2531] = "", [2522] = "", [2511] = "", [2513] = "", [2512] = "" },
	[2522] = { [2530] = "", [2514] = "", [2531] = "", [2532] = "", [2523] = "", [2521] = "", [2513] = "", [2512] = "" },
	[2523] = { [2531] = "", [2515] = "", [2524] = "", [2532] = "", [2522] = "", [2533] = "", [2513] = "", [2514] = "" },
	[2524] = { [2532] = "", [2516] = "", [2523] = "", [2515] = "", [2533] = "", [2525] = "", [2534] = "", [2514] = "" },
	[2525] = { [2533] = "", [2517] = "", [2524] = "", [2515] = "", [2516] = "", [2526] = "", [2534] = "", [2535] = "" },
	[2526] = { [2517] = "", [2518] = "", [2527] = "", [2536] = "", [2516] = "", [2525] = "", [2534] = "", [2535] = "" },
	[2527] = { [2526] = "", [2537] = "", [2518] = "", [2519] = "", [2517] = "", [2536] = "", [2528] = "", [2535] = "" },
	[2528] = { [2527] = "", [2518] = "", [2519] = "", [2537] = "", [2536] = "", [3297] = "Jump1", [3265] = "Jump1" },
	[2529] = { [2520] = "", [2539] = "", [2521] = "", [2530] = "", [2538] = "" },
	[2530] = { [2520] = "", [2522] = "", [2539] = "", [2540] = "", [2529] = "", [2521] = "", [2531] = "", [2538] = "" },
	[2531] = { [2539] = "", [2523] = "", [2540] = "", [2532] = "", [2522] = "", [2521] = "", [2541] = "", [2530] = "" },
	[2532] = { [2542] = "", [2540] = "", [2531] = "", [2524] = "", [2522] = "", [2533] = "", [2523] = "", [2541] = "" },
	[2533] = { [2542] = "", [2541] = "", [2524] = "", [2532] = "", [2523] = "", [2543] = "", [2534] = "", [2525] = "" },
	[2534] = { [2542] = "", [2526] = "", [2524] = "", [2525] = "", [2533] = "", [2543] = "", [2544] = "", [2535] = "" },
	[2535] = { [2543] = "", [2536] = "", [2527] = "", [2545] = "", [2544] = "", [2526] = "", [2534] = "", [2525] = "" },
	[2536] = { [2546] = "", [2528] = "", [2527] = "", [2545] = "", [2537] = "", [2526] = "", [2544] = "", [2535] = "" },
	[2537] = { [2528] = "", [2545] = "", [3297] = "Jump", [2536] = "", [2527] = "", [2546] = "" },
	[2538] = { [2539] = "", [2529] = "", [2530] = "", [2547] = "", [2548] = "" },
	[2539] = { [2547] = "", [2531] = "", [2530] = "", [2549] = "", [2548] = "", [2540] = "", [2529] = "", [2538] = "" },
	[2540] = { [2550] = "", [2532] = "", [2531] = "", [2549] = "", [2548] = "", [2541] = "", [2530] = "", [2539] = "" },
	[2541] = { [2542] = "", [2549] = "", [2531] = "", [2532] = "", [2533] = "", [2551] = "", [2550] = "", [2540] = "" },
	[2542] = { [2551] = "", [2550] = "", [2541] = "", [2532] = "", [2533] = "", [2543] = "", [2534] = "", [2552] = "" },
	[2543] = { [2542] = "", [2551] = "", [2552] = "", [2553] = "", [2533] = "", [2544] = "", [2534] = "", [2535] = "" },
	[2544] = { [2553] = "", [2552] = "", [2536] = "", [2545] = "", [2554] = "", [2543] = "", [2534] = "", [2535] = "" },
	[2545] = { [2553] = "", [2554] = "", [2546] = "", [2555] = "", [2537] = "", [2536] = "", [2544] = "", [2535] = "" },
	[2546] = { [151] = "", [152] = "", [2545] = "", [2537] = "", [2536] = "", [2554] = "", [2555] = "" },
	[2547] = { [2548] = "", [2539] = "", [2538] = "" },
	[2548] = { [2539] = "", [2549] = "", [2547] = "", [2540] = "", [2538] = "" },
	[2549] = { [2539] = "", [2548] = "", [2541] = "", [2550] = "", [2540] = "" },
	[2550] = { [2551] = "", [2541] = "", [2549] = "", [2542] = "", [2540] = "" },
	[2551] = {
		[2552] = "",
		[2977] = "Jump",
		[2550] = "",
		[153] = "",
		[148] = "",
		[2543] = "",
		[2542] = "",
		[2541] = "",
	},
	[2552] = { [2551] = "", [153] = "", [2542] = "", [148] = "", [149] = "", [2543] = "", [2544] = "", [2553] = "" },
	[2553] = { [2552] = "", [2545] = "", [2543] = "", [2544] = "", [149] = "", [153] = "", [148] = "", [2554] = "" },
	[2554] = { [2553] = "", [2545] = "", [149] = "", [2555] = "", [2544] = "", [2546] = "" },
	[2555] = { [152] = "", [2545] = "", [151] = "", [2554] = "", [157] = "", [2546] = "" },
	[2556] = { [2564] = "", [2557] = "", [3090] = "", [3082] = "", [2565] = "" },
	[2557] = { [2566] = "", [2556] = "", [2558] = "", [3082] = "", [3080] = "", [2564] = "", [2565] = "" },
	[2558] = { [2566] = "", [3082] = "", [2557] = "", [2567] = "", [3081] = "", [3080] = "", [2559] = "", [2565] = "" },
	[2559] = { [2566] = "", [3081] = "", [2558] = "", [2567] = "", [2568] = "", [3080] = "", [3007] = "", [2560] = "" },
	[2560] = { [2561] = "", [3080] = "", [2567] = "", [2569] = "", [3007] = "", [2559] = "", [2568] = "" },
	[2561] = { [3010] = "", [2568] = "", [2560] = "", [2570] = "", [2569] = "", [2562] = "" },
	[2562] = { [2561] = "", [3029] = "", [2563] = "", [2569] = "", [2570] = "", [2571] = "", [3010] = "" },
	[2563] = { [3010] = "", [3029] = "", [2562] = "", [2570] = "", [2571] = "" },
	[2564] = { [2573] = "", [2556] = "", [2572] = "", [3090] = "", [2557] = "", [2565] = "" },
	[2565] = { [2573] = "", [2556] = "", [2557] = "", [2572] = "", [2558] = "", [2574] = "", [2566] = "", [2564] = "" },
	[2566] = { [2573] = "", [2574] = "", [2558] = "", [2567] = "", [2557] = "", [2575] = "", [2559] = "", [2565] = "" },
	[2567] = { [2566] = "", [2574] = "", [2558] = "", [2560] = "", [2568] = "", [2576] = "", [2559] = "", [2575] = "" },
	[2568] = { [2576] = "", [2561] = "", [2575] = "", [2567] = "", [2560] = "", [2577] = "", [2559] = "", [2569] = "" },
	[2569] = { [2561] = "", [2576] = "", [2562] = "", [2570] = "", [2560] = "", [2577] = "", [2578] = "", [2568] = "" },
	[2570] = { [2561] = "", [2571] = "", [2563] = "", [2579] = "", [2569] = "", [2577] = "", [2578] = "", [2562] = "" },
	[2571] = { [2563] = "", [2562] = "", [2570] = "", [2579] = "", [2578] = "" },
	[2572] = { [2573] = "", [2581] = "", [2580] = "", [3090] = "", [3091] = "", [2564] = "", [2565] = "" },
	[2573] = { [2564] = "", [2581] = "", [2572] = "", [2580] = "", [2566] = "", [2582] = "", [2574] = "", [2565] = "" },
	[2574] = { [2573] = "", [2582] = "", [2575] = "", [2567] = "", [2581] = "", [2583] = "", [2566] = "", [2565] = "" },
	[2575] = { [2566] = "", [2583] = "", [2582] = "", [2567] = "", [2568] = "", [2574] = "", [2576] = "", [2584] = "" },
	[2576] = { [2569] = "", [2583] = "", [2575] = "", [2567] = "", [2568] = "", [2577] = "", [2585] = "", [2584] = "" },
	[2577] = { [2576] = "", [2585] = "", [2569] = "", [2586] = "", [2568] = "", [2570] = "", [2578] = "", [2584] = "" },
	[2578] = { [2585] = "", [2571] = "", [2587] = "", [2579] = "", [2569] = "", [2577] = "", [2586] = "", [2570] = "" },
	[2579] = { [2587] = "", [2586] = "", [2570] = "", [2578] = "", [2571] = "" },
	[2580] = { [2573] = "", [2581] = "", [2572] = "", [2588] = "", [3092] = "", [3091] = "", [2589] = "" },
	[2581] = { [2573] = "", [2582] = "", [2580] = "", [2588] = "", [2574] = "", [2590] = "", [2589] = "", [2572] = "" },
	[2582] = { [2573] = "", [2581] = "", [2575] = "", [2589] = "", [2591] = "", [2590] = "", [2583] = "", [2574] = "" },
	[2583] = { [2592] = "", [2582] = "", [2575] = "", [2574] = "", [2576] = "", [2590] = "", [2591] = "", [2584] = "" },
	[2584] = { [2592] = "", [2583] = "", [2575] = "", [2591] = "", [2585] = "", [2577] = "", [2593] = "", [2576] = "" },
	[2585] = { [2576] = "", [2592] = "", [2578] = "", [2594] = "", [2593] = "", [2577] = "", [2586] = "", [2584] = "" },
	[2586] = { [2593] = "", [2595] = "", [2587] = "", [2579] = "", [2594] = "", [2577] = "", [2578] = "", [2585] = "" },
	[2587] = { [2595] = "", [2594] = "", [2586] = "", [2578] = "", [2579] = "" },
	[2588] = { [2581] = "", [2589] = "", [3092] = "", [2597] = "", [3091] = "", [2596] = "", [2580] = "" },
	[2589] = { [2596] = "", [2581] = "", [2580] = "", [2588] = "", [2597] = "", [2590] = "", [2582] = "", [2598] = "" },
	[2590] = { [2591] = "", [2582] = "", [2589] = "", [2583] = "", [2597] = "", [2599] = "", [2598] = "", [2581] = "" },
	[2591] = { [2592] = "", [2583] = "", [2598] = "", [2582] = "", [2600] = "", [2590] = "", [2599] = "", [2584] = "" },
	[2592] = { [2600] = "", [2591] = "", [2585] = "", [2601] = "", [2593] = "", [2599] = "", [2583] = "", [2584] = "" },
	[2593] = { [2592] = "", [2600] = "", [2602] = "", [2601] = "", [2585] = "", [2594] = "", [2586] = "", [2584] = "" },
	[2594] = { [2585] = "", [2595] = "", [2602] = "", [2587] = "", [2593] = "", [2603] = "", [2586] = "", [2601] = "" },
	[2595] = { [2587] = "", [2603] = "", [2602] = "", [2586] = "", [2594] = "" },
	[2596] = { [2604] = "", [2589] = "", [2588] = "", [2597] = "", [3092] = "", [2605] = "" },
	[2597] = { [2604] = "", [2598] = "", [2589] = "", [2588] = "", [2596] = "", [2590] = "", [2606] = "", [2605] = "" },
	[2598] = { [2605] = "", [2591] = "", [2606] = "", [2589] = "", [2597] = "", [2590] = "", [2599] = "", [2607] = "" },
	[2599] = { [2592] = "", [2598] = "", [2606] = "", [2608] = "", [2600] = "", [2590] = "", [2591] = "", [2607] = "" },
	[2600] = { [2592] = "", [2591] = "", [2607] = "", [2609] = "", [2593] = "", [2599] = "", [2601] = "", [2608] = "" },
	[2601] = { [2592] = "", [2600] = "", [2602] = "", [2609] = "", [2593] = "", [2594] = "", [2610] = "", [2608] = "" },
	[2602] = { [2611] = "", [2610] = "", [2609] = "", [2595] = "", [2593] = "", [2603] = "", [2594] = "", [2601] = "" },
	[2603] = { [2611] = "", [2595] = "", [2602] = "", [2594] = "", [2610] = "" },
	[2604] = { [3093] = "", [2597] = "", [2596] = "", [2613] = "", [2612] = "", [2605] = "" },
	[2605] = { [2604] = "", [2598] = "", [2606] = "", [2597] = "", [2596] = "", [2614] = "", [2612] = "", [2613] = "" },
	[2606] = { [2613] = "", [2598] = "", [2599] = "", [2615] = "", [2597] = "", [2614] = "", [2607] = "", [2605] = "" },
	[2607] = { [2614] = "", [2598] = "", [2606] = "", [2600] = "", [2615] = "", [2599] = "", [2616] = "", [2608] = "" },
	[2608] = { [2609] = "", [2600] = "", [2615] = "", [2601] = "", [2617] = "", [2599] = "", [2616] = "", [2607] = "" },
	[2609] = { [2608] = "", [2600] = "", [2618] = "", [2602] = "", [2610] = "", [2617] = "", [2616] = "", [2601] = "" },
	[2610] = { [2609] = "", [2617] = "", [2602] = "", [2603] = "", [2619] = "", [2611] = "", [2618] = "", [2601] = "" },
	[2611] = { [2610] = "", [2602] = "", [2619] = "", [2618] = "", [2603] = "" },
	[2612] = { [2604] = "", [3094] = "", [2605] = "", [3093] = "", [2613] = "" },
	[2613] = { [2604] = "", [2606] = "", [2614] = "", [2612] = "", [2605] = "" },
	[2614] = { [2615] = "", [2606] = "", [2607] = "", [2613] = "", [2605] = "" },
	[2615] = { [2606] = "", [2608] = "", [2614] = "", [2616] = "", [2607] = "" },
	[2616] = { [2609] = "", [2615] = "", [2617] = "", [2608] = "", [2607] = "" },
	[2617] = { [2609] = "", [2610] = "", [2618] = "", [2616] = "", [2608] = "" },
	[2618] = { [2609] = "", [2610] = "", [2619] = "", [2611] = "", [2617] = "" },
	[2619] = { [2611] = "", [2610] = "", [2618] = "" },
	[2620] = { [2636] = "", [2635] = "", [2621] = "" },
	[2621] = { [2622] = "", [2636] = "", [2637] = "", [2635] = "", [2620] = "" },
	[2622] = { [2638] = "", [2621] = "", [2636] = "", [2623] = "", [2637] = "" },
	[2623] = { [2638] = "", [2639] = "", [2624] = "", [2622] = "", [2637] = "" },
	[2624] = { [2638] = "", [2625] = "", [2623] = "", [2639] = "", [2640] = "" },
	[2625] = { [2626] = "", [2639] = "", [2640] = "", [2624] = "", [2641] = "" },
	[2626] = { [2625] = "", [2627] = "", [2640] = "", [2642] = "", [2641] = "" },
	[2627] = { [2626] = "", [2642] = "", [2628] = "", [2643] = "", [2641] = "" },
	[2628] = { [2629] = "", [2644] = "", [2643] = "", [2642] = "", [2627] = "" },
	[2629] = { [2645] = "", [2630] = "", [2644] = "", [2628] = "", [2643] = "" },
	[2630] = { [2645] = "", [2629] = "", [2644] = "", [2646] = "", [2631] = "" },
	[2631] = { [2645] = "", [2630] = "", [2647] = "", [2632] = "", [2646] = "" },
	[2632] = { [2648] = "", [2646] = "", [2647] = "", [2633] = "", [2631] = "" },
	[2633] = { [2649] = "", [2648] = "", [2632] = "", [2647] = "" },
	[2635] = { [2650] = "", [2636] = "", [2621] = "", [2651] = "", [2620] = "" },
	[2636] = { [2652] = "", [2622] = "", [2650] = "", [2621] = "", [2637] = "", [2651] = "", [2635] = "", [2620] = "" },
	[2637] = { [2652] = "", [2622] = "", [2636] = "", [2621] = "", [2623] = "", [2653] = "", [2638] = "", [2651] = "" },
	[2638] = { [2652] = "", [2622] = "", [2624] = "", [2623] = "", [2639] = "", [2653] = "", [2654] = "", [2637] = "" },
	[2639] = { [2653] = "", [2638] = "", [2625] = "", [2623] = "", [2655] = "", [2654] = "", [2640] = "", [2624] = "" },
	[2640] = { [2656] = "", [2655] = "", [2625] = "", [2626] = "", [2639] = "", [2654] = "", [2624] = "", [2641] = "" },
	[2641] = { [2655] = "", [2626] = "", [2625] = "", [2627] = "", [2656] = "", [2640] = "", [2657] = "", [2642] = "" },
	[2642] = { [2656] = "", [2657] = "", [2628] = "", [2658] = "", [2627] = "", [2643] = "", [2626] = "", [2641] = "" },
	[2643] = { [2629] = "", [2657] = "", [2642] = "", [2659] = "", [2627] = "", [2658] = "", [2644] = "", [2628] = "" },
	[2644] = { [2658] = "", [2645] = "", [2629] = "", [2630] = "", [2660] = "", [2643] = "", [2659] = "", [2628] = "" },
	[2645] = { [2659] = "", [2631] = "", [2629] = "", [2630] = "", [2660] = "", [2661] = "", [2644] = "", [2646] = "" },
	[2646] = { [2662] = "", [2645] = "", [2630] = "", [2647] = "", [2660] = "", [2661] = "", [2632] = "", [2631] = "" },
	[2647] = { [2661] = "", [2662] = "", [2633] = "", [2648] = "", [2646] = "", [2663] = "", [2632] = "", [2631] = "" },
	[2648] = { [2664] = "", [2662] = "", [2649] = "", [2647] = "", [2663] = "", [2633] = "", [2632] = "" },
	[2649] = { [2807] = "", [2664] = "", [2648] = "", [2663] = "", [2633] = "", [2806] = "" },
	[2650] = { [2666] = "", [2665] = "", [2636] = "", [2635] = "", [2651] = "" },
	[2651] = { [2652] = "", [2650] = "", [2666] = "", [2636] = "", [2665] = "", [2667] = "", [2635] = "", [2637] = "" },
	[2652] = { [2666] = "", [2667] = "", [2638] = "", [2636] = "", [2668] = "", [2653] = "", [2651] = "", [2637] = "" },
	[2653] = { [2652] = "", [2668] = "", [2667] = "", [2669] = "", [2639] = "", [2654] = "", [2638] = "", [2637] = "" },
	[2654] = { [2668] = "", [2669] = "", [2640] = "", [2638] = "", [2639] = "", [2653] = "", [2655] = "", [2670] = "" },
	[2655] = { [2641] = "", [2669] = "", [2656] = "", [2671] = "", [2639] = "", [2654] = "", [2640] = "", [2670] = "" },
	[2656] = { [2670] = "", [2655] = "", [2642] = "", [2671] = "", [2672] = "", [2640] = "", [2657] = "", [2641] = "" },
	[2657] = { [2673] = "", [2643] = "", [2642] = "", [2671] = "", [2656] = "", [2658] = "", [2672] = "", [2641] = "" },
	[2658] = { [2673] = "", [2657] = "", [2642] = "", [2674] = "", [2644] = "", [2643] = "", [2659] = "", [2672] = "" },
	[2659] = { [2673] = "", [2645] = "", [2643] = "", [2674] = "", [2644] = "", [2658] = "", [2660] = "", [2675] = "" },
	[2660] = { [2674] = "", [2645] = "", [2659] = "", [2676] = "", [2644] = "", [2661] = "", [2646] = "", [2675] = "" },
	[2661] = { [2675] = "", [2645] = "", [2677] = "", [2676] = "", [2660] = "", [2647] = "", [2662] = "", [2646] = "" },
	[2662] = { [2676] = "", [2648] = "", [2677] = "", [2647] = "", [2678] = "", [2661] = "", [2663] = "", [2646] = "" },
	[2663] = { [2677] = "", [2662] = "", [2649] = "", [2647] = "", [2679] = "", [2664] = "", [2648] = "", [2678] = "" },
	[2664] = { [2808] = "", [2806] = "", [2649] = "", [2648] = "", [2679] = "", [2663] = "", [2807] = "", [2678] = "" },
	[2665] = { [2650] = "", [2666] = "", [2681] = "", [2651] = "", [2680] = "" },
	[2666] = { [2652] = "", [2650] = "", [2680] = "", [2665] = "", [2681] = "", [2667] = "", [2682] = "", [2651] = "" },
	[2667] = { [2652] = "", [2668] = "", [2683] = "", [2666] = "", [2681] = "", [2653] = "", [2682] = "", [2651] = "" },
	[2668] = { [2652] = "", [2667] = "", [2684] = "", [2683] = "", [2654] = "", [2653] = "", [2682] = "", [2669] = "" },
	[2669] = { [2655] = "", [2668] = "", [2684] = "", [2683] = "", [2685] = "", [2654] = "", [2653] = "", [2670] = "" },
	[2670] = { [2686] = "", [2655] = "", [2684] = "", [2671] = "", [2656] = "", [2654] = "", [2685] = "", [2669] = "" },
	[2671] = { [2685] = "", [2686] = "", [2657] = "", [2687] = "", [2656] = "", [2672] = "", [2655] = "", [2670] = "" },
	[2672] = { [2688] = "", [2657] = "", [2686] = "", [2671] = "", [2656] = "", [2673] = "", [2658] = "", [2687] = "" },
	[2673] = { [2688] = "", [2657] = "", [2659] = "", [2674] = "", [2687] = "", [2658] = "", [2689] = "", [2672] = "" },
	[2674] = { [2688] = "", [2658] = "", [2659] = "", [2690] = "", [2660] = "", [2673] = "", [2689] = "", [2675] = "" },
	[2675] = { [2689] = "", [2691] = "", [2659] = "", [2674] = "", [2660] = "", [2661] = "", [2676] = "", [2690] = "" },
	[2676] = { [2690] = "", [2662] = "", [2691] = "", [2692] = "", [2660] = "", [2661] = "", [2677] = "", [2675] = "" },
	[2677] = { [2663] = "", [2662] = "", [2691] = "", [2676] = "", [2693] = "", [2661] = "", [2692] = "", [2678] = "" },
	[2678] = { [2692] = "", [2662] = "", [2677] = "", [2664] = "", [2679] = "", [2663] = "", [2694] = "", [2693] = "" },
	[2679] = { [2808] = "", [2694] = "", [2664] = "", [2693] = "", [2663] = "", [2807] = "", [2678] = "" },
	[2680] = { [2695] = "", [2696] = "", [2666] = "", [2665] = "", [2681] = "" },
	[2681] = { [2697] = "", [2667] = "", [2696] = "", [2666] = "", [2665] = "", [2695] = "", [2682] = "", [2680] = "" },
	[2682] = { [2697] = "", [2667] = "", [2696] = "", [2666] = "", [2681] = "", [2668] = "", [2698] = "", [2683] = "" },
	[2683] = { [2699] = "", [2668] = "", [2684] = "", [2697] = "", [2669] = "", [2698] = "", [2682] = "", [2667] = "" },
	[2684] = { [2699] = "", [2669] = "", [2698] = "", [2683] = "", [2668] = "", [2685] = "", [2700] = "", [2670] = "" },
	[2685] = { [2699] = "", [2669] = "", [2684] = "", [2671] = "", [2701] = "", [2686] = "", [2700] = "", [2670] = "" },
	[2686] = { [2701] = "", [2685] = "", [2672] = "", [2671] = "", [2687] = "", [2702] = "", [2700] = "", [2670] = "" },
	[2687] = { [2688] = "", [2686] = "", [2703] = "", [2671] = "", [2701] = "", [2702] = "", [2673] = "", [2672] = "" },
	[2688] = { [2702] = "", [2704] = "", [2703] = "", [2674] = "", [2689] = "", [2673] = "", [2687] = "", [2672] = "" },
	[2689] = { [2688] = "", [2675] = "", [2703] = "", [2674] = "", [2673] = "", [2704] = "", [2705] = "", [2690] = "" },
	[2690] = { [2706] = "", [2704] = "", [2691] = "", [2674] = "", [2676] = "", [2689] = "", [2705] = "", [2675] = "" },
	[2691] = { [2706] = "", [2690] = "", [2677] = "", [2676] = "", [2707] = "", [2692] = "", [2705] = "", [2675] = "" },
	[2692] = { [2706] = "", [2678] = "", [2677] = "", [2676] = "", [2708] = "", [2691] = "", [2707] = "", [2693] = "" },
	[2693] = { [2707] = "", [2694] = "", [2677] = "", [2709] = "", [2679] = "", [2692] = "", [2708] = "", [2678] = "" },
	[2694] = { [2708] = "", [2709] = "", [2679] = "", [2693] = "", [2678] = "" },
	[2695] = { [2696] = "", [2711] = "", [2681] = "", [2710] = "", [2680] = "" },
	[2696] = { [2695] = "", [2712] = "", [2710] = "", [2711] = "", [2681] = "", [2697] = "", [2682] = "", [2680] = "" },
	[2697] = { [2711] = "", [2712] = "", [2696] = "", [2683] = "", [2681] = "", [2713] = "", [2682] = "", [2698] = "" },
	[2698] = { [2697] = "", [2712] = "", [2684] = "", [2683] = "", [2713] = "", [2714] = "", [2682] = "", [2699] = "" },
	[2699] = { [2714] = "", [2685] = "", [2684] = "", [2683] = "", [2713] = "", [2700] = "", [2698] = "", [2715] = "" },
	[2700] = { [2699] = "", [2685] = "", [2684] = "", [2714] = "", [2686] = "", [2716] = "", [2701] = "", [2715] = "" },
	[2701] = { [2715] = "", [2686] = "", [2685] = "", [2717] = "", [2702] = "", [2716] = "", [2700] = "", [2687] = "" },
	[2702] = { [2688] = "", [2686] = "", [2703] = "", [2716] = "", [2701] = "", [2718] = "", [2717] = "", [2687] = "" },
	[2703] = { [2688] = "", [2717] = "", [2689] = "", [2702] = "", [2704] = "", [2718] = "", [2719] = "", [2687] = "" },
	[2704] = { [2688] = "", [2718] = "", [2703] = "", [2705] = "", [2720] = "", [2689] = "", [2719] = "", [2690] = "" },
	[2705] = { [2706] = "", [2719] = "", [2691] = "", [2689] = "", [2720] = "", [2704] = "", [2721] = "", [2690] = "" },
	[2706] = { [2720] = "", [2721] = "", [2691] = "", [2707] = "", [2722] = "", [2692] = "", [2705] = "", [2690] = "" },
	[2707] = { [2706] = "", [2723] = "", [2691] = "", [2708] = "", [2722] = "", [2692] = "", [2721] = "", [2693] = "" },
	[2708] = { [2723] = "", [2724] = "", [2694] = "", [2707] = "", [2722] = "", [2692] = "", [2709] = "", [2693] = "" },
	[2709] = { [2724] = "", [2708] = "", [2723] = "", [2694] = "", [2693] = "" },
	[2710] = { [2695] = "", [2696] = "", [2711] = "" },
	[2711] = { [2695] = "", [2712] = "", [2696] = "", [2710] = "", [2697] = "" },
	[2712] = { [2697] = "", [2696] = "", [2711] = "", [2713] = "", [2698] = "" },
	[2713] = { [2714] = "", [2712] = "", [2699] = "", [2698] = "", [2697] = "" },
	[2714] = { [2699] = "", [2700] = "", [2713] = "", [2698] = "", [2715] = "" },
	[2715] = { [2714] = "", [2701] = "", [2716] = "", [2700] = "", [2699] = "" },
	[2716] = { [1208] = "", [2701] = "", [1209] = "", [2717] = "", [2702] = "", [2700] = "", [2715] = "" },
	[2717] = { [1209] = "", [2701] = "", [2703] = "", [1210] = "", [2718] = "", [2702] = "", [1208] = "", [2716] = "" },
	[2718] = { [1209] = "", [2703] = "", [1210] = "", [2704] = "", [2702] = "", [2717] = "", [2719] = "" },
	[2719] = { [2703] = "", [2720] = "", [2718] = "", [2705] = "", [2704] = "" },
	[2720] = { [2706] = "", [2721] = "", [2704] = "", [2719] = "", [2705] = "" },
	[2721] = { [2706] = "", [2707] = "", [2720] = "", [2705] = "", [2722] = "" },
	[2722] = { [2723] = "", [2708] = "", [2707] = "", [2721] = "", [2706] = "" },
	[2723] = { [2724] = "", [2708] = "", [2707] = "", [2722] = "", [2709] = "" },
	[2724] = { [2708] = "", [2709] = "", [2723] = "" },
	[2725] = { [2840] = "", [2804] = "", [2843] = "" },
	[2726] = { [3076] = "", [3078] = "", [3077] = "", [3079] = "" },
	[2727] = { [255] = "", [264] = "", [263] = "", [256] = "" },
	[2728] = { [207] = "", [199] = "", [318] = "Jump" },
	[2729] = { [2333] = "", [2730] = "Jump", [2319] = "", [2326] = "" },
	[2730] = { [2736] = "", [2731] = "", [2321] = "", [2734] = "", [2739] = "", [2738] = "", [2729] = "" },
	[2731] = { [2738] = "", [2321] = "", [2794] = "", [2739] = "", [2793] = "", [2730] = "" },
	[2732] = { [2733] = "" },
	[2733] = { [2734] = "", [2735] = "", [2732] = "" },
	[2734] = { [2733] = "", [2739] = "", [2730] = "", [2735] = "", [2729] = "" },
	[2735] = { [2734] = "", [2736] = "", [2729] = "", [2733] = "" },
	[2736] = { [2739] = "", [2730] = "", [2737] = "", [2735] = "" },
	[2737] = { [2738] = "", [2739] = "", [2736] = "" },
	[2738] = { [2737] = "", [2744] = "", [2730] = "", [2739] = "", [2731] = "" },
	[2739] = { [2736] = "", [2737] = "", [2734] = "", [2730] = "", [2731] = "", [2738] = "" },
	[2740] = { [2734] = "", [2732] = "", [2735] = "" },
	[2741] = { [2736] = "", [2742] = "", [2740] = "", [2735] = "" },
	[2742] = { [2736] = "", [2741] = "", [2735] = "" },
	[2743] = { [2746] = "", [2744] = "", [2737] = "", [2745] = "" },
	[2744] = { [2738] = "", [2743] = "", [2745] = "", [2746] = "" },
	[2745] = { "", [2743] = "", [2737] = "", [15] = "", [8] = "", [2744] = "", [2746] = "", [2768] = "" },
	[2746] = { [2743] = "", [2767] = "", [2746] = "", [2744] = "", [2745] = "", [2768] = "" },
	[2747] = { [2748] = "", [2752] = "" },
	[2748] = { [2752] = "", [2747] = "", [2749] = "", [2751] = "" },
	[2749] = { [2748] = "", [2751] = "" },
	[2750] = { [2755] = "", [2754] = "", [2751] = "" },
	[2751] = { [2748] = "", [2753] = "", [2754] = "", [2750] = "", [2749] = "", [2755] = "", [2752] = "" },
	[2752] = { [2748] = "", [2753] = "", [2754] = "", [2747] = "", [2751] = "" },
	[2753] = { [2770] = "", [2754] = "", [2752] = "", [2769] = "", [2751] = "" },
	[2754] = { [2753] = "", [2752] = "", [2750] = "", [2755] = "", [2751] = "" },
	[2755] = { [2766] = "", [2750] = "", [2754] = "", [2751] = "" },
	[2756] = { [2757] = "", [2759] = "" },
	[2757] = { [2758] = "", [2756] = "" },
	[2758] = { [2757] = "", [2759] = "", [2760] = "", [2761] = "" },
	[2759] = { [2761] = "", [2760] = "", [2758] = "", [2756] = "" },
	[2760] = { [2767] = "", [2759] = "", [2758] = "", [2761] = "" },
	[2761] = { [2758] = "", [2767] = "", [2759] = "", [2760] = "", [2762] = "" },
	[2762] = { [2761] = "", [2767] = "", [2763] = "", [22] = "", [2768] = "" },
	[2763] = { [2764] = "", [23] = "", [2762] = "", [38] = "", [22] = "", [31] = "", [2766] = "" },
	[2764] = { [2790] = "", [38] = "", [2765] = "", [2763] = "", [2791] = "" },
	[2765] = { [2764] = "", [40] = "", [2790] = "", [38] = "", [39] = "", [2783] = "", [2791] = "" },
	[2766] = { [2764] = "", [2763] = "", [38] = "", [2762] = "", [2755] = "" },
	[2767] = { [2761] = "", [2746] = "", [2760] = "", [2762] = "", [2768] = "" },
	[2768] = { [8] = "", [22] = "", [15] = "", [2746] = "", [2767] = "", [2762] = "", [2745] = "" },
	[2769] = { [2783] = "", [2770] = "" },
	[2770] = { [2771] = "", [2769] = "", [2785] = "" },
	[2771] = { [2772] = "", [2770] = "", [2785] = "" },
	[2772] = { [2771] = "", [2773] = "" },
	[2773] = { [2772] = "", [2774] = "" },
	[2774] = { [2773] = "", [2775] = "" },
	[2775] = { [2774] = "", [2776] = "" },
	[2776] = { [6] = "", [2777] = "", [4] = "", [5] = "", [2775] = "" },
	[2777] = { [2776] = "", [2778] = "Jump1", [6] = "", [5] = "", [4] = "" },
	[2778] = { [2] = "", [3] = "", [4] = "", [5] = "", [2782] = "", [2779] = "", [2777] = "" },
	[2779] = { [2782] = "", [2781] = "", [2778] = "", [2780] = "" },
	[2780] = { [2781] = "", [2737] = "", [2744] = "", [2782] = "", [2779] = "" },
	[2781] = { [2779] = "Jump", [2744] = "" },
	[2782] = { [10] = "", [9] = "", [2778] = "", [2780] = "", [8] = "", [11] = "", [2779] = "" },
	[2783] = { [2784] = "", [2789] = "", [2769] = "", [2765] = "", [2791] = "" },
	[2784] = { [2783] = "", [2791] = "", [2789] = "", [2785] = "" },
	[2785] = { [2771] = "", [2784] = "", [2786] = "", [2770] = "" },
	[2786] = { [2789] = "", [2787] = "", [2785] = "" },
	[2787] = { [41] = "", [42] = "", [2786] = "", [2788] = "" },
	[2788] = { [42] = "", [2787] = "", [2790] = "", [2789] = "", [41] = "", [40] = "" },
	[2789] = { [2783] = "", [2784] = "", [2790] = "", [2788] = "", [2786] = "" },
	[2790] = {
		[2764] = "",
		[40] = "",
		[2789] = "",
		[38] = "",
		[39] = "",
		[2791] = "",
		[2788] = "",
		[2765] = "",
		[41] = "",
	},
	[2791] = { [2764] = "", [2784] = "", [2790] = "", [38] = "", [2765] = "", [39] = "", [2783] = "" },
	[2792] = {},
	[2793] = { [2320] = "", [2333] = "", [2731] = "Jump", [2321] = "" },
	[2794] = { [2731] = "Jump", [2321] = "" },
	[2795] = { [2338] = "" },
	[2796] = { [2850] = "", [2360] = "", [2797] = "", [2855] = "", [3619] = "", [2856] = "", [2846] = "" },
	[2797] = { [2850] = "", [2798] = "", [2802] = "", [3619] = "", [2845] = "", [2796] = "" },
	[2798] = { [2797] = "", [2845] = "", [2799] = "", [2800] = "", [2844] = "", [3619] = "", [2801] = "", [2857] = "" },
	[2799] = { [2798] = "", [2800] = "", [2801] = "" },
	[2800] = { [2798] = "", [2799] = "", [2844] = "", [2801] = "" },
	[2801] = { [2798] = "", [2799] = "", [2845] = "", [2802] = "", [2800] = "", [2844] = "", [2843] = "" },
	[2802] = { [2845] = "", [2797] = "", [3619] = "", [2803] = "", [2843] = "", [2801] = "" },
	[2803] = { [2802] = "" },
	[2804] = {
		[2350] = "",
		[1997] = "",
		[2354] = "",
		[2853] = "",
		[1996] = "",
		[2351] = "",
		[2353] = "",
		[2852] = "",
		[2844] = "",
		[2842] = "",
		[2347] = "",
		[2725] = "",
	},
	[2805] = { [2352] = "", [2355] = "", [2349] = "", [2807] = "", [2806] = "" },
	[2806] = { [2807] = "", [2805] = "", [2649] = "", [2664] = "" },
	[2807] = { [2808] = "", [2805] = "", [2649] = "", [2664] = "", [2679] = "", [2355] = "", [2358] = "", [2806] = "" },
	[2808] = { [2355] = "", [2358] = "", [2664] = "", [2679] = "", [2203] = "", [2807] = "", [2204] = "" },
	[2809] = { [2810] = "", [2813] = "", [2812] = "", [2238] = "", [872] = "", [2245] = "" },
	[2810] = { [2811] = "", [2817] = "", [2813] = "", [871] = "", [870] = "", [2812] = "", [872] = "", [2809] = "" },
	[2811] = { [2810] = "", [2813] = "", [871] = "", [870] = "", [869] = "", [2817] = "" },
	[2812] = { [2815] = "", [2810] = "", [2813] = "", [2231] = "", [2814] = "", [2238] = "", [2224] = "", [2809] = "" },
	[2813] = { [2811] = "", [2810] = "", [2815] = "", [2812] = "", [2814] = "", [2809] = "" },
	[2814] = { [2815] = "", [2812] = "", [2813] = "", [2231] = "" },
	[2815] = { [2816] = "", [2814] = "", [2813] = "", [2812] = "" },
	[2816] = { [2815] = "", [2817] = "" },
	[2817] = { [2811] = "", [2810] = "", [2816] = "" },
	[2818] = { [2183] = "", [2821] = "", [2822] = "", [2191] = "", [2819] = "", [2361] = "", [2187] = "" },
	[2819] = { [2822] = "", [2183] = "", [2818] = "", [2823] = "", [2821] = "", [2820] = "", [2179] = "", [2187] = "" },
	[2820] = { [2822] = "", [2179] = "", [2823] = "", [1318] = "", [2819] = "", [1319] = "" },
	[2821] = { [2362] = "", [283] = "", [2818] = "", [2825] = "", [2824] = "", [2819] = "", [2822] = "" },
	[2822] = { [2824] = "", [2826] = "", [2821] = "", [2823] = "", [2825] = "", [2818] = "", [2819] = "", [2820] = "" },
	[2823] = { [1307] = "", [2822] = "", [2826] = "", [2825] = "", [1305] = "", [2819] = "", [2820] = "" },
	[2824] = { [2362] = "", [283] = "", [2821] = "", [2828] = "", [2825] = "", [2827] = "", [282] = "", [2822] = "" },
	[2825] = { [2824] = "", [2822] = "", [2821] = "", [2823] = "", [2829] = "", [2827] = "", [2828] = "", [2826] = "" },
	[2826] = { [1306] = "", [2822] = "", [2823] = "", [2829] = "", [2828] = "", [1305] = "", [2825] = "" },
	[2827] = { [2824] = "", [283] = "", [2831] = "", [2830] = "", [282] = "", [2828] = "", [2361] = "", [2825] = "" },
	[2828] = { [2825] = "", [2829] = "", [2830] = "", [2826] = "", [2832] = "", [2827] = "", [2831] = "", [2824] = "" },
	[2829] = { [2825] = "", [2826] = "", [2831] = "", [2832] = "", [2828] = "", [1305] = "", [1304] = "" },
	[2830] = { [283] = "", [281] = "", [2833] = "", [2834] = "", [2828] = "", [2831] = "", [2827] = "" },
	[2831] = { [2834] = "", [2829] = "", [2835] = "", [2833] = "", [2832] = "", [2828] = "", [2827] = "", [2830] = "" },
	[2832] = { [2829] = "", [2835] = "", [1303] = "", [2834] = "", [2828] = "", [2831] = "", [1304] = "" },
	[2833] = { [2837] = "", [281] = "", [2836] = "", [2834] = "", [2830] = "", [2831] = "", [280] = "" },
	[2834] = { [2837] = "", [2839] = "", [2835] = "", [2836] = "", [2832] = "", [2830] = "", [2831] = "", [2833] = "" },
	[2835] = { [2837] = "", [2838] = "", [2834] = "", [2831] = "", [2832] = "" },
	[2836] = { [2468] = "", [2459] = "", [2834] = "", [2833] = "", [2837] = "" },
	[2837] = { [2468] = "", [2839] = "", [2835] = "", [2836] = "", [2834] = "", [2833] = "", [2450] = "", [2459] = "" },
	[2838] = { [2839] = "", [1302] = "", [2835] = "" },
	[2839] = { [2837] = "", [2838] = "", [2834] = "", [2450] = "", [2459] = "" },
	[2840] = { [2841] = "", [2842] = "", [2844] = "", [2843] = "", [2725] = "" },
	[2841] = { [2840] = "", [2842] = "", [3466] = "" },
	[2842] = {
		[2804] = "",
		[1997] = "",
		[2844] = "",
		[1995] = "",
		[2840] = "",
		[2841] = "",
		[3466] = "",
		[2843] = "",
		[2845] = "",
	},
	[2843] = { [2840] = "", [2845] = "", [2842] = "", [2844] = "", [2802] = "", [2801] = "", [2725] = "" },
	[2844] = { [2840] = "", [2800] = "", [2842] = "", [2804] = "", [2853] = "", [2798] = "", [2843] = "", [2801] = "" },
	[2845] = { [2798] = "", [2842] = "", [3619] = "", [2797] = "", [2802] = "", [2843] = "", [2801] = "" },
	[2846] = { [2857] = "Jump", [2796] = "Jump", [2208] = "", [2215] = "" },
	[2847] = { [2849] = "", [2289] = "", [2282] = "", [2848] = "" },
	[2848] = { [2849] = "", [2280] = "", [2847] = "", [2273] = "", [2287] = "", [2274] = "" },
	[2849] = { [2280] = "", [2847] = "", [2848] = "", [2295] = "", [2287] = "", [2294] = "" },
	[2850] = { [2858] = "", [2796] = "", [2797] = "", [2360] = "" },
	[2851] = { [2858] = "", [2357] = "", [2354] = "" },
	[2852] = { [2804] = "", [2853] = "" },
	[2853] = { [2804] = "", [2844] = "", [2852] = "" },
	[2854] = { [288] = "", [2364] = "", [298] = "", [2363] = "", [293] = "", [2366] = "" },
	[2855] = { [2207] = "", [2796] = "", [2360] = "" },
	[2856] = { [2207] = "", [2208] = "", [2796] = "Jump" },
	[2857] = { [2798] = "", [2846] = "" },
	[2858] = { [2850] = "", [2360] = "", [2354] = "", [2851] = "", [2357] = "" },
	[2859] = { [922] = "", [921] = "", [2371] = "" },
	[2860] = { [654] = "", [653] = "", [2382] = "", [643] = "", [644] = "" },
	[2861] = { [2367] = "", [2374] = "", [2381] = "" },
	[2862] = { [751] = "", [761] = "", [760] = "", [752] = "" },
	[2863] = { [761] = "", [753] = "", [2873] = "", [754] = "", [2864] = "", [2872] = "", [2869] = "" },
	[2864] = { [761] = "", [2873] = "", [2872] = "", [2863] = "", [2869] = "", [763] = "" },
	[2865] = { [2866] = "", [2870] = "", [758] = "", [2871] = "" },
	[2866] = { [2867] = "", [2872] = "", [758] = "", [2871] = "", [757] = "", [2870] = "", [2865] = "" },
	[2867] = { [2866] = "", [2872] = "", [758] = "", [2871] = "", [2873] = "", [756] = "", [2868] = "", [757] = "" },
	[2868] = { [2867] = "", [2869] = "", [755] = "", [2873] = "", [756] = "", [2872] = "", [757] = "" },
	[2869] = { [2873] = "", [2868] = "", [755] = "", [754] = "", [2863] = "", [756] = "", [2864] = "" },
	[2870] = { [2866] = "", [2871] = "", [2865] = "" },
	[2871] = { [2866] = "", [2872] = "", [2867] = "", [2870] = "", [2865] = "" },
	[2872] = {
		[2866] = "",
		[2874] = "Jump1",
		[2868] = "",
		[2871] = "",
		[2873] = "",
		[2863] = "",
		[2864] = "",
		[2867] = "",
	},
	[2873] = { [2867] = "", [2869] = "", [2868] = "", [2878] = "Jump1", [2864] = "", [2863] = "", [2872] = "" },
	[2874] = { [2872] = "", [777] = "", [2873] = "", [2871] = "" },
	[2875] = { [2381] = "" },
	[2876] = { [2383] = "" },
	[2877] = { [2859] = "Reset" },
	[2878] = { [779] = "", [777] = "", [2873] = "" },
	[2879] = { [2880] = "", [361] = "", [2881] = "", [362] = "", [363] = "" },
	[2880] = { [360] = "", [361] = "", [2881] = "", [362] = "", [2879] = "" },
	[2881] = { [2880] = "", [365] = "", [366] = "", [364] = "", [2882] = "", [2879] = "" },
	[2882] = { [366] = "", [365] = "", [2881] = "" },
	[2883] = { [371] = "", [367] = "", [2884] = "" },
	[2884] = { [371] = "", [2885] = "", [375] = "", [2883] = "" },
	[2885] = { [379] = "", [375] = "", [373] = "", [2884] = "" },
	[2886] = { [384] = "", [2888] = "", [2887] = "" },
	[2887] = { [384] = "", [380] = "", [2886] = "" },
	[2888] = { [2889] = "", [382] = "", [381] = "", [2886] = "" },
	[2889] = { [2888] = "", [2890] = "" },
	[2890] = { [2889] = "", [2891] = "" },
	[2891] = { [2892] = "", [2890] = "", [2894] = "" },
	[2892] = { [2894] = "", [2896] = "", [2891] = "", [390] = "" },
	[2893] = { [2890] = "" },
	[2894] = { [2892] = "", [2896] = "", [2891] = "", [2890] = "", [2895] = "Jump1", [390] = "" },
	[2895] = { [390] = "", [393] = "", [396] = "", [2890] = "", [2894] = "" },
	[2896] = { [2892] = "", [390] = "", [2894] = "" },
	[2897] = { [360] = "", [356] = "", [355] = "" },
	[2898] = { [357] = "", [356] = "", [355] = "" },
	[2899] = { [357] = "", [356] = "", [358] = "" },
	[2900] = { [751] = "", [741] = "", [750] = "", [363] = "", [362] = "" },
	[2901] = { [357] = "", [356] = "", [355] = "" },
	[2902] = {
		[2405] = "",
		[2423] = "",
		[2432] = "",
		[1257] = "",
		[2396] = "",
		[2903] = "",
		[2414] = "",
		[1268] = "",
		[1279] = "",
	},
	[2903] = { [1246] = "", [162] = "", [2396] = "", [2902] = "", [161] = "", [1268] = "", [1257] = "", [2405] = "" },
	[2904] = { [165] = "", [166] = "", [169] = "", [197] = "" },
	[2905] = { [96] = "", [2906] = "", [95] = "", [171] = "", [100] = "" },
	[2906] = { [90] = "", [2905] = "", [169] = "", [2907] = "" },
	[2907] = {
		[360] = "",
		[345] = "",
		[350] = "",
		[340] = "",
		[2904] = "",
		[2906] = "",
		[2908] = "",
		[2909] = "",
		[167] = "",
		[355] = "",
	},
	[2908] = { [2916] = "", [2909] = "", [2911] = "", [2907] = "" },
	[2909] = { [360] = "", [345] = "", [2908] = "", [350] = "", [2910] = "", [355] = "", [2907] = "" },
	[2910] = { [360] = "", [355] = "", [2909] = "", [2916] = "", [350] = "" },
	[2911] = { [2912] = "", [2916] = "", [2917] = "", [2908] = "" },
	[2912] = { [2918] = "", [2913] = "", [2917] = "", [2911] = "" },
	[2913] = { [2912] = "", [2919] = "", [2917] = "", [2914] = "", [2918] = "" },
	[2914] = { [2919] = "", [2915] = "", [2918] = "", [2920] = "", [2913] = "" },
	[2915] = { [2919] = "", [2922] = "", [2920] = "", [1810] = "", [2921] = "", [2914] = "", [1815] = "" },
	[2916] = { [2908] = "", [2910] = "", [2917] = "", [2911] = "" },
	[2917] = { [2912] = "", [2911] = "", [2916] = "", [2918] = "", [2913] = "" },
	[2918] = { [2912] = "", [2919] = "", [2922] = "", [2917] = "", [2914] = "", [2913] = "" },
	[2919] = { [2922] = "", [2920] = "", [2913] = "", [2915] = "", [2914] = "", [2918] = "" },
	[2920] = { [1805] = "", [2919] = "", [2922] = "", [1815] = "", [1810] = "", [2921] = "", [2914] = "", [2915] = "" },
	[2921] = { [1805] = "", [1800] = "", [1810] = "", [2922] = "", [2920] = "", [2915] = "" },
	[2922] = { [2919] = "", [2923] = "", [2915] = "", [2921] = "", [2920] = "", [2918] = "" },
	[2923] = { [2919] = "", [2924] = "", [2917] = "", [2922] = "", [2918] = "" },
	[2924] = { [2918] = "", [2925] = "Jump", [2917] = "", [2923] = "" },
	[2925] = { [2912] = "", [2926] = "", [2908] = "", [2924] = "", [2911] = "", [2910] = "", [2917] = "", [2918] = "" },
	[2926] = { [2912] = "", [2927] = "", [2928] = "", [2911] = "", [2910] = "", [2908] = "", [2925] = "" },
	[2927] = { [2929] = "", [2926] = "", [2928] = "" },
	[2928] = { [360] = "", [2926] = "", [354] = "", [2916] = "", [2910] = "", [2927] = "" },
	[2929] = { [2938] = "", [2927] = "", [2930] = "", [2937] = "" },
	[2930] = { [2936] = "", [2929] = "", [2937] = "", [2938] = "", [2931] = "" },
	[2931] = { [2936] = "", [2932] = "", [2930] = "", [2937] = "", [2935] = "" },
	[2932] = { [2931] = "", [2933] = "", [2936] = "", [2934] = "", [2935] = "" },
	[2933] = { [2932] = "", [2934] = "", [2935] = "" },
	[2934] = { [2932] = "", [2933] = "", [2941] = "", [2942] = "", [2935] = "" },
	[2935] = { [2931] = "", [2932] = "", [2933] = "", [2942] = "", [2941] = "", [2940] = "", [2934] = "", [2936] = "" },
	[2936] = { [2931] = "", [2932] = "", [2930] = "", [2940] = "", [2941] = "", [2937] = "", [2939] = "", [2935] = "" },
	[2937] = { [2936] = "", [2930] = "", [2931] = "", [2929] = "", [2940] = "", [2938] = "", [2939] = "" },
	[2938] = { [2929] = "", [2937] = "", [2930] = "", [2939] = "" },
	[2939] = { [2936] = "", [2946] = "", [2945] = "", [2940] = "", [2938] = "", [2937] = "" },
	[2940] = { [2936] = "", [2944] = "", [2945] = "", [2946] = "", [2941] = "", [2937] = "", [2935] = "", [2939] = "" },
	[2941] = { [2936] = "", [2945] = "", [2942] = "", [2943] = "", [2944] = "", [2940] = "", [2934] = "", [2935] = "" },
	[2942] = { [2943] = "", [2941] = "", [2944] = "", [2934] = "", [2935] = "" },
	[2943] = { [2950] = "", [2942] = "", [2944] = "", [2945] = "", [2941] = "", [2951] = "" },
	[2944] = { [2950] = "", [2942] = "", [2949] = "", [2943] = "", [2941] = "", [2940] = "", [2945] = "", [2951] = "" },
	[2945] = {
		[2950] = "",
		[2943] = "",
		[2941] = "",
		[2949] = "",
		[2946] = "",
		[2944] = "",
		[2940] = "",
		[2948] = "",
		[2939] = "",
	},
	[2946] = { [2947] = "", [2948] = "", [2949] = "", [2945] = "", [2940] = "", [2939] = "" },
	[2947] = { [2955] = "", [2949] = "", [2948] = "", [2946] = "" },
	[2948] = { [2955] = "", [2947] = "", [2946] = "", [2954] = "", [2945] = "", [2949] = "" },
	[2949] = {
		[2950] = "",
		[2952] = "",
		[2945] = "",
		[2955] = "",
		[2953] = "",
		[2947] = "",
		[2946] = "",
		[2944] = "",
		[2954] = "",
		[2948] = "",
	},
	[2950] = { [2954] = "", [2953] = "", [2952] = "", [2949] = "", [2944] = "", [2945] = "", [2943] = "", [2951] = "" },
	[2951] = { [2950] = "", [2953] = "", [2943] = "", [2944] = "", [2952] = "" },
	[2952] = { [2950] = "", [2953] = "", [2949] = "", [2951] = "" },
	[2953] = { [2950] = "", [2952] = "", [2954] = "", [2949] = "", [2951] = "" },
	[2954] = { [2950] = "", [2953] = "", [2949] = "", [2955] = "", [2948] = "" },
	[2955] = { [2954] = "", [2948] = "", [2947] = "", [2949] = "" },
	[2956] = { [359] = "", [2957] = "", [360] = "" },
	[2957] = { [2958] = "", [2956] = "" },
	[2958] = { [2957] = "", [2959] = "Jump" },
	[2959] = { [2960] = "", [2958] = "", [2957] = "", [2961] = "" },
	[2960] = { [2963] = "", [2962] = "", [2959] = "", [2961] = "" },
	[2961] = { [2963] = "", [2960] = "", [2959] = "", [2962] = "" },
	[2962] = { [2963] = "", [2960] = "", [2961] = "" },
	[2963] = { [2961] = "", [2960] = "", [2962] = "" },
	[2964] = { [2963] = "", [2962] = "", [2965] = "", [2967] = "", [2966] = "" },
	[2965] = { [2963] = "", [2964] = "", [2967] = "", [2962] = "", [2966] = "" },
	[2966] = { [2965] = "", [2967] = "", [2964] = "" },
	[2967] = { [2965] = "", [2964] = "", [2966] = "" },
	[2968] = { [155] = "", [149] = "", [154] = "" },
	[2969] = { [2391] = "", [2970] = "", [2392] = "", [2976] = "", [2390] = "", [2975] = "" },
	[2970] = { [2976] = "", [2971] = "", [2969] = "", [2979] = "", [2978] = "", [2974] = "", [2975] = "" },
	[2971] = { [2970] = "", [2978] = "", [2974] = "", [2972] = "", [2977] = "", [2975] = "", [2973] = "" },
	[2972] = { [2551] = "", [2971] = "", [2550] = "", [2549] = "", [2977] = "", [2974] = "", [2973] = "" },
	[2973] = { [2971] = "", [2550] = "", [2549] = "", [2972] = "", [2974] = "" },
	[2974] = { [2976] = "", [2970] = "", [2972] = "", [2971] = "", [2973] = "" },
	[2975] = { [2976] = "", [2971] = "", [2970] = "", [2969] = "" },
	[2976] = { [2391] = "", [2970] = "", [2974] = "", [2390] = "", [2969] = "", [2975] = "" },
	[2977] = { [2551] = "", [2971] = "Jump", [148] = "", [2972] = "Jump", [153] = "", [2552] = "", [2978] = "" },
	[2978] = { [2971] = "Jump", [2980] = "", [2979] = "", [2977] = "", [2970] = "Jump" },
	[2979] = { [2980] = "", [2978] = "" },
	[2980] = { [158] = "", [2393] = "", [148] = "", [2392] = "", [153] = "", [2979] = "Jump", [2978] = "Jump" },
	[2981] = { [2904] = "Reset" },
	[2982] = { [49] = "" },
	[2983] = { [147] = "", [2987] = "", [146] = "" },
	[2984] = { [2986] = "", [2985] = "" },
	[2985] = { [2986] = "", [295] = "", [2984] = "", [300] = "" },
	[2986] = { [2984] = "", [2985] = "" },
	[2987] = { [147] = "", [2983] = "", [295] = "", [146] = "", [305] = "", [290] = "", [300] = "" },
	[2988] = { [2989] = "" },
	[2989] = { [2988] = "", [110] = "" },
	[2990] = { [3017] = "", [2991] = "", [1830] = "", [3016] = "" },
	[2991] = { [2990] = "", [2992] = "TunnelBearDrop" },
	[2992] = { [2993] = "DropWait" },
	[2993] = { [2994] = "" },
	[2994] = { [2993] = "" },
	[2995] = { [1781] = "" },
	[2996] = {
		[81] = "",
		[1785] = "",
		[75] = "",
		[80] = "",
		[1780] = "",
		[86] = "",
		[93] = "",
		[2997] = "",
		[69] = "",
		[1775] = "",
		[87] = "",
		[1790] = "",
		[1795] = "",
		[74] = "",
	},
	[2997] = {
		[81] = "",
		[1785] = "",
		[75] = "",
		[80] = "",
		[1770] = "",
		[1780] = "",
		[1775] = "",
		[74] = "",
		[69] = "",
		[68] = "",
		[87] = "",
		[2996] = "",
		[1790] = "",
		[63] = "",
	},
	[2998] = { [2999] = "", [1806] = "", [1723] = "", [1716] = "", [1801] = "", [1709] = "" },
	[2999] = { [1730] = "", [1806] = "", [3000] = "", [2998] = "", [1723] = "", [1716] = "", [1801] = "", [1811] = "" },
	[3000] = { [2999] = "", [1806] = "", [1816] = "", [1730] = "", [1723] = "", [1737] = "", [3001] = "", [1811] = "" },
	[3001] = { [3000] = "", [1816] = "", [1821] = "", [1737] = "", [1730] = "", [3002] = "", [1744] = "", [1811] = "" },
	[3002] = { [3003] = "", [1826] = "", [1821] = "", [1737] = "", [1816] = "", [1751] = "", [3001] = "", [1744] = "" },
	[3003] = { [1826] = "", [1821] = "", [1744] = "", [3004] = "", [3002] = "", [1751] = "", [1758] = "" },
	[3004] = { [1765] = "", [1826] = "", [3008] = "", [3005] = "", [3003] = "", [1751] = "", [1758] = "" },
	[3005] = { [1765] = "", [3009] = "", [3004] = "", [3006] = "", [3008] = "", [1758] = "" },
	[3006] = { [3009] = "", [3005] = "", [3007] = "", [3008] = "", [3010] = "" },
	[3007] = { [3009] = "", [2560] = "MultiJump", [3010] = "", [2559] = "MultiJump", [3006] = "" },
	[3008] = { [3009] = "", [3005] = "", [3036] = "", [3004] = "", [3011] = "", [1826] = "", [3006] = "" },
	[3009] = { [3010] = "", [3005] = "", [3037] = "", [3007] = "", [3008] = "", [3006] = "" },
	[3010] = { [3009] = "", [3029] = "", [3007] = "", [3027] = "", [3006] = "" },
	[3011] = { [3012] = "", [1826] = "", [1827] = "", [3008] = "" },
	[3012] = { [3011] = "", [3013] = "", [1827] = "", [1828] = "" },
	[3013] = { [3012] = "", [1829] = "", [3014] = "", [1828] = "" },
	[3014] = { [3013] = "", [1829] = "", [1830] = "", [3015] = "" },
	[3015] = { [3016] = "", [1830] = "", [3014] = "" },
	[3016] = { [3015] = "", [2990] = "", [3024] = "" },
	[3017] = { [2990] = "", [1830] = "", [3018] = "", [1825] = "", [1820] = "", [3023] = "" },
	[3018] = { [3017] = "", [3019] = "", [3023] = "" },
	[3019] = { [3018] = "" },
	[3020] = { [3021] = "", [3024] = "" },
	[3021] = { [3022] = "", [3020] = "" },
	[3022] = { [3021] = "", [3023] = "" },
	[3023] = { [3017] = "", [3018] = "", [3022] = "", [1825] = "", [1820] = "" },
	[3024] = { [3016] = "", [3020] = "" },
	[3025] = { [3024] = "" },
	[3026] = { [3018] = "", [1820] = "" },
	[3027] = { [3010] = "", [3028] = "", [3030] = "", [3029] = "" },
	[3028] = { [3029] = "", [3027] = "", [3030] = "" },
	[3029] = { [3010] = "", [3031] = "", [3030] = "", [3027] = "", [3028] = "" },
	[3030] = { [3028] = "", [3029] = "", [3027] = "", [3031] = "" },
	[3031] = { [3029] = "", [3035] = "", [3033] = "", [3030] = "", [3032] = "", [3034] = "" },
	[3032] = { [3033] = "", [3031] = "" },
	[3033] = { [3034] = "", [3032] = "", [3031] = "" },
	[3034] = { [3031] = "", [3035] = "", [3033] = "" },
	[3035] = { [3034] = "", [3031] = "" },
	[3036] = { [3012] = "", [3037] = "", [3038] = "", [3013] = "", [3039] = "", [3008] = "", [3011] = "" },
	[3037] = { [3036] = "", [3038] = "", [3007] = "", [3039] = "", [3009] = "", [3010] = "" },
	[3038] = { [3010] = "", [3041] = "", [3037] = "", [3007] = "", [3040] = "", [3039] = "", [3036] = "" },
	[3039] = { [3036] = "", [3041] = "", [3037] = "", [3038] = "", [3013] = "", [3040] = "", [3014] = "", [3012] = "" },
	[3040] = { [3041] = "", [3043] = "", [3038] = "", [3013] = "", [3042] = "", [3014] = "", [3039] = "" },
	[3041] = { [3040] = "", [3042] = "", [3038] = "", [3039] = "", [3051] = "Jump", [3043] = "" },
	[3042] = { [3040] = "", [3043] = "", [3050] = "Jump", [3041] = "", [3045] = "", [3044] = "" },
	[3043] = { [3040] = "", [3041] = "", [3045] = "", [3044] = "", [3042] = "", [3014] = "", [3015] = "" },
	[3044] = { [3046] = "", [3042] = "", [3016] = "", [3015] = "", [3047] = "", [3045] = "", [3043] = "" },
	[3045] = { [3046] = "", [3043] = "", [3047] = "", [3044] = "", [3042] = "" },
	[3046] = { [3044] = "", [3049] = "", [3048] = "", [3047] = "", [3045] = "" },
	[3047] = { [3046] = "", [3044] = "", [3049] = "", [3048] = "", [3045] = "" },
	[3048] = { [3046] = "", [3062] = "", [3049] = "", [3061] = "", [3056] = "", [3047] = "", [3057] = "", [3060] = "" },
	[3049] = { [3046] = "", [3048] = "", [3056] = "", [3047] = "", [3057] = "" },
	[3050] = { [3051] = "", [3042] = "", [3052] = "" },
	[3051] = { [3052] = "", [3041] = "", [3055] = "", [3050] = "" },
	[3052] = { [3050] = "", [3053] = "", [3055] = "", [3051] = "", [3054] = "" },
	[3053] = { [3052] = "", [3054] = "" },
	[3054] = { [3052] = "", [3055] = "", [3053] = "", [3028] = "", [3030] = "" },
	[3055] = { [3052] = "", [3028] = "", [3054] = "", [3030] = "", [3027] = "", [3051] = "" },
	[3056] = { [3049] = "", [3048] = "", [3057] = "", [3059] = "", [3058] = "" },
	[3057] = { [3062] = "", [3061] = "", [3049] = "", [3048] = "", [3056] = "", [3058] = "", [3059] = "", [3060] = "" },
	[3058] = { [3062] = "", [3059] = "", [3057] = "", [3056] = "", [3061] = "" },
	[3059] = { [3057] = "", [3056] = "", [3058] = "" },
	[3060] = { [3057] = "", [3072] = "Jump1", [3061] = "", [3048] = "" },
	[3061] = { [3062] = "", [3072] = "Jump", [3058] = "", [3057] = "", [3071] = "Jump", [3048] = "", [3060] = "" },
	[3062] = {
		[3071] = "Jump",
		[3065] = "",
		[3061] = "",
		[3058] = "",
		[3057] = "",
		[3063] = "",
		[3066] = "",
		[3048] = "",
	},
	[3063] = { [3062] = "", [3065] = "", [3066] = "", [3074] = "Jump", [3071] = "Jump", [3067] = "", [3064] = "" },
	[3064] = { [3067] = "", [3074] = "Jump", [3066] = "", [3063] = "", [2917] = "Jump" },
	[3065] = { [3062] = "", [3063] = "", [3066] = "", [3068] = "" },
	[3066] = { [3062] = "", [3065] = "", [3070] = "", [3069] = "", [3068] = "", [3063] = "", [3067] = "", [3064] = "" },
	[3067] = { [3064] = "", [3066] = "", [3070] = "", [3069] = "", [3063] = "", [2917] = "Jump", [2916] = "Jump" },
	[3068] = { [3065] = "", [3066] = "", [3069] = "" },
	[3069] = { [3067] = "", [3070] = "", [3066] = "", [3068] = "" },
	[3070] = {
		[3067] = "",
		[2927] = "Jump",
		[3066] = "",
		[2910] = "Jump",
		[3069] = "",
		[2917] = "Jump",
		[2916] = "Jump",
	},
	[3071] = { [3062] = "", [3072] = "", [3061] = "", [3073] = "", [3063] = "", [3075] = "", [3074] = "" },
	[3072] = { [3071] = "", [3074] = "", [3061] = "", [3073] = "", [3075] = "", [3026] = "", [3060] = "" },
	[3073] = { [3071] = "", [3072] = "", [3026] = "", [3075] = "" },
	[3074] = { [3064] = "", [3072] = "", [3075] = "", [3063] = "", [3071] = "" },
	[3075] = { [3071] = "", [3072] = "", [3073] = "", [3074] = "" },
	[3076] = { [3062] = "", [2726] = "", [3061] = "", [3057] = "" },
	[3077] = { [2931] = "Jump", [2932] = "Jump", [2933] = "Jump", [2726] = "", [3079] = "" },
	[3078] = { [3062] = "", [3076] = "", [3061] = "", [3048] = "", [3079] = "", [3066] = "" },
	[3079] = { [2931] = "Jump", [2932] = "Jump", [3078] = "", [2930] = "Jump" },
	[3080] = {
		[3081] = "",
		[2558] = "MultiJump",
		[1763] = "",
		[2560] = "MultiJump",
		[1764] = "",
		[2559] = "MultiJump",
		[2557] = "MultiJump",
	},
	[3081] = { [3080] = "", [1763] = "", [3082] = "", [2558] = "MultiJump", [1762] = "", [2559] = "MultiJump" },
	[3082] = { [2556] = "", [2557] = "", [3081] = "MultiJump", [3083] = "", [2558] = "" },
	[3083] = { [3082] = "", [3084] = "Jump" },
	[3084] = { [3083] = "", [3090] = "", [3085] = "" },
	[3085] = { [3086] = "", [3090] = "", [3084] = "" },
	[3086] = { [3087] = "", [3091] = "", [3090] = "", [3085] = "" },
	[3087] = { [3091] = "", [3090] = "", [3088] = "", [3086] = "", [3092] = "" },
	[3088] = { [3089] = "", [3091] = "", [3092] = "", [3087] = "" },
	[3089] = { [3092] = "", [3095] = "MultiJump", [3093] = "", [3088] = "" },
	[3090] = {
		[2564] = "Jump",
		[3082] = "",
		[3084] = "",
		[3083] = "",
		[3086] = "",
		[2556] = "Jump",
		[2572] = "Jump",
		[3085] = "",
		[3091] = "",
		[3087] = "",
	},
	[3091] = {
		[3087] = "",
		[3092] = "",
		[2580] = "Jump",
		[3090] = "",
		[3088] = "",
		[3086] = "",
		[2572] = "Jump",
		[2588] = "Jump",
	},
	[3092] = {
		[3087] = "",
		[3091] = "",
		[2580] = "Jump",
		[2588] = "Jump",
		[3088] = "",
		[2596] = "Jump",
		[3093] = "",
		[3089] = "",
	},
	[3093] = { [2604] = "Jump", [3092] = "", [3094] = "", [2612] = "Jump", [3089] = "" },
	[3094] = { [3093] = "", [2612] = "Jump" },
	[3095] = { [3089] = "", [3096] = "", [3099] = "" },
	[3096] = { [3087] = "", [3088] = "", [3095] = "", [3099] = "", [3097] = "" },
	[3097] = { [3098] = "", [3096] = "", [3087] = "", [3086] = "", [3099] = "", [3100] = "" },
	[3098] = { [3097] = "", [3085] = "", [3099] = "", [3086] = "", [3100] = "" },
	[3099] = { [3098] = "", [3096] = "", [3095] = "", [3097] = "", [3100] = "" },
	[3100] = { [3098] = "", [3099] = "", [3097] = "", [3103] = "MultiJump" },
	[3101] = { [3102] = "", [3099] = "" },
	[3102] = { [3101] = "", [3103] = "" },
	[3103] = { [3102] = "", [3104] = "", [3100] = "" },
	[3104] = { [3105] = "", [3103] = "" },
	[3105] = { [3104] = "", [3106] = "" },
	[3106] = { [3107] = "", [3105] = "" },
	[3107] = { [3106] = "", [3108] = "Jump" },
	[3108] = { [3107] = "", [3109] = "Jump" },
	[3109] = { [3110] = "", [3118] = "", [3108] = "", [3114] = "" },
	[3110] = { [3118] = "", [3119] = "", [3109] = "", [3114] = "" },
	[3111] = { [3097] = "", [3101] = "", [3112] = "", [3116] = "", [3115] = "", [3098] = "" },
	[3112] = { [3113] = "", [3103] = "", [3111] = "", [3116] = "", [3104] = "", [3105] = "" },
	[3113] = { [3112] = "", [3106] = "", [3114] = "", [3104] = "", [3105] = "" },
	[3114] = { [3113] = "", [3109] = "", [3106] = "", [3107] = "", [3110] = "", [3105] = "" },
	[3115] = { [3097] = "", [3096] = "", [3122] = "", [3121] = "", [3111] = "", [3116] = "", [3117] = "", [3098] = "" },
	[3116] = { [3115] = "", [3117] = "", [3112] = "", [3111] = "", [3121] = "" },
	[3117] = { [3097] = "", [3096] = "", [3115] = "", [3124] = "", [3121] = "", [3116] = "", [3120] = "", [3123] = "" },
	[3118] = { [3110] = "", [3109] = "" },
	[3119] = { [3110] = "", [3121] = "" },
	[3120] = { [3131] = "", [3096] = "", [3129] = "", [3124] = "", [3092] = "", [3091] = "", [3117] = "", [3123] = "" },
	[3121] = { [3115] = "", [3117] = "", [3122] = "", [3119] = "", [3116] = "" },
	[3122] = { [3115] = "", [3121] = "", [3123] = "Jump" },
	[3123] = { [3116] = "", [3117] = "", [3122] = "", [3124] = "", [3126] = "", [3120] = "", [3125] = "", [3129] = "" },
	[3124] = { [3117] = "", [3126] = "", [3131] = "", [3116] = "", [3120] = "", [3125] = "", [3123] = "" },
	[3125] = { [3127] = "", [3124] = "", [3129] = "", [3130] = "", [3126] = "", [3123] = "" },
	[3126] = { [3124] = "", [3129] = "", [3128] = "", [3125] = "", [3123] = "" },
	[3127] = { [3129] = "", [3130] = "", [3125] = "", [3128] = "" },
	[3128] = { [3126] = "", [3127] = "", [3129] = "" },
	[3129] = { [3125] = "", [3128] = "", [3127] = "", [3120] = "", [3126] = "", [3123] = "" },
	[3130] = { [3127] = "", [3125] = "" },
	[3131] = { [3091] = "", [3132] = "", [3124] = "Jump", [3092] = "", [3120] = "Jump" },
	[3132] = { [3092] = "", [3091] = "", [3133] = "", [3131] = "" },
	[3133] = { [3132] = "", [3134] = "" },
	[3134] = { [3135] = "", [3133] = "" },
	[3135] = { [3136] = "", [3134] = "" },
	[3136] = { [3135] = "Jump", [3137] = "" },
	[3137] = { [3136] = "Jump", [3138] = "" },
	[3138] = { [3137] = "Jump", [3139] = "" },
	[3139] = { [3141] = "", [3140] = "", [3138] = "" },
	[3140] = { [3141] = "", [3139] = "" },
	[3141] = { [3139] = "", [3140] = "" },
	[3142] = { [483] = "", [3289] = "", [471] = "", [3286] = "", [3203] = "", [495] = "" },
	[3143] = { [3147] = "Jump", [1587] = "", [3144] = "", [1585] = "" },
	[3144] = { [3147] = "Jump", [3151] = "Jump", [1583] = "", [1585] = "", [3143] = "" },
	[3145] = { [1576] = "", [3150] = "Jump", [1573] = "", [1569] = "" },
	[3146] = { [1583] = "", [3151] = "Jump", [1576] = "", [1580] = "" },
	[3147] = { [3144] = "", [3151] = "", [3148] = "", [1602] = "Jump", [3143] = "" },
	[3148] = { [3147] = "", [3149] = "", [3151] = "", [1601] = "Jump" },
	[3149] = { [3148] = "", [3151] = "", [1599] = "Jump", [3150] = "", [1576] = "" },
	[3150] = { [3145] = "", [3149] = "", [1597] = "Jump", [3151] = "" },
	[3151] = { [3147] = "", [3146] = "", [3148] = "", [1583] = "", [3149] = "", [3144] = "", [3150] = "" },
	[3152] = { [3153] = "", [3155] = "", [1608] = "", [3154] = "", [1609] = "" },
	[3153] = { [3155] = "", [3152] = "", [3154] = "", [3156] = "" },
	[3154] = { [3156] = "", [3152] = "", [1608] = "", [3157] = "", [3155] = "", [3153] = "", [3158] = "", [1609] = "" },
	[3155] = { [3156] = "", [3152] = "", [3157] = "", [3153] = "", [3154] = "", [1609] = "" },
	[3156] = { [3160] = "Jump", [3155] = "", [3153] = "", [3154] = "", [3161] = "Jump" },
	[3157] = { [1606] = "", [3158] = "", [3160] = "Jump", [3155] = "", [1607] = "", [3154] = "", [1608] = "" },
	[3158] = { [3157] = "", [3159] = "Jump", [1606] = "", [1607] = "", [1608] = "", [3154] = "", [1609] = "" },
	[3159] = { [3161] = "", [3162] = "", [3158] = "", [3160] = "" },
	[3160] = { [3156] = "", [3157] = "", [3161] = "", [3162] = "", [3159] = "" },
	[3161] = { [3156] = "", [3160] = "", [3163] = "Jump", [3162] = "", [3159] = "" },
	[3162] = { [3161] = "", [3163] = "Jump", [3159] = "", [3160] = "" },
	[3163] = { [1633] = "", [3164] = "", [3161] = "", [3162] = "", [1632] = "", [1634] = "" },
	[3164] = { [3165] = "Jump", [1634] = "", [3155] = "", [3153] = "", [1635] = "", [3163] = "" },
	[3165] = { [1651] = "", [1646] = "", [3166] = "", [1656] = "", [3164] = "" },
	[3166] = { [1651] = "", [1609] = "", [3165] = "", [1656] = "", [1661] = "", [1610] = "" },
	[3167] = { [1514] = "", [1515] = "", [3168] = "" },
	[3168] = { [3169] = "", [3167] = "" },
	[3169] = { [3170] = "", [3172] = "", [3168] = "" },
	[3170] = { [3171] = "", [3172] = "", [3169] = "" },
	[3171] = { [3170] = "", [3172] = "" },
	[3172] = { [3170] = "", [3173] = "", [3169] = "", [3171] = "" },
	[3173] = { [3175] = "", [3172] = "", [3185] = "" },
	[3174] = { [3192] = "", [3176] = "", [3186] = "Jump1", [3175] = "", [3185] = "" },
	[3175] = { [3192] = "", [3176] = "", [3182] = "", [3177] = "", [3173] = "", [3174] = "", [3185] = "" },
	[3176] = { [3192] = "", [3175] = "", [3182] = "", [3190] = "", [3191] = "", [3174] = "" },
	[3177] = { [3175] = "", [3182] = "", [3181] = "", [3180] = "", [3178] = "" },
	[3178] = { [990] = "", [3179] = "", [3177] = "", [3180] = "", [1012] = "", [1001] = "" },
	[3179] = {
		[58] = "",
		[1001] = "",
		[52] = "",
		[990] = "",
		[141] = "",
		[3178] = "",
		[46] = "",
		[1012] = "",
		[3180] = "",
	},
	[3180] = { [105] = "", [3178] = "", [3179] = "", [3177] = "", [123] = "", [114] = "", [132] = "", [3181] = "" },
	[3181] = { [3183] = "", [3182] = "", [3180] = "", [3177] = "" },
	[3182] = {
		[3192] = "",
		[3177] = "",
		[2417] = "",
		[3176] = "",
		[2444] = "",
		[3181] = "",
		[2435] = "",
		[2426] = "",
		[3175] = "",
	},
	[3183] = { [3184] = "DropWait", [3181] = "" },
	[3184] = {},
	[3185] = { [3187] = "Jump1", [3175] = "", [3173] = "", [3174] = "" },
	[3186] = { [3187] = "", [3174] = "", [3188] = "" },
	[3187] = { [3185] = "", [3188] = "", [3186] = "" },
	[3188] = { [3187] = "", [3189] = "", [3186] = "" },
	[3189] = { [611] = "", [624] = "", [623] = "", [3188] = "", [612] = "" },
	[3190] = { [3192] = "", [3176] = "", [3191] = "", [614] = "Jump", [613] = "Jump", [612] = "Jump", [615] = "Jump" },
	[3191] = {
		[2552] = "Jump",
		[2400] = "Jump",
		[3190] = "",
		[148] = "Jump",
		[2551] = "Jump",
		[3176] = "",
		[2392] = "Jump",
		[2540] = "Jump",
		[3192] = "",
		[2401] = "Jump",
	},
	[3192] = {
		[3174] = "",
		[2400] = "Jump",
		[3191] = "",
		[3175] = "",
		[3182] = "",
		[2392] = "Jump",
		[3190] = "",
		[3176] = "",
		[2401] = "Jump",
	},
	[3193] = { [1691] = "", [1520] = "", [1692] = "", [1693] = "", [3194] = "", [1521] = "" },
	[3194] = { [1520] = "", [3193] = "", [1692] = "", [1521] = "", [1694] = "", [1693] = "", [1695] = "" },
	[3195] = { [1556] = "", [3196] = "", [411] = "", [423] = "", [1557] = "" },
	[3196] = { [3195] = "", [423] = "", [3197] = "" },
	[3197] = { [3198] = "", [3199] = "", [1866] = "", [3196] = "", [1859] = "" },
	[3198] = {
		[3200] = "",
		[3199] = "",
		[3197] = "",
		[1839] = "",
		[1861] = "",
		[1838] = "",
		[1866] = "",
		[1867] = "",
		[1853] = "",
	},
	[3199] = { [3198] = "", [3197] = "", [3200] = "" },
	[3200] = { [3210] = "Jump" },
	[3201] = { [3202] = "", [3207] = "", [3204] = "", [459] = "", [447] = "", [3203] = "" },
	[3202] = { [3201] = "", [435] = "", [423] = "", [3204] = "", [3207] = "" },
	[3203] = { [3142] = "", [3201] = "", [459] = "", [471] = "", [3289] = "", [3286] = "" },
	[3204] = { [3205] = "", [3201] = "", [3202] = "" },
	[3205] = { [3209] = "", [3204] = "", [3206] = "" },
	[3206] = { [3208] = "", [3209] = "", [3205] = "", [1852] = "", [1866] = "", [1859] = "" },
	[3207] = { [3201] = "", [3202] = "", [3208] = "" },
	[3208] = { [3209] = "", [3207] = "", [3206] = "" },
	[3209] = { [1845] = "", [3206] = "", [3205] = "", [1852] = "", [1859] = "", [3208] = "" },
	[3210] = { [3213] = "", [3237] = "", [3216] = "", [3231] = "", [3232] = "", [3233] = "", [3230] = "", [3218] = "" },
	[3211] = { [3213] = "Jump1", [1840] = "", [1839] = "", [1833] = "", [1832] = "", [3237] = "Jump1", [3212] = "" },
	[3212] = { [3213] = "Jump1", [1831] = "", [3211] = "", [1838] = "", [1832] = "", [3236] = "Jump1", [1839] = "" },
	[3213] = { [3237] = "", [3236] = "", [3212] = "", [3210] = "MultiJump", [3230] = "Jump", [3211] = "" },
	[3214] = { [3215] = "Jump1", [3217] = "MultiJump" },
	[3215] = { [3214] = "", [3237] = "", [3216] = "MultiJump", [3293] = "" },
	[3216] = { [3237] = "", [3221] = "", [3211] = "", [3212] = "", [3210] = "", [3217] = "", [3215] = "", [3218] = "" },
	[3217] = { [3214] = "", [3216] = "Jump1", [3221] = "Jump1", [3215] = "", [3223] = "" },
	[3218] = { [3216] = "", [3221] = "", [3219] = "Jump1", [3224] = "", [3210] = "" },
	[3219] = { [3311] = "", [3222] = "", [3310] = "", [3220] = "", [3218] = "" },
	[3220] = { [3213] = "", [3216] = "", [3219] = "", [3310] = "", [3210] = "" },
	[3221] = { [3216] = "", [3217] = "", [3223] = "", [3224] = "", [3218] = "" },
	[3222] = { [3309] = "", [3221] = "", [3219] = "", [3310] = "", [3225] = "" },
	[3223] = { [3221] = "Jump1", [3224] = "", [3229] = "", [3217] = "", [3226] = "" },
	[3224] = { [3229] = "", [3221] = "Jump1", [3225] = "", [3223] = "", [3227] = "", [3218] = "Jump1" },
	[3225] = { [3222] = "Jump1", [3228] = "", [3227] = "", [3224] = "" },
	[3226] = { [3223] = "Jump1", [3227] = "", [3229] = "" },
	[3227] = { [3224] = "Jump1", [3229] = "", [3226] = "" },
	[3228] = { [3225] = "Jump1" },
	[3229] = { [3226] = "", [3223] = "Jump1", [3227] = "", [3224] = "Jump1" },
	[3230] = { [3213] = "", [3231] = "Jump1", [3210] = "MultiJump", [3235] = "", [3236] = "" },
	[3231] = { [3238] = "", [3210] = "Jump1", [3235] = "", [3232] = "", [3230] = "" },
	[3232] = { [3231] = "", [3210] = "Jump1", [3233] = "", [3238] = "", [3239] = "" },
	[3233] = { [3210] = "Jump1", [3240] = "", [3232] = "", [3234] = "" },
	[3234] = { [3233] = "" },
	[3235] = { [3238] = "", [3236] = "", [3231] = "Jump1", [3230] = "" },
	[3236] = { [3213] = "", [1831] = "", [3212] = "", [3237] = "", [3235] = "Jump1", [3230] = "Jump1" },
	[3237] = { [3213] = "", [3236] = "", [3211] = "", [3215] = "", [3293] = "", [1833] = "" },
	[3238] = { [3231] = "Jump1", [3232] = "Jump1", [3235] = "" },
	[3239] = { [3232] = "Jump1", [3240] = "" },
	[3240] = { [3233] = "Jump1", [3239] = "" },
	[3241] = { [1899] = "", [1900] = "", [2642] = "", [3242] = "", [2628] = "", [3243] = "", [3261] = "", [2641] = "" },
	[3242] = {
		[3244] = "",
		[2629] = "",
		[2644] = "",
		[2643] = "",
		[3241] = "",
		[1900] = "",
		[3245] = "",
		[2628] = "",
		[3243] = "",
	},
	[3243] = { [3244] = "", [1900] = "", [3252] = "", [3245] = "", [1893] = "", [3242] = "" },
	[3244] = {
		[2645] = "",
		[2629] = "",
		[2644] = "",
		[2643] = "",
		[3247] = "",
		[3246] = "",
		[2630] = "",
		[3245] = "",
		[2628] = "",
		[3242] = "",
		[3243] = "",
	},
	[3245] = { [3244] = "", [3242] = "", [3246] = "", [3253] = "", [3243] = "", [3252] = "", [3247] = "" },
	[3246] = {
		[3244] = "",
		[2645] = "",
		[2629] = "",
		[3249] = "",
		[2644] = "",
		[2631] = "",
		[3247] = "",
		[2630] = "",
		[3245] = "",
		[3248] = "",
		[2646] = "",
	},
	[3247] = { [3244] = "", [3254] = "", [3246] = "", [3249] = "", [3245] = "", [3253] = "", [3252] = "", [3248] = "" },
	[3248] = {
		[2645] = "",
		[3249] = "",
		[3250] = "",
		[2632] = "",
		[2631] = "",
		[3247] = "",
		[3246] = "",
		[2647] = "",
		[2630] = "",
		[3251] = "",
		[2646] = "",
	},
	[3249] = { [3253] = "", [3247] = "", [3246] = "", [3248] = "", [3250] = "", [3254] = "", [3251] = "" },
	[3250] = {
		[3251] = "",
		[3256] = "",
		[2648] = "",
		[2632] = "",
		[2649] = "",
		[2647] = "",
		[3248] = "",
		[3255] = "",
		[2633] = "",
		[3249] = "",
	},
	[3251] = { [3254] = "", [3249] = "", [3248] = "", [3250] = "", [3260] = "", [3255] = "" },
	[3252] = { [3253] = "", [3247] = "", [1893] = "", [3243] = "", [3245] = "" },
	[3253] = { [1932] = "", [3247] = "", [3252] = "", [3249] = "", [3245] = "", [3254] = "", [1934] = "", [1933] = "" },
	[3254] = { [3253] = "", [3247] = "", [3249] = "", [1934] = "", [1932] = "", [3251] = "", [1933] = "" },
	[3255] = { [3251] = "", [3256] = "", [3250] = "", [3260] = "", [3257] = "Jump1" },
	[3256] = { [3250] = "", [3255] = "", [3257] = "Jump1", [3259] = "Jump1" },
	[3257] = { [3256] = "", [3258] = "", [3255] = "", [3260] = "", [3259] = "" },
	[3258] = { [2352] = "", [3257] = "", [2806] = "", [2349] = "", [2805] = "", [2649] = "", [3259] = "" },
	[3259] = { [3257] = "", [2648] = "", [3258] = "", [3256] = "", [2649] = "", [2806] = "" },
	[3260] = { [3255] = "", [3257] = "Jump1", [3251] = "" },
	[3261] = { [3241] = "", [3262] = "" },
	[3262] = { [3263] = "", [2638] = "", [1888] = "", [3281] = "", [3261] = "", [3266] = "" },
	[3263] = { [3298] = "", [2638] = "", [3275] = "", [2623] = "", [3297] = "", [2653] = "", [3264] = "", [3280] = "" },
	[3264] = { [3263] = "", [2668] = "", [3280] = "", [2683] = "", [2653] = "", [3298] = "", [3265] = "" },
	[3265] = { [3297] = "", [3264] = "Jump", [2528] = "" },
	[3266] = { [3282] = "", [3281] = "", [3262] = "", [3267] = "" },
	[3267] = { [3282] = "", [3266] = "", [3268] = "" },
	[3268] = { [3284] = "", [3269] = "", [3302] = "", [3283] = "", [3285] = "", [3267] = "" },
	[3269] = { [3270] = "", [3283] = "", [3302] = "", [3284] = "", [3285] = "", [3268] = "" },
	[3270] = { [3271] = "", [3288] = "Jump", [3272] = "", [3269] = "" },
	[3271] = { [3270] = "", [3286] = "", [3209] = "", [3289] = "", [3206] = "", [3204] = "", [3272] = "" },
	[3272] = { [3270] = "", [3286] = "", [3287] = "Jump", [3271] = "", [3289] = "", [3288] = "Jump" },
	[3273] = { [3288] = "", [3287] = "", [3274] = "" },
	[3274] = { [3275] = "Jump", [3273] = "" },
	[3275] = { [3263] = "", [519] = "", [3280] = "", [3298] = "", [3279] = "", [3276] = "", [543] = "", [531] = "" },
	[3276] = { [3298] = "", [3275] = "", [3299] = "", [2506] = "", [2507] = "", [2505] = "", [2508] = "" },
	[3277] = { [3278] = "" },
	[3278] = { [3279] = "", [3277] = "" },
	[3279] = { [3278] = "", [3275] = "Jump", [3280] = "" },
	[3280] = { [3263] = "", [3264] = "", [3275] = "Jump", [3279] = "" },
	[3281] = { [3263] = "", [3266] = "", [3284] = "", [3283] = "", [3262] = "", [3282] = "" },
	[3282] = { [3281] = "", [3266] = "", [3283] = "", [3284] = "", [3267] = "" },
	[3283] = { [3281] = "", [3282] = "", [3284] = "", [3268] = "", [3269] = "" },
	[3284] = {
		[3281] = "",
		[3282] = "",
		[3269] = "",
		[1874] = "",
		[1888] = "",
		[3285] = "",
		[3283] = "",
		[1881] = "",
		[3268] = "",
	},
	[3285] = { [1874] = "", [3268] = "", [1867] = "", [3284] = "", [1881] = "", [3269] = "" },
	[3286] = { [3142] = "", [3287] = "Jump", [3271] = "", [3272] = "", [3203] = "" },
	[3287] = { [3288] = "", [3273] = "", [3286] = "", [3272] = "" },
	[3288] = { [3270] = "", [3287] = "", [3273] = "", [3272] = "" },
	[3289] = { [3142] = "", [3271] = "", [3205] = "", [3272] = "", [3203] = "", [3208] = "" },
	[3290] = { [3291] = "", [1965] = "", [1961] = "", [3292] = "", [1956] = "" },
	[3291] = { [1965] = "", [3290] = "", [3304] = "", [1973] = "", [1969] = "" },
	[3292] = { [2024] = "", [2031] = "", [3290] = "", [2038] = "", [2018] = "", [2017] = "", [2039] = "" },
	[3293] = { [3215] = "", [1833] = "", [3237] = "" },
	[3294] = { [3295] = "", [2023] = "" },
	[3295] = { [3294] = "", [2022] = "", [3296] = "" },
	[3296] = { [3295] = "", [2021] = "" },
	[3297] = { [3263] = "", [3298] = "", [152] = "", [2537] = "", [2528] = "", [3265] = "" },
	[3298] = { [3276] = "", [3275] = "", [3297] = "", [3264] = "", [3263] = "" },
	[3299] = { [3276] = "", [543] = "", [2504] = "", [531] = "" },
	[3300] = { [3301] = "" },
	[3301] = { [3300] = "", [3302] = "" },
	[3302] = { [3268] = "", [3269] = "", [3301] = "" },
	[3303] = { [3304] = "", [3305] = "" },
	[3304] = { [3303] = "", [1965] = "", [3291] = "" },
	[3305] = { [3303] = "", [1956] = "", [1961] = "" },
	[3306] = { [3311] = "", [3218] = "" },
	[3307] = { [3306] = "Reset" },
	[3308] = { [3307] = "Reset", [3309] = "" },
	[3309] = { [3222] = "", [3308] = "", [3310] = "" },
	[3310] = { [3222] = "", [3220] = "", [3309] = "", [3219] = "" },
	[3311] = { [3306] = "", [3219] = "" },
	[3312] = { [3321] = "", [3145] = "", [3313] = "", [3320] = "" },
	[3313] = { [3146] = "", [3312] = "", [1576] = "", [3320] = "", [3321] = "", [3145] = "", [3314] = "", [3322] = "" },
	[3314] = {
		[3146] = "",
		[3322] = "",
		[3323] = "",
		[1583] = "",
		[3313] = "",
		[1576] = "",
		[3321] = "",
		[3145] = "",
		[3315] = "",
	},
	[3315] = {
		[3146] = "",
		[3322] = "",
		[3323] = "",
		[1583] = "",
		[1586] = "",
		[3324] = "",
		[1576] = "",
		[3316] = "",
		[3314] = "",
		[1585] = "",
	},
	[3316] = {
		[3146] = "",
		[3144] = "",
		[3324] = "",
		[3323] = "",
		[3325] = "",
		[1586] = "",
		[1585] = "",
		[3317] = "",
		[3315] = "",
	},
	[3317] = {
		[3144] = "",
		[3316] = "",
		[408] = "",
		[422] = "",
		[421] = "",
		[3325] = "",
		[423] = "",
		[3326] = "",
		[3324] = "",
	},
	[3320] = { [3312] = "", [3313] = "", [3321] = "", [3328] = "", [3329] = "" },
	[3321] = { [3322] = "", [3312] = "", [3313] = "", [3320] = "", [3328] = "", [3330] = "", [3314] = "", [3329] = "" },
	[3322] = { [3329] = "", [3331] = "", [3313] = "", [3323] = "", [3321] = "", [3330] = "", [3314] = "", [3315] = "" },
	[3323] = { [3316] = "", [3331] = "", [3324] = "", [3322] = "", [3332] = "", [3330] = "", [3314] = "", [3315] = "" },
	[3324] = { [3316] = "", [3331] = "", [3332] = "", [3325] = "", [3323] = "", [3317] = "", [3333] = "", [3315] = "" },
	[3325] = { [3334] = "", [3317] = "", [3333] = "", [3324] = "", [3332] = "", [3316] = "", [3326] = "" },
	[3326] = {
		[409] = "",
		[3317] = "",
		[3335] = "",
		[434] = "",
		[3334] = "",
		[422] = "",
		[421] = "",
		[3325] = "",
		[423] = "",
		[3333] = "",
	},
	[3328] = { [3336] = "", [3320] = "", [3321] = "", [3337] = "", [3329] = "" },
	[3329] = { [3322] = "", [3337] = "", [3336] = "", [3320] = "", [3321] = "", [3330] = "", [3328] = "", [3338] = "" },
	[3330] = { [3339] = "", [3331] = "", [3338] = "", [3322] = "", [3321] = "", [3337] = "", [3323] = "", [3329] = "" },
	[3331] = { [3332] = "", [3340] = "", [3339] = "", [3322] = "", [3323] = "", [3330] = "", [3324] = "", [3338] = "" },
	[3332] = { [3341] = "", [3331] = "", [3340] = "", [3324] = "", [3323] = "", [3339] = "", [3333] = "", [3325] = "" },
	[3333] = { [3324] = "", [3340] = "", [3341] = "", [3325] = "", [3332] = "", [3326] = "", [3334] = "", [3342] = "" },
	[3334] = { [3343] = "", [3341] = "", [3326] = "", [3325] = "", [3335] = "", [3333] = "", [3342] = "" },
	[3335] = { [422] = "", [3343] = "", [459] = "", [447] = "", [3326] = "", [434] = "", [3334] = "", [3342] = "" },
	[3336] = { [3345] = "", [3344] = "", [3337] = "", [3328] = "", [3329] = "" },
	[3337] = { [3346] = "", [3344] = "", [3336] = "", [3345] = "", [3329] = "", [3330] = "", [3328] = "", [3338] = "" },
	[3338] = { [3347] = "", [3331] = "", [3337] = "", [3345] = "", [3339] = "", [3330] = "", [3346] = "", [3329] = "" },
	[3339] = { [3347] = "", [3331] = "", [3348] = "", [3340] = "", [3332] = "", [3330] = "", [3346] = "", [3338] = "" },
	[3340] = { [3348] = "", [3331] = "", [3349] = "", [3347] = "", [3332] = "", [3339] = "", [3341] = "", [3333] = "" },
	[3341] = { [3348] = "", [3340] = "", [3334] = "", [3350] = "", [3332] = "", [3349] = "", [3333] = "", [3342] = "" },
	[3342] = { [3351] = "", [3334] = "", [3333] = "", [3350] = "", [3335] = "", [3349] = "", [3341] = "", [3343] = "" },
	[3343] = {
		[435] = "",
		[3335] = "",
		[3334] = "",
		[3208] = "",
		[447] = "",
		[459] = "",
		[3350] = "",
		[3205] = "",
		[3351] = "",
		[3207] = "",
		[3342] = "",
	},
	[3344] = { [3336] = "", [3345] = "", [3353] = "", [3337] = "", [3352] = "" },
	[3345] = { [3352] = "", [3354] = "", [3336] = "", [3346] = "", [3353] = "", [3337] = "", [3344] = "", [3338] = "" },
	[3346] = { [3347] = "", [3354] = "", [3355] = "", [3345] = "", [3353] = "", [3337] = "", [3339] = "", [3338] = "" },
	[3347] = { [3348] = "", [3340] = "", [3356] = "", [3354] = "", [3355] = "", [3339] = "", [3346] = "", [3338] = "" },
	[3348] = { [3347] = "", [3340] = "", [3357] = "", [3356] = "", [3355] = "", [3339] = "", [3341] = "", [3349] = "" },
	[3349] = { [3348] = "", [3340] = "", [3357] = "", [3350] = "", [3358] = "", [3356] = "", [3341] = "", [3342] = "" },
	[3350] = { [3359] = "", [3357] = "", [3351] = "", [3343] = "", [3358] = "", [3349] = "", [3341] = "", [3342] = "" },
	[3351] = {
		[435] = "",
		[3205] = "",
		[3343] = "",
		[3208] = "",
		[3206] = "",
		[459] = "",
		[3350] = "",
		[3358] = "",
		[447] = "",
		[3359] = "",
		[3342] = "",
	},
	[3352] = { [3345] = "", [3353] = "", [3361] = "", [3344] = "", [3360] = "" },
	[3353] = { [3360] = "", [3354] = "", [3362] = "", [3345] = "", [3361] = "", [3346] = "", [3344] = "", [3352] = "" },
	[3354] = { [3347] = "", [3361] = "", [3362] = "", [3345] = "", [3353] = "", [3363] = "", [3346] = "", [3355] = "" },
	[3355] = { [3347] = "", [3354] = "", [3362] = "", [3364] = "", [3363] = "", [3356] = "", [3346] = "", [3348] = "" },
	[3356] = { [3348] = "", [3357] = "", [3365] = "", [3363] = "", [3355] = "", [3349] = "", [3364] = "", [3347] = "" },
	[3357] = { [3348] = "", [3366] = "", [3365] = "", [3350] = "", [3358] = "", [3349] = "", [3364] = "", [3356] = "" },
	[3358] = { [3367] = "", [3357] = "", [3365] = "", [3350] = "", [3366] = "", [3349] = "", [3351] = "", [3359] = "" },
	[3359] = { [3206] = "", [3366] = "", [459] = "", [3350] = "", [3358] = "", [3351] = "", [447] = "", [3367] = "" },
	[3360] = { [3392] = "", [3368] = "", [3353] = "", [3361] = "", [3352] = "" },
	[3361] = {
		[3392] = "",
		[3352] = "",
		[3354] = "",
		[3362] = "",
		[3360] = "",
		[3353] = "",
		[3393] = "",
		[3368] = "",
		[3370] = "",
	},
	[3362] = { [3393] = "", [3354] = "", [3370] = "", [3371] = "", [3361] = "", [3363] = "", [3355] = "", [3353] = "" },
	[3363] = { [3370] = "", [3354] = "", [3362] = "", [3371] = "", [3355] = "", [3356] = "", [3364] = "", [3372] = "" },
	[3364] = { [3373] = "", [3357] = "", [3356] = "", [3371] = "", [3355] = "", [3365] = "", [3363] = "", [3372] = "" },
	[3365] = { [3373] = "", [3357] = "", [3374] = "", [3366] = "", [3358] = "", [3356] = "", [3364] = "", [3372] = "" },
	[3366] = { [3373] = "", [3357] = "", [3374] = "", [3367] = "", [3358] = "", [3365] = "", [3375] = "", [3359] = "" },
	[3367] = { [3374] = "", [3366] = "", [3358] = "", [3206] = "", [3375] = "", [3359] = "" },
	[3368] = { [3376] = "", [3393] = "", [3360] = "", [3361] = "", [3392] = "", [3377] = "" },
	[3370] = { [3379] = "", [3378] = "", [3362] = "", [3377] = "", [3361] = "", [3363] = "", [3393] = "", [3371] = "" },
	[3371] = { [3379] = "", [3378] = "", [3370] = "", [3380] = "", [3362] = "", [3363] = "", [3364] = "", [3372] = "" },
	[3372] = { [3373] = "", [3381] = "", [3380] = "", [3371] = "", [3379] = "", [3363] = "", [3364] = "", [3365] = "" },
	[3373] = { [3382] = "", [3374] = "", [3380] = "", [3366] = "", [3381] = "", [3365] = "", [3364] = "", [3372] = "" },
	[3374] = { [3373] = "", [3381] = "", [3383] = "", [3366] = "", [3367] = "", [3365] = "", [3375] = "", [3382] = "" },
	[3375] = { [3198] = "", [3374] = "", [3366] = "", [3367] = "", [3206] = "", [1866] = "", [3383] = "", [3382] = "" },
	[3376] = { [3392] = "", [3368] = "", [3377] = "", [3385] = "", [3384] = "" },
	[3377] = { [3392] = "", [3376] = "", [3370] = "", [3386] = "", [3378] = "", [3385] = "", [3384] = "", [3368] = "" },
	[3378] = { [3379] = "", [3387] = "", [3370] = "", [3377] = "", [3386] = "", [3385] = "", [3371] = "" },
	[3379] = { [3387] = "", [3378] = "", [3380] = "", [3371] = "", [3388] = "", [3386] = "", [3370] = "", [3372] = "" },
	[3380] = { [3379] = "", [3381] = "", [3388] = "", [3371] = "", [3389] = "", [3387] = "", [3373] = "", [3372] = "" },
	[3381] = { [3373] = "", [3374] = "", [3380] = "", [3390] = "", [3388] = "", [3389] = "", [3372] = "", [3382] = "" },
	[3382] = { [3373] = "", [3383] = "", [3390] = "", [3389] = "", [3381] = "", [3375] = "", [3374] = "" },
	[3383] = { [3198] = "", [3374] = "", [3211] = "", [3390] = "", [1866] = "", [3375] = "", [3382] = "" },
	[3384] = { [3385] = "", [3376] = "", [3377] = "" },
	[3385] = { [3376] = "", [3386] = "", [3377] = "", [3384] = "", [3378] = "" },
	[3386] = { [3387] = "", [3378] = "", [3377] = "", [3385] = "", [3379] = "" },
	[3387] = { [3379] = "", [3378] = "", [3386] = "", [3380] = "", [3388] = "" },
	[3388] = { [3379] = "", [3381] = "", [3380] = "", [1846] = "", [3389] = "", [3387] = "", [1853] = "" },
	[3389] = {
		[3388] = "",
		[3200] = "",
		[3381] = "",
		[3380] = "",
		[1846] = "",
		[1853] = "",
		[1852] = "",
		[3390] = "",
		[3382] = "",
	},
	[3390] = { [3198] = "", [3383] = "", [3389] = "", [3200] = "", [3381] = "", [1866] = "", [1853] = "", [3382] = "" },
	[3392] = { [3376] = "", [3368] = "", [3377] = "", [3361] = "", [3394] = "", [3360] = "" },
	[3393] = { [3370] = "", [3361] = "", [3394] = "", [3368] = "", [3362] = "" },
	[3394] = { [3393] = "", [3392] = "" },
	[3395] = { [3177] = "DropWait" },
	[3396] = { [3415] = "", [929] = "", [1036] = "", [3398] = "", [930] = "", [3397] = "" },
	[3397] = { [3415] = "", [3396] = "", [3416] = "" },
	[3398] = { [3415] = "", [3396] = "", [929] = "" },
	[3399] = { [3170] = "", [3400] = "", [3169] = "", [3173] = "", [3171] = "", [3403] = "" },
	[3400] = { [3416] = "", [3401] = "", [3403] = "", [3402] = "", [3404] = "", [3399] = "" },
	[3401] = { [3418] = "", [3402] = "", [3403] = "", [3400] = "" },
	[3402] = { [3417] = "", [939] = "", [937] = "", [3400] = "", [938] = "", [3401] = "", [3404] = "", [3403] = "" },
	[3403] = { [3402] = "", [3400] = "", [3405] = "Jump", [3401] = "", [3404] = "", [3399] = "" },
	[3404] = { [3417] = "", [3402] = "", [3400] = "", [3403] = "" },
	[3405] = { [3406] = "Jump", [3400] = "", [3401] = "", [3399] = "", [3403] = "" },
	[3406] = { [3405] = "", [3407] = "" },
	[3407] = { [3406] = "", [3408] = "DiamondGlider" },
	[3408] = { [460] = "", [3409] = "", [472] = "", [1506] = "", [424] = "", [1503] = "", [436] = "", [448] = "" },
	[3409] = { [3408] = "", [3410] = "Diamond1" },
	[3410] = { [3409] = "Diamond3", [3411] = "" },
	[3411] = { [3412] = "Diamond1", [3410] = "" },
	[3412] = { [3411] = "Diamond3", [3413] = "" },
	[3413] = { [3412] = "", [3414] = "Diamond1" },
	[3414] = { [3413] = "Diamond2" },
	[3415] = { [3416] = "", [3398] = "", [3397] = "", [3396] = "" },
	[3416] = { [3415] = "", [3397] = "", [3400] = "Jump" },
	[3417] = { [925] = "", [3402] = "Jump", [3418] = "" },
	[3418] = { [3401] = "Jump", [939] = "", [938] = "", [3417] = "" },
	[3419] = { [1015] = "", [3421] = "", [3423] = "", [3427] = "", [3426] = "", [3420] = "" },
	[3420] = { [1003] = "", [1004] = "", [3419] = "" },
	[3421] = { [3429] = "", [3425] = "", [3427] = "", [3428] = "", [3426] = "" },
	[3422] = { [3424] = "", [3423] = "", [1018] = "Jump" },
	[3423] = { [3422] = "", [1017] = "Jump" },
	[3424] = { [3422] = "", [3425] = "" },
	[3425] = { [3421] = "", [3427] = "", [3426] = "", [3428] = "", [3424] = "Jump" },
	[3426] = { [3429] = "", [3421] = "", [3425] = "", [3427] = "", [1782] = "", [1787] = "", [1777] = "" },
	[3427] = { [3429] = "", [3421] = "", [3425] = "", [3428] = "", [1806] = "", [2999] = "", [3426] = "" },
	[3428] = { [3429] = "", [3421] = "", [3425] = "", [3427] = "", [1736] = "", [1734] = "", [1737] = "", [3000] = "" },
	[3429] = { [3428] = "", [3421] = "", [3426] = "", [3427] = "" },
	[3430] = { [3458] = "", [3457] = "", [3432] = "", [3431] = "Jump", [3434] = "", [947] = "" },
	[3431] = { [3433] = "", [1113] = "", [1157] = "", [3430] = "", [3432] = "", [1124] = "", [1135] = "", [1146] = "" },
	[3432] = { [3433] = "Jump", [3457] = "", [3458] = "", [3430] = "" },
	[3433] = { [1113] = "", [1135] = "", [3430] = "", [3432] = "", [3431] = "", [1102] = "", [1124] = "" },
	[3434] = { [3435] = "", [3430] = "" },
	[3435] = { [1201] = "Jump", [3434] = "", [3436] = "Night" },
	[3436] = { [3435] = "Night", [3437] = "" },
	[3437] = { [3436] = "", [3438] = "Night" },
	[3438] = { [3437] = "Night", [3439] = "" },
	[3439] = { [3438] = "", [3440] = "Night" },
	[3440] = { [3439] = "Night", [3441] = "" },
	[3441] = { [3440] = "", [3442] = "Night" },
	[3442] = { [3441] = "Night", [3443] = "" },
	[3443] = { [3442] = "", [3444] = "Night" },
	[3444] = { [3445] = "", [3443] = "Night" },
	[3445] = { [3446] = "Night", [3444] = "" },
	[3446] = { [3445] = "Night", [3447] = "" },
	[3447] = { [3448] = "Night", [3446] = "" },
	[3448] = { [3449] = "", [3447] = "Night" },
	[3449] = { [3450] = "Night", [3448] = "" },
	[3450] = { [3451] = "", [3449] = "Night" },
	[3451] = { [3452] = "Night", [3450] = "" },
	[3452] = { [3453] = "", [3451] = "Night" },
	[3453] = { [3452] = "", [3456] = "", [3454] = "" },
	[3454] = { [3453] = "", [3455] = "" },
	[3455] = { [3453] = "", [3454] = "" },
	[3456] = { [3457] = "" },
	[3457] = { [3458] = "", [936] = "", [3430] = "", [3432] = "", [947] = "", [925] = "" },
	[3458] = { [3457] = "", [936] = "", [3430] = "", [925] = "", [3459] = "Jump1", [947] = "", [3432] = "" },
	[3459] = { [3458] = "", [3460] = "" },
	[3460] = { [3463] = "", [3459] = "", [3462] = "", [3461] = "" },
	[3461] = { [3463] = "", [3462] = "" },
	[3462] = { [3463] = "", [3461] = "" },
	[3463] = { [3460] = "Jump", [3461] = "", [3462] = "" },
	[3464] = { [1153] = "", [1143] = "", [1110] = "", [1152] = "", [1097] = "", [1121] = "", [1098] = "", [1132] = "" },
	[3465] = { [2120] = "", [2085] = "", [2088] = "", [2080] = "", [2079] = "", [2082] = "" },
	[3466] = { [2841] = "", [2842] = "", [1993] = "", [1995] = "", [3467] = "Jump1" },
	[3467] = { [3466] = "", [2059] = "Jump1" },
	[3468] = { [2107] = "", [2103] = "", [2100] = "", [2148] = "CoconutJump", [2106] = "", [2059] = "" },
	[3469] = { [2148] = "CoconutJump", [2097] = "", [2094] = "", [2100] = "" },
	[3470] = { [2158] = "", [3471] = "", [3604] = "Jump1", [2148] = "", [3605] = "Jump1", [2159] = "", [2157] = "" },
	[3471] = { [3470] = "", [2148] = "", [3604] = "Jump1", [2157] = "", [3605] = "Jump1", [2159] = "", [2158] = "" },
	[3472] = { [2106] = "", [2103] = "", [2105] = "", [2100] = "", [2099] = "" },
	[3473] = {
		[814] = "",
		[2176] = "",
		[815] = "",
		[3478] = "",
		[3474] = "",
		[2173] = "",
		[816] = "",
		[3479] = "",
		[817] = "",
	},
	[3474] = { [3480] = "", [816] = "", [817] = "", [818] = "", [3479] = "", [3473] = "", [3478] = "", [3475] = "" },
	[3475] = { [3480] = "", [817] = "", [818] = "", [3481] = "", [3476] = "", [3479] = "", [3474] = "" },
	[3476] = { [3481] = "", [819] = "", [817] = "", [3480] = "", [3477] = "", [3482] = "", [818] = "", [3475] = "" },
	[3477] = { [3481] = "", [819] = "", [3476] = "", [3483] = "", [818] = "", [3482] = "" },
	[3478] = {
		[3485] = "",
		[2176] = "",
		[2177] = "",
		[3474] = "",
		[2174] = "",
		[3484] = "",
		[2173] = "",
		[3473] = "",
		[3479] = "",
		[2171] = "",
	},
	[3479] = { [3480] = "", [3486] = "", [3485] = "", [3484] = "", [3475] = "", [3473] = "", [3478] = "", [3474] = "" },
	[3480] = { [3481] = "", [3485] = "", [3487] = "", [3486] = "", [3476] = "", [3475] = "", [3479] = "", [3474] = "" },
	[3481] = { [3480] = "", [3488] = "", [3487] = "", [3486] = "", [3477] = "", [3482] = "", [3476] = "", [3475] = "" },
	[3482] = { [3481] = "", [3489] = "", [3488] = "", [3477] = "", [3483] = "", [3487] = "", [3476] = "" },
	[3483] = { [3489] = "", [3488] = "", [3540] = "", [3477] = "", [3482] = "" },
	[3484] = { [3490] = "", [3491] = "", [3485] = "", [2174] = "", [2171] = "", [2177] = "", [3479] = "", [3478] = "" },
	[3485] = { [3486] = "", [3491] = "", [3492] = "", [3490] = "", [3480] = "", [3484] = "", [3479] = "", [3478] = "" },
	[3486] = { [3480] = "", [3491] = "", [3487] = "", [3493] = "", [3492] = "", [3481] = "", [3479] = "", [3485] = "" },
	[3487] = { [3486] = "", [3494] = "", [3488] = "", [3493] = "", [3492] = "", [3482] = "", [3481] = "", [3480] = "" },
	[3488] = { [3481] = "", [3489] = "", [3487] = "", [3493] = "", [3495] = "", [3482] = "", [3494] = "", [3483] = "" },
	[3489] = { [3494] = "", [3488] = "", [3540] = "", [3495] = "", [3482] = "", [3483] = "" },
	[3490] = {
		[3484] = "",
		[3491] = "",
		[2168] = "",
		[2173] = "",
		[3496] = "",
		[3497] = "",
		[2174] = "",
		[2171] = "",
		[3485] = "",
	},
	[3491] = { [3490] = "", [3485] = "", [3492] = "", [3497] = "", [3496] = "", [3486] = "", [3484] = "", [3498] = "" },
	[3492] = { [3486] = "", [3491] = "", [3487] = "", [3493] = "", [3485] = "", [3497] = "", [3499] = "", [3498] = "" },
	[3493] = { [3486] = "", [3494] = "", [3492] = "", [3500] = "", [3487] = "", [3488] = "", [3499] = "", [3498] = "" },
	[3494] = { [3501] = "", [3489] = "", [3488] = "", [3493] = "", [3495] = "", [3500] = "", [3499] = "", [3487] = "" },
	[3495] = { [3494] = "", [3488] = "", [3501] = "", [3540] = "", [3500] = "", [3489] = "" },
	[3496] = { [3490] = "", [3491] = "", [3502] = "", [3497] = "", [3503] = "", [3604] = "", [2171] = "", [2173] = "" },
	[3497] = { [3496] = "", [3491] = "", [3492] = "", [3504] = "", [3503] = "", [3502] = "", [3490] = "", [3498] = "" },
	[3498] = { [3503] = "", [3491] = "", [3492] = "", [3497] = "", [3504] = "", [3505] = "", [3499] = "", [3493] = "" },
	[3499] = { [3506] = "", [3494] = "", [3492] = "", [3493] = "", [3504] = "", [3505] = "", [3500] = "", [3498] = "" },
	[3500] = { [3507] = "", [3494] = "", [3501] = "", [3493] = "", [3495] = "", [3505] = "", [3499] = "", [3506] = "" },
	[3501] = { [3494] = "", [3500] = "", [3495] = "", [3540] = "", [3507] = "", [3506] = "" },
	[3502] = { [3503] = "", [3508] = "", [3497] = "", [2168] = "", [3496] = "", [2171] = "", [3509] = "" },
	[3503] = { [3496] = "", [3508] = "", [3502] = "", [3497] = "", [3509] = "", [3510] = "", [3504] = "", [3498] = "" },
	[3504] = { [3503] = "", [3510] = "", [3509] = "", [3497] = "", [3511] = "", [3505] = "", [3499] = "", [3498] = "" },
	[3505] = { [3506] = "", [3512] = "", [3504] = "", [3500] = "", [3511] = "", [3510] = "", [3499] = "", [3498] = "" },
	[3506] = { [3512] = "", [3501] = "", [3500] = "", [3511] = "", [3505] = "", [3499] = "", [3507] = "" },
	[3507] = { [3595] = "Jump1", [3517] = "", [3501] = "", [3540] = "", [3512] = "", [3500] = "", [3506] = "" },
	[3508] = { [3513] = "", [3502] = "", [3604] = "", [2168] = "", [3514] = "", [3503] = "", [3509] = "" },
	[3509] = { [3503] = "", [3508] = "", [3502] = "", [3515] = "", [3514] = "", [3510] = "", [3513] = "", [3504] = "" },
	[3510] = { [3503] = "", [3516] = "", [3504] = "", [3514] = "", [3511] = "", [3505] = "", [3515] = "", [3509] = "" },
	[3511] = { [3517] = "", [3512] = "", [3504] = "", [3515] = "", [3516] = "", [3505] = "", [3510] = "", [3506] = "" },
	[3512] = { [3517] = "", [3507] = "", [3511] = "", [3505] = "", [3516] = "", [3506] = "" },
	[3513] = { [3514] = "", [3518] = "", [3604] = "", [3508] = "", [3519] = "", [2157] = "", [3509] = "" },
	[3514] = { [3513] = "", [3508] = "", [3519] = "", [3520] = "", [3518] = "", [3515] = "", [3510] = "", [3509] = "" },
	[3515] = { [3514] = "", [3521] = "", [3519] = "", [3520] = "", [3511] = "", [3516] = "", [3510] = "", [3509] = "" },
	[3516] = { [3517] = "", [3521] = "", [3520] = "", [3511] = "", [3510] = "", [3512] = "", [3515] = "" },
	[3517] = {
		[3525] = "",
		[3516] = "",
		[3512] = "",
		[3511] = "",
		[3507] = "",
		[3521] = "",
		[3586] = "Jump1",
		[3592] = "Jump1",
		[3529] = "",
	},
	[3518] = { [3514] = "", [3523] = "", [3522] = "", [3519] = "", [2158] = "", [3513] = "" },
	[3519] = {
		[3518] = "",
		[3515] = "",
		[3524] = "",
		[3513] = "",
		[3523] = "",
		[3522] = "",
		[3604] = "",
		[3514] = "",
		[3520] = "",
	},
	[3520] = { [3514] = "", [3525] = "", [3523] = "", [3519] = "", [3521] = "", [3515] = "", [3516] = "", [3524] = "" },
	[3521] = { [3517] = "", [3525] = "", [3520] = "", [3516] = "", [3515] = "", [3524] = "" },
	[3522] = { [2158] = "", [3518] = "", [3523] = "", [2154] = "", [3519] = "", [3527] = "", [3526] = "" },
	[3523] = { [3527] = "", [3518] = "", [3526] = "", [3522] = "", [3528] = "", [3519] = "", [3520] = "", [3524] = "" },
	[3524] = { [3525] = "", [3527] = "", [3523] = "", [3520] = "", [3521] = "", [3519] = "", [3528] = "", [3529] = "" },
	[3525] = { [3517] = "", [3520] = "", [3521] = "", [3528] = "", [3529] = "", [3524] = "" },
	[3526] = { [2158] = "", [3527] = "", [3522] = "", [3530] = "", [2154] = "", [3531] = "", [3523] = "" },
	[3527] = { [3532] = "", [3523] = "", [3526] = "", [3522] = "", [3528] = "", [3530] = "", [3531] = "", [3524] = "" },
	[3528] = { [3527] = "", [3523] = "", [3532] = "", [3525] = "", [3529] = "", [3531] = "", [3524] = "" },
	[3529] = { [3517] = "", [3525] = "", [3535] = "", [3528] = "", [3532] = "", [3572] = "Jump1", [3524] = "" },
	[3530] = { [3533] = "", [2150] = "", [3526] = "", [2158] = "", [3534] = "", [2154] = "", [3531] = "", [3527] = "" },
	[3531] = { [3533] = "", [3534] = "", [3530] = "", [3535] = "", [3528] = "", [3532] = "", [3527] = "", [3526] = "" },
	[3532] = { [3527] = "", [3535] = "", [3528] = "", [3534] = "", [3531] = "", [3529] = "" },
	[3533] = { [3537] = "", [2146] = "", [3530] = "", [2150] = "", [3534] = "", [3536] = "", [3531] = "", [2154] = "" },
	[3534] = { [3533] = "", [3530] = "", [3535] = "", [3537] = "", [3536] = "", [3531] = "", [3532] = "" },
	[3535] = { [3537] = "", [3532] = "", [3563] = "Jump1", [3534] = "", [3539] = "", [3531] = "", [3529] = "" },
	[3536] = { [3537] = "", [2146] = "", [3539] = "", [2154] = "", [3534] = "", [3538] = "", [2150] = "", [3533] = "" },
	[3537] = { [3533] = "", [3535] = "", [3534] = "", [3538] = "", [3539] = "", [3536] = "" },
	[3538] = { [3537] = "", [2146] = "", [3536] = "", [2150] = "", [3539] = "" },
	[3539] = { [3537] = "", [3538] = "", [3536] = "", [3535] = "" },
	[3540] = { [3489] = "", [3507] = "", [3495] = "", [3483] = "", [3501] = "" },
	[3541] = { [3542] = "", [1398] = "Jump1", [3554] = "", [3553] = "" },
	[3542] = { [1397] = "Jump1", [1398] = "Jump1", [3555] = "", [3554] = "", [3541] = "", [3543] = "", [3553] = "" },
	[3543] = { [3542] = "", [1397] = "Jump1", [3544] = "", [3556] = "", [3554] = "", [3555] = "" },
	[3544] = { [3557] = "", [3545] = "", [1397] = "Jump1", [1396] = "Jump1", [3556] = "", [3543] = "", [3555] = "" },
	[3545] = { [3557] = "", [1395] = "Jump1", [1396] = "Jump1", [3544] = "", [3556] = "", [3558] = "", [3546] = "" },
	[3546] = {
		[3557] = "",
		[3547] = "",
		[3545] = "",
		[1394] = "Jump1",
		[3558] = "",
		[1395] = "Jump1",
		[1396] = "Jump1",
		[3559] = "",
	},
	[3547] = {
		[1395] = "Jump1",
		[3546] = "",
		[3559] = "",
		[1393] = "Jump1",
		[3560] = "",
		[3558] = "",
		[1394] = "Jump1",
		[1396] = "Jump1",
		[3548] = "",
	},
	[3548] = {
		[1393] = "Jump1",
		[3547] = "",
		[1395] = "Jump1",
		[3560] = "",
		[3561] = "",
		[1394] = "Jump1",
		[3549] = "",
		[3559] = "",
	},
	[3549] = {
		[1394] = "Jump1",
		[1392] = "Jump1",
		[1393] = "Jump1",
		[3560] = "",
		[3561] = "",
		[3562] = "",
		[3550] = "",
		[3548] = "",
	},
	[3550] = {
		[3563] = "",
		[1392] = "Jump1",
		[1393] = "Jump1",
		[3551] = "",
		[3561] = "",
		[3562] = "",
		[3549] = "",
		[1391] = "Jump1",
	},
	[3551] = {
		[3563] = "",
		[3552] = "",
		[1393] = "Jump1",
		[1392] = "Jump1",
		[1391] = "Jump1",
		[3562] = "",
		[1390] = "Jump1",
		[3550] = "",
	},
	[3552] = { [3537] = "", [3551] = "", [3539] = "", [3534] = "", [3563] = "" },
	[3553] = { [3542] = "", [3541] = "", [3554] = "", [3564] = "" },
	[3554] = { [3542] = "", [3565] = "", [3564] = "", [3555] = "", [3541] = "", [3543] = "", [3553] = "" },
	[3555] = { [3542] = "", [3566] = "", [3564] = "", [3565] = "", [3544] = "", [3556] = "", [3543] = "", [3554] = "" },
	[3556] = { [3557] = "", [3545] = "", [3565] = "", [3544] = "", [3566] = "", [3543] = "", [3555] = "" },
	[3557] = { [3568] = "", [3566] = "", [3545] = "", [3544] = "", [3556] = "", [3558] = "", [3546] = "" },
	[3558] = { [3557] = "", [3547] = "", [3545] = "", [3569] = "", [3546] = "", [3568] = "", [3559] = "" },
	[3559] = { [3569] = "", [3547] = "", [3568] = "", [3560] = "", [3558] = "", [3546] = "", [3570] = "", [3548] = "" },
	[3560] = { [3571] = "", [3547] = "", [3569] = "", [3570] = "", [3561] = "", [3548] = "", [3549] = "", [3559] = "" },
	[3561] = { [3572] = "", [3570] = "", [3548] = "", [3560] = "", [3571] = "", [3562] = "", [3549] = "", [3550] = "" },
	[3562] = { [3563] = "", [3600] = "", [3571] = "", [3572] = "", [3551] = "", [3561] = "", [3549] = "", [3550] = "" },
	[3563] = { [3552] = "", [3535] = "", [3551] = "", [3562] = "", [3600] = "", [3550] = "" },
	[3564] = { [3565] = "", [3573] = "", [3555] = "", [3554] = "", [3553] = "" },
	[3565] = { [3574] = "", [3573] = "", [3564] = "", [3556] = "", [3566] = "", [3554] = "", [3555] = "" },
	[3566] = { [3557] = "", [3565] = "", [3574] = "", [3556] = "", [3573] = "", [3555] = "" },
	[3568] = { [3557] = "", [3577] = "", [3559] = "", [3576] = "", [3558] = "", [3569] = "" },
	[3569] = { [3578] = "", [3577] = "", [3568] = "", [3560] = "", [3558] = "", [3576] = "", [3570] = "", [3559] = "" },
	[3570] = { [3579] = "", [3577] = "", [3569] = "", [3560] = "", [3571] = "", [3561] = "", [3578] = "", [3559] = "" },
	[3571] = { [3579] = "", [3580] = "", [3578] = "", [3560] = "", [3561] = "", [3562] = "", [3570] = "", [3572] = "" },
	[3572] = { [3579] = "", [3562] = "", [3561] = "", [3571] = "", [3580] = "", [3600] = "", [3529] = "" },
	[3573] = { [3574] = "", [3565] = "", [3566] = "", [3581] = "", [3564] = "" },
	[3574] = { [3581] = "", [3565] = "", [3566] = "", [3573] = "" },
	[3576] = { [3583] = "", [3584] = "", [3568] = "", [3577] = "", [3569] = "" },
	[3577] = { [3583] = "", [3584] = "", [3568] = "", [3585] = "", [3570] = "", [3576] = "", [3578] = "", [3569] = "" },
	[3578] = { [3579] = "", [3584] = "", [3586] = "", [3585] = "", [3571] = "", [3577] = "", [3570] = "", [3569] = "" },
	[3579] = { [3572] = "", [3587] = "", [3586] = "", [3585] = "", [3571] = "", [3580] = "", [3578] = "", [3570] = "" },
	[3580] = { [3579] = "", [3587] = "", [3571] = "", [3600] = "", [3572] = "", [3586] = "" },
	[3581] = { [3574] = "", [3588] = "", [3573] = "" },
	[3583] = { [3590] = "", [3584] = "", [3589] = "", [3588] = "", [3576] = "", [3577] = "" },
	[3584] = { [3583] = "", [3590] = "", [3589] = "", [3585] = "", [3591] = "", [3576] = "", [3577] = "", [3578] = "" },
	[3585] = { [3579] = "", [3584] = "", [3592] = "", [3590] = "", [3586] = "", [3591] = "", [3578] = "", [3577] = "" },
	[3586] = { [3579] = "", [3587] = "", [3517] = "", [3585] = "", [3591] = "", [3580] = "", [3578] = "", [3592] = "" },
	[3587] = { [3579] = "", [3516] = "", [3520] = "", [3586] = "", [3580] = "", [3521] = "", [3524] = "" },
	[3588] = { [3583] = "", [3593] = "", [3581] = "", [3589] = "" },
	[3589] = { [3583] = "", [3590] = "", [3588] = "", [3594] = "", [3593] = "", [3584] = "" },
	[3590] = { [3583] = "", [3584] = "", [3595] = "", [3589] = "", [3591] = "", [3593] = "", [3594] = "", [3585] = "" },
	[3591] = { [3595] = "", [3584] = "", [3596] = "", [3585] = "", [3586] = "", [3594] = "", [3592] = "", [3590] = "" },
	[3592] = { [3595] = "", [3596] = "", [3585] = "", [3591] = "", [3517] = "", [3586] = "" },
	[3593] = { [3590] = "", [3589] = "", [3594] = "", [3597] = "", [3588] = "" },
	[3594] = { [3595] = "", [3593] = "", [3589] = "", [3591] = "", [3598] = "", [3597] = "", [3590] = "" },
	[3595] = { [3596] = "", [3507] = "", [3598] = "", [3594] = "", [3591] = "", [3592] = "", [3590] = "" },
	[3596] = { [3595] = "", [3501] = "", [3511] = "", [3500] = "", [3591] = "", [3516] = "", [3592] = "", [3506] = "" },
	[3597] = { [3594] = "", [3593] = "", [3599] = "", [3598] = "" },
	[3598] = { [3594] = "", [3599] = "", [3595] = "", [3597] = "" },
	[3599] = { [3597] = "", [3489] = "", [3488] = "", [3598] = "", [3500] = "", [3483] = "", [3494] = "", [3506] = "" },
	[3600] = {
		[3527] = "",
		[3535] = "",
		[3528] = "",
		[3572] = "",
		[3524] = "",
		[3563] = "",
		[3523] = "",
		[3532] = "",
		[3537] = "",
		[3534] = "",
		[3562] = "",
		[3531] = "",
		[3580] = "",
	},
	[3601] = { [868] = "", [865] = "", [867] = "", [3603] = "", [3602] = "", [866] = "" },
	[3602] = { [868] = "", [3601] = "", [867] = "", [3603] = "", [866] = "" },
	[3603] = { [3602] = "", [3601] = "" },
	[3604] = {
		[3470] = "",
		[3508] = "Jump1",
		[3471] = "",
		[3605] = "",
		[2168] = "",
		[3519] = "Jump1",
		[3513] = "Jump1",
		[2169] = "",
	},
	[3605] = { [3470] = "", [3471] = "", [3604] = "", [2168] = "", [3622] = "Jump1", [2169] = "" },
	[3606] = {
		[1439] = "",
		[1453] = "",
		[1445] = "",
		[1462] = "",
		[1438] = "",
		[1461] = "",
		[1437] = "",
		[1464] = "",
		[1463] = "",
		[1456] = "",
		[1448] = "",
	},
	[3607] = { [3608] = "", [1323] = "" },
	[3608] = { [1323] = "", [3609] = "", [3607] = "", [1334] = "" },
	[3609] = { [3608] = "", [1334] = "", [3610] = "", [1323] = "" },
	[3610] = { [1345] = "", [3609] = "", [1334] = "", [3611] = "" },
	[3611] = { [3612] = "", [1345] = "", [1334] = "", [3610] = "", [1356] = "" },
	[3612] = { [3613] = "", [1345] = "", [1356] = "", [1367] = "", [3611] = "" },
	[3613] = { [3612] = "", [1367] = "", [1356] = "", [3614] = "" },
	[3614] = { [3613] = "", [1356] = "", [1378] = "", [3615] = "", [1367] = "" },
	[3615] = { [1367] = "", [1389] = "", [1378] = "", [3614] = "", [3616] = "" },
	[3616] = { [3615] = "", [1389] = "", [1378] = "", [3617] = "" },
	[3617] = { [3616] = "", [1389] = "", [1378] = "", [3618] = "", [1400] = "" },
	[3618] = { [1400] = "", [1389] = "", [3617] = "" },
	[3619] = { [2845] = "", [2802] = "", [2796] = "", [2797] = "", [2798] = "" },
	[3620] = {
		[3621] = "",
		[2176] = "",
		[2061] = "",
		[2173] = "",
		[2073] = "",
		[2065] = "",
		[806] = "",
		[2069] = "",
		[2843] = "",
		[813] = "",
	},
	[3621] = { [2840] = "", [820] = "", [813] = "", [2070] = "", [806] = "", [3620] = "", [2843] = "", [2066] = "" },
	[3622] = { [3626] = "", [3627] = "", [2168] = "", [3623] = "", [3605] = "", [3625] = "" },
	[3623] = {
		[3624] = "",
		[2168] = "",
		[3622] = "",
		[2170] = "",
		[3627] = "",
		[3626] = "",
		[3625] = "",
		[2171] = "",
		[2173] = "",
	},
	[3624] = { [3625] = "", [2176] = "", [3627] = "", [2173] = "", [3623] = "", [3620] = "", [2170] = "" },
	[3625] = { [3626] = "", [2069] = "", [3624] = "", [2065] = "", [2061] = "", [3623] = "", [3622] = "", [2057] = "" },
	[3626] = { [2061] = "", [2065] = "", [3627] = "", [2062] = "", [3622] = "", [3623] = "", [3625] = "" },
	[3627] = { [3628] = "", [3624] = "", [3626] = "", [3622] = "", [3623] = "" },
	[3628] = { [2100] = "", [2056] = "", [3629] = "", [3627] = "Jump1" },
	[3629] = { [3630] = "", [3628] = "" },
	[3630] = { [2052] = "", [3629] = "", [3631] = "Jump1", [2051] = "", [2055] = "" },
	[3631] = {
		[2097] = "",
		[2052] = "",
		[2096] = "",
		[3632] = "Jump1",
		[3468] = "",
		[3630] = "",
		[2051] = "",
		[3633] = "",
	},
	[3632] = { [3634] = "", [1987] = "", [2096] = "", [2100] = "", [2047] = "", [2097] = "", [2103] = "", [3631] = "" },
	[3633] = { [3631] = "", [1987] = "", [3634] = "" },
	[3634] = { [1950] = "", [1946] = "", [1955] = "", [1954] = "", [3633] = "" },
	[3635] = { [2052] = "Jump1" },
	[3636] = { [3631] = "", [3632] = "" },
	[3637] = {
		[2489] = "",
		[3663] = "",
		[3641] = "",
		[3639] = "",
		[3642] = "",
		[2488] = "",
		[3643] = "",
		[3638] = "",
		[2487] = "",
	},
	[3638] = { [3641] = "", [3640] = "", [3637] = "" },
	[3639] = { [2489] = "", [3663] = "", [3637] = "", [2490] = "", [2488] = "", [3643] = "", [3642] = "", [2491] = "" },
	[3640] = {
		[678] = "",
		[698] = "",
		[3641] = "",
		[2489] = "",
		[668] = "",
		[2488] = "",
		[688] = "",
		[3638] = "",
		[708] = "",
	},
	[3641] = {
		[678] = "",
		[3640] = "",
		[688] = "",
		[648] = "",
		[2386] = "",
		[2489] = "",
		[658] = "",
		[668] = "",
		[3638] = "",
		[3637] = "",
		[2488] = "",
		[2487] = "",
	},
	[3642] = { [3663] = "", [3644] = "", [3637] = "", [3645] = "", [3639] = "", [3643] = "", [3647] = "", [3646] = "" },
	[3643] = { [3663] = "", [3644] = "", [3637] = "", [3645] = "", [3639] = "", [3647] = "", [3646] = "", [3642] = "" },
	[3644] = { [3646] = "", [3645] = "", [3647] = "", [3643] = "", [3642] = "" },
	[3645] = { [3644] = "", [3646] = "", [3647] = "", [3643] = "", [3642] = "" },
	[3646] = { [3644] = "", [3645] = "", [3647] = "", [3643] = "", [3649] = "Jump1", [3642] = "" },
	[3647] = { [3644] = "", [3646] = "", [3645] = "", [3648] = "Jump1", [3643] = "", [3642] = "" },
	[3648] = { [3647] = "", [3649] = "", [3651] = "", [3650] = "" },
	[3649] = { [3648] = "", [3651] = "", [3646] = "", [3650] = "" },
	[3650] = { [3648] = "", [3649] = "", [3652] = "Jump1", [3651] = "" },
	[3651] = { [3648] = "", [3649] = "", [3653] = "Jump1", [3650] = "" },
	[3652] = { [3654] = "", [3653] = "", [3655] = "", [3650] = "" },
	[3653] = { [3651] = "", [3652] = "", [3655] = "", [3654] = "" },
	[3654] = { [3652] = "", [3653] = "", [3655] = "", [3657] = "Jump1" },
	[3655] = { [3656] = "Jump1", [3653] = "", [3652] = "", [3654] = "" },
	[3656] = { [3659] = "", [3658] = "", [3655] = "", [3657] = "" },
	[3657] = { [3656] = "", [3658] = "", [3659] = "", [3654] = "" },
	[3658] = { [3656] = "", [3660] = "Jump1", [3659] = "", [3657] = "" },
	[3659] = { [3656] = "", [3658] = "", [3661] = "Jump1", [3657] = "" },
	[3660] = { [3658] = "", [3661] = "", [3662] = "" },
	[3661] = { [3659] = "", [3662] = "", [3660] = "" },
	[3662] = { [3663] = "", [3661] = "", [3660] = "" },
	[3663] = { [3637] = "", [3639] = "", [3643] = "", [2488] = "", [3642] = "" },
	[3664] = { [3665] = "" },
	[3665] = { [3664] = "", [3666] = "", [3671] = "" },
	[3666] = { [3668] = "", [3665] = "", [3671] = "", [3667] = "" },
	[3667] = { [3668] = "", [3666] = "", [3671] = "" },
	[3668] = { [3671] = "", [3666] = "", [3669] = "", [3667] = "" },
	[3669] = { [3668] = "", [3670] = "", [3671] = "" },
	[3670] = { [3669] = "" },
	[3671] = {
		[3668] = "",
		[3666] = "",
		[3673] = "",
		[3675] = "",
		[3672] = "Jump1",
		[3665] = "",
		[3669] = "",
		[3667] = "",
	},
	[3672] = { [3671] = "", [3674] = "", [3679] = "", [3676] = "" },
	[3673] = { [3671] = "", [3674] = "Jump1", [3678] = "" },
	[3674] = { [3673] = "", [3672] = "", [3679] = "" },
	[3675] = { [3671] = "", [3676] = "Jump1", [3677] = "" },
	[3676] = { [3679] = "", [3672] = "", [3675] = "" },
	[3677] = { [3679] = "", [3675] = "" },
	[3678] = { [3679] = "", [3673] = "" },
	[3679] = { [3678] = "", [3677] = "", [3676] = "", [3672] = "", [3674] = "" },
}
end a.bh=function()local ab=a.cache.bh if not ab then ab={c=aa()}a.cache.bh=ab end return ab.c end end do local function aa()
return {
	Requires35Bees = {
		{ From = 2048, To = 2105 },
		{ From = 2054, To = 2050 },
		{ From = 2053, To = 2050 },
		{ From = 2049, To = 2106 },
		{ From = 2049, To = 2050 },
		{ From = 2049, To = 2105 },
		{ From = 2059, To = 3468 },
	},
}
end a.bi=function()local ab=a.cache.bi if not ab then ab={c=aa()}a.cache.bi=ab end return ab.c end end do local function aa()
return {
	DecorationsDestroyed = { 3263, 3264, 3265 },
}
end a.bj=function()local ab=a.cache.bj if not ab then ab={c=aa()}a.cache.bj=ab end return ab.c end end do local function aa()
return {
	[2799] = {
		[1792] = "Treat Dispenser",
		[2743] = "20BeeGate",
		[3367] = "Mythic Meteor Shower",
		[577] = "Cactus Field",
		[685] = "Clover Field",
		[973] = "Mountain Top Field",
		[1737] = "Pineapple Patch",
		[1876] = "Rose Field",
		[570] = "Pumpkin Patch",
		[70] = "Bamboo Field",
		[777] = "Brown Bear",
		[2489] = "Star Hall",
		[361] = "Blue HQ",
		[2524] = "Strawberry Field",
		[411] = "Badge Guild",
		[326] = "Blue Flower Field",
		[1617] = "Honey Bee",
		[438] = "Pine Tree Forest",
		[3176] = "Polar Bear",
		[2426] = "Spider Field",
		[2584] = "Stump Field",
	},
	[2800] = {
		[1792] = "Treat Dispenser",
		[2743] = "20BeeGate",
		[3367] = "Mythic Meteor Shower",
		[577] = "Cactus Field",
		[685] = "Clover Field",
		[973] = "Mountain Top Field",
		[1737] = "Pineapple Patch",
		[1876] = "Rose Field",
		[570] = "Pumpkin Patch",
		[70] = "Bamboo Field",
		[777] = "Brown Bear",
		[2489] = "Star Hall",
		[361] = "Blue HQ",
		[2524] = "Strawberry Field",
		[411] = "Badge Guild",
		[326] = "Blue Flower Field",
		[1617] = "Honey Bee",
		[438] = "Pine Tree Forest",
		[3176] = "Polar Bear",
		[2426] = "Spider Field",
		[2584] = "Stump Field",
	},
	[2726] = { [1916] = "RedPortal" },
	[2801] = {
		[1792] = "Treat Dispenser",
		[2743] = "20BeeGate",
		[3367] = "Mythic Meteor Shower",
		[577] = "Cactus Field",
		[685] = "Clover Field",
		[973] = "Mountain Top Field",
		[1737] = "Pineapple Patch",
		[1876] = "Rose Field",
		[570] = "Pumpkin Patch",
		[70] = "Bamboo Field",
		[777] = "Brown Bear",
		[2489] = "Star Hall",
		[361] = "Blue HQ",
		[2524] = "Strawberry Field",
		[411] = "Badge Guild",
		[326] = "Blue Flower Field",
		[1617] = "Honey Bee",
		[438] = "Pine Tree Forest",
		[3176] = "Polar Bear",
		[2426] = "Spider Field",
		[2584] = "Stump Field",
	},
	[2798] = {
		[1792] = "Treat Dispenser",
		[2743] = "20BeeGate",
		[3367] = "Mythic Meteor Shower",
		[577] = "Cactus Field",
		[685] = "Clover Field",
		[973] = "Mountain Top Field",
		[1737] = "Pineapple Patch",
		[1876] = "Rose Field",
		[570] = "Pumpkin Patch",
		[70] = "Bamboo Field",
		[777] = "Brown Bear",
		[2489] = "Star Hall",
		[361] = "Blue HQ",
		[2524] = "Strawberry Field",
		[411] = "Badge Guild",
		[326] = "Blue Flower Field",
		[1617] = "Honey Bee",
		[438] = "Pine Tree Forest",
		[3176] = "Polar Bear",
		[2426] = "Spider Field",
		[2584] = "Stump Field",
	},
	[3075] = { [2252] = "YellowCannon" },
	[2861] = { [1782] = "Slingshot" },
	[3288] = { [714] = "BlueCannon" },
	[2725] = { [382] = "BluePortal" },
}
end a.bk=function()local ab=a.cache.bk if not ab then ab={c=aa()}a.cache.bk=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.h().State

const ae = a.a5()
const af = a.a6()
const ag = a.a9()
const ah = a.bg()

const ai = a.C()
const aj = ai.HorizontalDistanceSquared
const ak = ai.Stopped
const b = ai.InAir
const c = ai.Jump
const d = ai.WalkTo

const e = a.a()
const f = e.WaitWhile
const g = e.LocalPlayer











const h= a.a8()
const i = (a.bh() )
const j = (a.bi() )
const k = (a.bj() )
const l = (a.bk() )

local m = false

const function n(o, p)
	for q, r in o do
		const s = i[q]

		for t, u in r do
			s[t] = if p then u else nil
		end
	end
end

const function o(
	p,
	q,
	r,
	s,
	t
)	
if not t then
		const u = r == true
		if m ~= u then
			m = u
			n(l, u)
		end
	end

	const u = s or h
	const v = t or i
	const w = if not t then af(j, k) else nil

	
	const x, y = ag(p, q, u, w and w.Nodes)
	if not x or not y then return nil end
	

	const z = if r and not t then l else nil
	return ae(u, v, x, y, p, q, z, w)
end

const function p(q, r, s)	
const t = ac.Character
	const u = ac.Humanoid
	const v = ac.Root

	
	ai.WaitUntilLanded(t, u)
	if ak(u) then return false end
	

	const w = s or o(v.Position, q, ad.cannon)
	if not w then
		const x = ac.Notify		
x("No path found", r or "<no name>", { Type = "error" })

		if aj(v.Position, g.SpawnPos.Value.Position) > 81 then
			u.Health = 0
			g.CharacterAdded:Wait()
		end

		task.wait(1)
		return false
	end

	const x = nil
	


const y = if x then x.Draw(v.Position, w) else nil
	local z = true

	for A, B in w do
		if ak(u) then
			z = false
			break
		end

		const C = B.Label
		const D = C == "Jump" or C == "Jump1"

		if C ~= "" and not D then
			if ah(C, B.Position) == false then
				z = false
				break
			end
		else
			const E = B.Position
			const F = v.Position.Y

			if D then
				if C == "Jump1" and u.WalkSpeed > 55 then
					task.wait(0.1)
				end

				local G
				
f(function()
					G = aj(v.Position, E)
					return G > 16 and not ak(u) and b(t, u)
				end, 4)

				if ak(u) then
					z = false
					break
				end

				if G > 16 or math.abs(F - E.Y) > 2 then
					c()
				end
			end

			const G = w[A + 1]
			if not d(u, v, E, 4, false, G and G.Position, F) then
				z = false
				break
			end
		end
	end

	if x then
		x.Clear(y)
	end
	return z
end

return {
	GetPath = o,
	Pathfind = p,
}
end a.bl=function()local ab=a.cache.bl if not ab then ab={c=aa()}a.cache.bl=ab end return ab.c end end do local function aa()a.b()

const ac = a.v().Items

const ad = a.f()
const ae = ad.Context

const af = a.a()
const ag = af.RunService
const ah = af.LocalPlayer
const ai = af.WaitWhile

const aj = a.d()
const ak = a.a4()

const b = a.bl().Pathfind
const c = a.C()
const d = c.Stopped

const e = a.y()
const f = e.DoDialog
const g = e.Dialog

const h = 500
const i = Vector3.new(-2, 0, 8)

const j = RaycastParams.new()
j.FilterDescendantsInstances = { workspace.Cave }
j.FilterType = Enum.RaycastFilterType.Include

local k
local l





const function m(n, o, p, q)	
if o == "Glue Dispenser" or o == "Gummy Mask" or o == "Gummyballer" then
		return l(n)
	end

	if not q and (ad.Root.Position - n).Magnitude > 9 and not k() then
		return false
	end

	const r = ad.Root
	if (r.Position - n).Magnitude > 9 then
		if not b(n, o, p) then
			return false
		end

		ai(function()
			return r.AssemblyLinearVelocity.Magnitude > 0.1
		end, 2)

		if (r.Position - n).Magnitude > 9 then
			return false
		end
	end
	return true
end


l = function(n)	
const o = ad.Character
	const p = ad.Humanoid
	const q = ad.Root

	if (q.Position - n).Magnitude > h then
		const r = workspace.Toys:FindFirstChild"Gummy Bee Claimer"		
const s = if r then r:FindFirstChild"Platform"else nil

		if
			not s
			or not s:IsA"BasePart"			
or not m(s.Position + i, "Gummy Bee Claimer", nil, true)
		then
			return false
		end

		const t = workspace:GetServerTimeNow()
		const u = aj.Cache().PlayerActiveTimes.Gumdrops
		local v = if type(u) == "number" then math.clamp(2 - (t - u), 0, 2) else 0

		while v > 0 and not d(p) do
			v -= ag.Heartbeat:Wait()
		end

		if not c.WaitUntilLanded(o, p) then
			return false
		end

		c.Jump()
		const w = os.clock() + 4

		while not ac.GummyBee and os.clock() < w and ag.Heartbeat:Wait() do
			if d(p) then
				return false
			end
		end

		aj.Event.PlayerActivesCommand{
			Name = "Gumdrops",
		}
		
if
			not ai(function()
				return not d(p) and (q.Position - n).Magnitude > h
			end, 4) or d(p)
		then
			return false
		end

		if not c.WaitUntilLanded(o, p) then
			return false
		end
	end

	return c.WalkTo(p, q, n, 8, true)
end

k = function()	
if (ad.Root.Position - ak.GummyBearShop).Magnitude >= h then
		return true
	end

	if table.find(aj.Cache().Accessories, "Gummy Mask") then
		const n = workspace.NPCs["Gummy Bear"]
		if not m(n.Platform.Position, "Gummy Bear", nil, true) then
			return false
		end

		
		aj.Button("NPCs", nil, ah, n)
		const o = ai(function() return not g.Visible end, 4)
		

		if not o then
			return false
		end

		const p = ad.Root
		const q = f()

		if not q then
			return false
		end

		if
			not ai(function()
				return (p.Position - n.Platform.Position).Magnitude < h
			end, 4)
		then
			return false
		end
	else
		ad.Humanoid.Health = 0
		ah.CharacterAdded:Wait()
		task.wait(1)
	end

	return not ae.Cancelled
end

const n = {
	"Cloud Boost",
	"Cloud Boost+",
}

const function o(
	p,
	q,
	r,
	s,
	t,
	u,
	v,
	w
)	
const x = ad.Root
	const y = ad.Humanoid

	const z = q * q
	const A = os.clock()

	local B, C = x.Position	
local D = 0

	while true do
		if ae.Cancelled or ae.Cancelled2 or r and s and not r[s] then
			return false
		end

		const E = x.Position
		const F = if v then p.Position else p

		const G = F.X - E.X
		const H = F.Z - E.Z
		const I = G * G + H * H

		if I < z then
			if w then
				const J = os.time()
				for K, L in n do
					const M = aj.GetBuffInfo(L)
					if M and J - M < 1 then
						w = nil
						break
					end
				end

				if not (C and I > 9) then
					C = nil
					ag.Heartbeat:Wait()
					continue
				end
			else
				if u and s then
					ac.PreciseCollected[s] = true
				elseif t and r and s then
					r[s] = nil
				end

				return true
			end
		end

		C = true
		y:Move(Vector3.new(G, 0, H).Unit, false)
		const J = ag.PreRender:Wait()

		if os.clock() - A > 0.2 and (x.Position - B).Magnitude < 0.1 then
			D += J
			if D > 0.1 then
				return false
			end
		else
			B = x.Position
			D = 0
		end
	end
end

return {
	Move = m,
	GummyLeave = k,
	FarmParticle = o,
}
end a.bm=function()local ab=a.cache.bm if not ab then ab={c=aa()}a.cache.bm=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.a()

const ad = ac.RunService
const ae = ac.LocalPlayer

const af = ac.WaitWhile
const ag = a.d()
.Button
const ah = a.bm().Move


const function ai(aj)	
const ak = (workspace.Honeycombs:FindFirstChild(`Hive{aj}`) )
	
if ak and not ak.Owner.Value then
		for b = 1, 4 do
			if ae:FindFirstChild"Honeycomb"then
				return true
			end
			if ak.Owner.Value then
				break
			end

			if ab.Humanoid.Health == 0 then
				ae.CharacterAdded:Wait()
				task.wait(1)
			end

			table.clear(ab.Context)
			const c = ak.Platform.Value

			if c and ah(ak.patharrow.Base.Position, `Hive{aj}`) then
				const d, e = ag("Hives", true, ae, c)

				if d == "Claim Hive" and e ~= "Red" then
					ag("Hives", nil, ae, c)

					af(function()
						return not ae:FindFirstChild"Honeycomb"					
end, 4)

					if ae:FindFirstChild"Honeycomb"then
						return true
					end
				end
			end
		end
	end
	return false
end

return function()
	if _G.disable_hive then
		return
	end

	const aj = _G.hive
	local ak, b, c = 6, 1, -1
	
if aj then
		ak, b, c = 1, 6, 1
	end

	while not ae:FindFirstChild"Honeycomb"and ad.Heartbeat:Wait() do
		if aj and ai(aj) then
			break
		end

		for d = ak, b, c do
			if ae:FindFirstChild"Honeycomb"or ai(d) then
				break
			end
		end

		if ae:FindFirstChild"Honeycomb"then
			break
		end
	end

	af(function()
		return ae.SpawnPos.Value.Position.Y < 0
	end, 4)
end
end a.bn=function()local ab=a.cache.bn if not ab then ab={c=aa()}a.cache.bn=ab end return ab.c end end do local function aa()a.b()

const ac = a.h().State
const ad = a.v().Items

const ae = a.f()
const af = ae.Context

const ag = a.g()
const ah = ag.EnabledTasks

const ai = a.a()
.LocalPlayer
const aj = a.e()
const ak = a.i().Find

const b = ad.Mob
const c= {}

const d= {
	["Coconut Crab (Lvl 12)"] = "CocoCrab",
	["King Beetle (Lvl 7)"] = "KingBeetle",
	["Stump Snail (Lvl 6)"] = "StumpSnail",
	["Tunnel Bear (Lvl 9)"] = "TunnelBear",
}
const e= {
	Stick = ad.StickBug,
	Snowbear = ad.Snowbear,
	["Windy Bee"] = ad.WindyMob,
	["Commando Chick"] = ad.Commando,
}

const function f(g)	
for h, i in e do
		if string.find(g, h, 1, true) then
			return i
		end
	end

	return nil
end

const function g(h, i)
	ad[h] = i

	if h == "StumpSnail" then
		ah.avoidsnail = if i then true else nil
	end
end

const function h(i)
	if not i:IsA"Model"then
		warn(i.ClassName, i:GetFullName())
		return
	end

	const j = i.Name
	if j == "Mondo Chick (Lvl 8)" then
		ad.Mondo = i
		ah.avoidmondo = true

		if ae.Task1 and ah.mondo then
			af.Cancelled = true
		elseif ae.Task2 then
			af.Cancelled2 = true
		end

		return
	end

	const k = d[j]
	if k then
		const l = i:WaitForChild("Target", 2)
		if not l or not l:IsA"ObjectValue"or not i.Parent or not ae.Active then
			return
		end

		if l.Value == ai then
			c[i] = k
			g(k, i)
		end

		return
	end

	const l = f(j)
	if l then
		l[i] = true
		return
	end

	const m = string.find(j, "Vicious", 1, true) ~= nil
	const n = not m and string.find(j, "Aphid", 1, true) ~= nil

	if m or n then
		if n and not ac.aphid then
			return
		end

		const o = i:WaitForChild("HumanoidRootPart", 2)
		if not o or not o:IsA"BasePart"or not i.Parent or not ae.Active then
			return
		end

		const p = ak(o.Position)
		if not p then
			return
		end

		if m then
			ad.Vicious = {
				Instance = i,
				Gifted = string.find(j, "Gifted Vicious", 1, true) ~= nil,
				Lvl = tonumber(string.match(j, "%d+")) or 1,
				Field = p,
				Root = o,
			}

			ah.vicious = ac.vicious
			ah.avoidvicious = true
		else
			ad.Aphid[i] = { Field = p, Root = o }
			ah.avoidaphid = true
		end
	else
		b[i] = true
		const o = ae.Task1

		if o and o.Name == "antchallenge" then
			af.Cancelled = true
		end

		if
			ac.avoid_mobs
			and (
				string.find(j, "Ladybug", 1, true)
				or string.find(j, "Rhino", 1, true)
				or j == "Spider (Lvl 4)"
				or string.find(j, "Mantis", 1, true)
				or string.find(j, "Scorpion", 1, true)
				or j == "Werewolf (Lvl 7)"
			)
		then
			const p = i:WaitForChild("Target", 2)
			if p and p:IsA"ObjectValue"and i.Parent and ae.Active then
				const q = p.Value

				if q and q.Name == ai.Name then
					ag.Cancel("avoidmobs", true, ae.Task2, "Cancelled2", true)
				end
			end
		end
	end
end

const function i(j)
	const k = c[j]
	const l = ad.Vicious

	if k then
		c[j] = nil
		g(k, nil)
	elseif ad.Mondo == j then
		ad.Mondo = nil
		ah.avoidmondo = nil
	elseif l and l.Instance == j then
		ad.Vicious = nil
		ah.avoidvicious = nil
		ah.vicious = nil
	elseif ad.Aphid[j] then
		ad.Aphid[j] = nil
		if not next(ad.Aphid) then
			ah.avoidaphid = nil
		end
	elseif b[j] then
		b[j] = nil
	elseif j:IsA"Model"then
		const m = f(j.Name)

		if m then
			m[j] = nil
		end
	end
end

const j = workspace.Monsters
aj.Add("monsters1", j.ChildAdded:Connect(h))
aj.Add("monsters2", j.ChildRemoved:Connect(i))

for k, l in j:GetChildren() do
	task.spawn(h, l)
end

return true
end a.bo=function()local ab=a.cache.bo if not ab then ab={c=aa()}a.cache.bo=ab end return ab.c end end do local function aa()
const ab = a.h().State
const ac = a.v().Items
const ad = a.e()

const ae = a.f()
const af = ae.Context

const ag = a.g()
const ah = ag.EnabledTasks
const ai = ag.Cancel
const aj = ag.CancelTask2

const ak = ac.Avoid
const b = ac.Guiding
const c = ac.Fuzzbomb

const d = os.clock
const e = task.delay
local f = d() - 10

const function g(h)
	if not h:IsA"BasePart"and not h:IsA"Folder"then
		warn(h.ClassName, h:GetFullName())
		return
	end

	const i = h.Name
	if i == "WarningDisk" then
		if h.Size.X == 10 then
			ak[h.Position] = 8

			if ae.Status == "farm" then
				const j = d()
				if j - f > 1 then
					f = j
					af.Cancelled2 = true
				end
			end
		end
	elseif i == "Guiding Star" then
		b[h] = {}
		ai("guiding", ab.guiding, ae.Task1, "Cancelled", true)
	elseif i == "DustBunnyInstance" and ab.fuzzbombs then
		const j = h:WaitForChild("Plane", 2)

		if j and j:IsA"BasePart"and h.Parent and ae.Active then
			c[h] = {
				Plane = j,
			}

			ah.fuzzbombs = true
			aj"fuzzbombs"		
end
	end
end

const function h(i)
	if not i:IsA"BasePart"and not i:IsA"Folder"then
		warn(i.ClassName, i:GetFullName())
		return
	end

	const j = i.Name
	if j == "WarningDisk" then
		if i.Size.X == 10 then
			const k = i.Position
			e(2, function()
				ak[k] = nil
			end)
		end
	elseif j == "Guiding Star" then
		b[i] = nil
	elseif j == "DustBunnyInstance" then
		c[i] = nil
	end
end

const i = workspace.Particles
ad.Add("particles1", i.ChildAdded:Connect(g))
ad.Add("particles2", i.ChildRemoved:Connect(h))
return true
end a.bp=function()local ab=a.cache.bp if not ab then ab={c=aa()}a.cache.bp=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.d()
.Events

const ad = a.v()const ae = ad.List
const af = ad.Items

const ag = getconnections(ac.ReceiveAlert.OnClientEvent)[1].Function
local ah

const function ai(aj, ...)	
if aj == "The Gummy Bee wants Gumdrops" then
		af.GummyBee = os.clock()

		task.spawn(function()
			const ak = ab.Root
			const b = workspace.Toys:FindFirstChild"Gummy Bee Claimer"			
const c = if b then b:FindFirstChild"Platform"else nil

			if c and c:IsA"BasePart"then
				while (ak.Position - c.Position).Magnitude < 50 do
					task.wait(1)
				end
			end

			af.GummyBee = nil
		end)
	end

	return ah(aj, ...)
end

if ag then
	ah = hookfunction(ag, newcclosure(ai))
	ae[ag] = true
end
return true
end a.bq=function()local ab=a.cache.bq if not ab then ab={c=aa()}a.cache.bq=ab end return ab.c end end do local function aa()a.b()

const ac = a.h().State

const ad = a.v()
const ae = ad.List
const af = ad.Items.KillTime

const ag = a.d()
.Events
const ah = getconnections(ag.ServerMonsterEvent.OnClientEvent)[1].Function
local ai
const function aj(ak, ...)	
const b = ak.Action

	if b == "Kill" then
		

		












const c = ak.Spawner
		const d = ak.KillTime

		if c and d then
			af[c] = d
		end
	elseif b == "Damage" and ac.hide_main then
		return
	end

	return ai(ak, ...)
end

if ah then
	ai = hookfunction(ah, newcclosure(aj))
	ae[ah] = true
end

return true
end a.br=function()local ab=a.cache.br if not ab then ab={c=aa()}a.cache.br=ab end return ab.c end end do local function aa()
const ab = a.f()
.Context
const ac = a.v().List

const ad = a.d()
.CameraTools.DisablePlayerMovement
local ae
const function af()
	ab.Cancelled = true
	return ae()
end

if ad then
	ae = hookfunction(ad, newcclosure(af))
	ac[ad] = true
end
return true
end a.bs=function()local ab=a.cache.bs if not ab then ab={c=aa()}a.cache.bs=ab end return ab.c end end do local function aa()a.b()
const ac = a.g()
const ad = a.h().State
const ae = a.a()
.LocalPlayer

const af = a.f()
const ag = af.Context

const ah = a.i()const ai = ah.FieldNames
const aj = ah.Find

const ak = a.v()
const b = ak.List
const c = ak.Items

const d = ac.EnabledTasks
const e = ac.CancelTask1
const f = ac.CancelTask2

const g = c.Shower
const h = c.Bubble
const i = c.CogSaw
const j = c.Flame

const k = c.CrabCoconut
const l = c.ComboCoconut
const m = c.Coconut

const n = c.Precise
const o = c.PreciseGroup

const p = c.Field
const q = workspace.ServerTime
const r = os.clock

const s = a.d()
.Events
const t = getconnections(s.LocalFX.OnClientEvent)[1].Function
local u
const v = {
	AquaWave = true,
	BeamShot = true,
	BubbleBloatCollect = true,
	CCRocket = true,
	CCRocketCrosshairs = true,
	CCRocketCrosshairsOld = true,
	DiamondDrain = true,
	EggShield = true,
	FallingCoal = true,
	FallingSnowflake = true,
	FieldRectPulses = true,
	GoldenRake = true,
	GummyStar = true,
	Gummyball = true,
	HoneyHammer = true,
	InspireStar = true,
	JellyBeanToss = true,
	KickableCoconut = true,
	KickedComboCoconut = true,
	LocalFlames = true,
	MechsquitoShot = true,
	OrbExplode = true,
	PartyPopper = true,
	PetalShuriken = true,
	PluckedPetal = true,
	PopStar = true,
	PorcelainDipperAbility = true,
	PuffshroomSporeThrow = true,
	RectPulse = true,
	RingPulse = true,
	ScorchingStar = true,
	SnowballThrow = true,
	SnowflakeBreeze = true,
	SpotlightBeam = true,
	StarSaw = true,
	StarShowerGuide = true,
	StickerTokenBeam = true,
	SweepArch = true,
	WaterRipple = true,
}



const function w(x)	
return ad.hide_particles and not ad.hide_particles_bl[x]
end

const function x(y, z)	
if y == "FallingStar" or y == "BeesmasLightsFallingStar" then
		const A = z 
		
if A.Target == ae and ad.showers then
			const B = r()
			g[A.Pos] = {
				Start = B,
				End = B + 2,
			}

			d.showers = true
			f"showers"		
end

		if w"Showers"then
			return
		end
	elseif y == "PluckedPetal" then
		const A = z 
		
if (ad.petals or ad.blooms or ad.quest_petals) and ai[A.ZoneName] then
			local B = p[A.ZoneName] 			
B.Petal[A.GoalPos] = r() + A.Duration

			d.petals = true
			f"petals"		
end

		if w"Petals"then
			return
		end
	elseif y == "Bubble" then
		const A = z 		
const B = A.Action

		if B == "Pop" then
			h[A.ID] = nil
		elseif
			B == "Spawn"
			and (ad.bubbles or ad.pop_star or ad.face_bubbles or ad.face_gbubbles)
		then
			h[A.ID] = {
				Position = A.Pos,
				Gold = A.Gold,
			}

			d.bubbles = true
			f"bubbles"		
end

		if w"Bubbles"then
			return
		end
	elseif y == "CogSawProjectile" then
		const A = z 
		
const B = {
			Start = A.Pos1,
			EndPos = A.Pos2,
			End = r() + (A.EndTime - q.Value),
		}

		i[B] = true
		const C = af.Task1

		if af.Status == "farm" and C and C.Name == "rbc" then
			ag.Cancelled2 = true
		end
	elseif y == "FallingCoconut" then
		const A = z 		
const B = A.Radius

		if A.Target == ae or A.Combo then
			if B == 20 then
				k[A.Pos] = {
					Start = r(),
					End = r() + A.FallDuration,
				}

				if af.Status == "farm" then
					ag.Cancelled2 = true
				end
			elseif B == 13 and A.Friendly then
				if A.Points and ad.combo then
					l[A.Pos] = {
						End = r() + A.Dur,
						Points = A.Points,
					}

					d.combo = true
					if ad.combo_field then
						d.combococonutfield = true
						e"combococonutfield"					
else
						f"combo"					
end
				elseif ad.coconuts or ad.convert_coconut_stand then
					m[A.Pos] = {
						Start = r(),
						End = r() + A.Dur,
					}

					d.coconuts = true
					f"coconuts"				
end
			end
		end

		if B ~= 20 and w(A.Combo and "Combo Coconuts" or "Coconuts") then
			return
		end
	elseif y == "PrecisionPopUp" then
		const A = z 
		
if A.Player ~= ae or w"Precise Targets"then
			return
		end
	elseif y == "LocalTargetPracticeBeam" then
		const A = z 		
const B = A.Action

		if B == "Make" then
			if
				A.Player == ae
				and (
					ad.precise
					or ad.precise_mark
					or ad.convert_precise_stand
					or ad.xflame
				)
			then
				local C = A.Pos
				local D = aj(C)

				if D then
					local E = A.ID
					o[E] = A.FEID

					n[E] = {
						Field = D,
						Position = C,
						End = r() + 2.5,
						Mark = A.Mark,
					}

					d.precise = true
					d.preciseavoid = true
					f"preciseavoid"				
end
			end

			if A.Player ~= ae or w"Precise Targets"then
				return
			end
		elseif B == "Touch" then
			const C = n[A.ID]
			if C then
				C.Touched = true
			end

			if w"Precise Targets"then
				return
			end
		elseif B == "TurnPurple" and w"Precise Targets"then
			return
		end
	elseif y == "LocalFlames" then
		const A = z 
		
if A.PID == ae.UserId and (ad.flames or ad.scorching or ad.face_fires) then
			const B = A.P
			const C = j[B]
			const D = r() + math.min(A.T, 12)

			if not C then
				j[B] = {
					Active = true,
					Position = B,

					Dark = A.D,
					End = D,
				}

				d.flames = true
				if ad.scorching then
					f"xflame"				
end
				f"flames"			
else
				C.Active = true
				C.Dark = A.D
				C.End = D
			end
		end

		if w"Flames"then
			return
		end
	elseif y == "PuffshroomSporeThrow" and ad.puffs_enabled then
		
		
	

























































elseif y == "MythicMeteor" then
		
		
	









elseif y == "Triangulate" then
		
	elseif v[y] then
		return
	end

	return u(y, z)
end

if t then
	u = hookfunction(t, newcclosure(x))
	b[t] = true
end
return true
end a.bt=function()local ab=a.cache.bt if not ab then ab={c=aa()}a.cache.bt=ab end return ab.c end end do local function aa()a.b()

const ac = a.h().State

const ad = a.i().Find

const ae = a.v()
const af = ae.List
const ag = ae.Items

const ah = ag.Field
const ai = ag.TokensIdMap

const aj = os.clock
const ak = string.match




const b

= {}

const c= {
	["rbxassetid://1629649299"] = "Focus",
	["rbxassetid://1472256444"] = "Baby Love",
	["rbxassetid://4097473201"] = "Dark Heat",
	["http://www.roblox.com/asset/?id=253828517"] = "Melody",
	["http://www.roblox.com/asset/?id=4528208186"] = "Flame Fuel",
	["rbxassetid://8173559749"] = "Precision",
	["rbxassetid://1442859163"] = "Red Boost",
	["rbxassetid://1442863423"] = "Blue Boost",
}

const d = a.d()
.Events
const e = getconnections(d.CollectibleEvent.OnClientEvent)[1].Function
local f
const function g(h, i)	
if h == "Spawn" then
		const j = i 		
const k, l, m, n = j.Dur, j.Pos, j.ID, j.Icon
		const o = j.Rainbow

		if not k or not l or not m or not n then
			return f(h, j)
		end

		const p = ad(l) or "None"
		const q = ah[p]

		if q then
			local r			
local s
			
if n == "rbxassetid://1472135114" or n == "rbxassetid://2028574353" then
				const t = q.TreatToken
				t[m] = l
				r = t
			elseif n == "rbxassetid://1629547638" then
				const t = q.TokenLink
				t[m] = l
				r = t
			else
				const t = c[n]
				if t then
					const u = q.BuffToken
					u[m] = { Pos = l, Name = t }
					r = u
				else
					local u = b[n]
					if u == nil then
						const v = ak(n, "%d+")
						u = if v then tonumber(v) else nil
						b[n] = u
					end

					if o then
						const v = q.PriorityToken
						const w = q.PriorityTokenLoot
						v[m] = l
						w[m] = l
						r = v
						s = w
					
					






else
						const v = q.Token
						v[m] = l
						r = v
					end
				end
			end

			ai[m] = {
				End = aj() + k,
				Bucket1 = r,
				Bucket2 = s,
			}
		end

		if not ac.hide_tokens or ac.hide_honey_tokens and n ~= "rbxassetid://1472135114" then
			return f(h, j)
		end
	elseif h == "Collect" then
		const j = i 		
const k = j.ID
		const l = ai[k]

		if l then
			ai[k] = nil
			l.Bucket1[k] = nil

			const m = l.Bucket2
			if m then
				m[k] = nil
			end
		end
	end

	if h ~= "Spawn" then
		return f(h, i)
	end
end

if e then
	f = hookfunction(e, newcclosure(g))
	af[e] = true
end
return true
end a.bu=function()local ab=a.cache.bu if not ab then ab={c=aa()}a.cache.bu=ab end return ab.c end end do local function aa()
const ab = a.v().Items
const ac = a.e()
const ad = a.B()

const ae = a.a()
const af = ae.LocalPlayer

const ag = {
	ab.Shower,
	ab.CrabCoconut,
	ab.ComboCoconut,
	ab.Coconut,
	
}


ac.Add("antiafk", af.Idled:Connect(function()
	ae.VirtualUser:ClickButton2(Vector2.new())
end))

ad.Add("items", function()
	const ah = os.clock
	const ai = task.wait
	const aj = math.min
	const ak = math.clamp

	const b = ab.DupedIdMap
	const c = ab.TokensIdMap
	const d = ab.Field

	const e = ab.Precise
	const f = ab.PreciseGroup
	const g = ab.PreciseCollected

	const h = ab.Flame
	const i = ab.CogSaw

	while true do
		const j = ah()
		local k = 1

		for l, m in h do
			const n = m.End - j

			if n <= 0 then
				h[l] = nil
			elseif n <= 1 then
				m.Active = false
				k = aj(k, n)
			else
				k = aj(k, n - 1)
			end
		end

		for l, m in c do
			const n = m.End - j

			if n <= 0 then
				c[l] = nil
				m.Bucket1[l] = nil

				const o = m.Bucket2
				if o then
					o[l] = nil
				end
			else
				k = aj(k, n)
			end
		end

		for l, m in e do
			const n = m.End - j

			if n <= 0 then
				e[l] = nil
				f[l] = nil
				g[l] = nil
			else
				k = aj(k, n)
			end
		end

		for l, m in b do
			const n = m.End - j

			if n <= 0 then
				b[l] = nil
				m.Bucket[l] = nil
			else
				k = aj(k, n)
			end
		end

		for l, m in ag do
			for n, o in m do
				const p = o.End - j

				if p <= 0 then
					m[n] = nil
				else
					k = aj(k, p)
				end
			end
		end

		for l in i do
			const m = l.End - j

			if m <= 0 then
				i[l] = nil
			else
				k = aj(k, m)
			end
		end

		for l, m in d do
			const n = m.Petal
			for o, p in n do
				const q = p - j

				if q <= 0 then
					n[o] = nil
				else
					k = aj(k, q)
				end
			end
		end

		ai(ak(k, 0.05, 1))
	end
end)
a.bo()
a.bp()
a.bq()
a.br()
a.bs()
a.bt()
a.bu()


return true
end a.bv=function()local ab=a.cache.bv if not ab then ab={c=aa()}a.cache.bv=ab end return ab.c end end do local function aa()
const ab = { "k", "M", "B", "T", "Qd", "Qn", "Sx", "Sp", "O", "N" }

const function ac(ad)	
ad = math.round(ad)

	if ad == 0 then
		return "0"
	end

	local ae = math.abs(ad)
	if ae < 1000 then
		return tostring(ad)
	end

	local af = 0
	while ae >= 1000 do
		af += 1
		ae /= 1000
	end

	const ag = if ad < 0 then "-" else ""
	const ah = math.floor(ae * 100) / 100
	return `{ag}{ah}{ab[af] or "?"}`
end

const function ad(ae)	
return string.format(
		"%02i:%02i:%02i",
		math.floor(ae / 3600),
		math.floor(ae / 60) % 60,
		math.floor(ae) % 60
	)
end

return {
	FormatNum = ac,
	FormatTime = ad,
}
end a.bw=function()local ab=a.cache.bw if not ab then ab={c=aa()}a.cache.bw=ab end return ab.c end end do local function aa()
const ab = a.a()
.LocalPlayer
const ac = a.B()

const ad = a.h()const ae = ad.GetUpdateEvent
const af = ad.OnChange

const ag = a.bw()
const ah = ag.FormatNum
const ai = ag.FormatTime

const aj = ae"uptime"
const ak = ae"server_uptime"
const b = ae"session_honey"
const c = ae"honey_per_hour"

if not aj or not ak or not b or not c then
	return false
end

const d = ab.CoreStats.Honey
const e = workspace.ServerTime

local f = d.Value
local g = os.clock()

ac.Add("home", function()
	while true do
		const h = os.clock() - g
		const i = d.Value - f

		aj(`Uptime: {ai(h)}`)
		ak(`Server Uptime: {ai(e.Value)}`)
		b(`Session Honey: {ah(i)}`)
		c(`Honey Per Hour: {ah(i / math.max(h, 1) * 3600)}`)
		task.wait(1)
	end
end)

af("reset_stats", function()
	g = os.clock()
	f = d.Value
end)

return true
end a.bx=function()local ab=a.cache.bx if not ab then ab={c=aa()}a.cache.bx=ab end return ab.c end end do local function aa()a.b()

const ac = a.B()
const ad = a.g()

const ae = a.h()
const af = ae.State

const ag = a.f()
const ah = ag.Context

const ai = a.d()
const aj = ai.SecureCall

const ak = ai.LocalCollect
const b = ai.ClickManager

const function c(d)
	ah.Cancelled = true

	if type(d) == "boolean" then
		ad.Cancel("sprinklers", d, ag.Task2, "Cancelled2", true)
	end

	if d and af.auto_dig and not ac.Get"autodig"then
		ac.Add("autodig", function()
			while true do
				if ag.StopDig then
					task.wait(0.1)
					continue
				end

				aj(ak.Run, b)
				const e = aj(ak.GetCollectorCooldown, b)
				task.wait(e)
			end
		end)
	elseif not d or not af.auto_dig then
		ac.Cancel"autodig"	
end
end

ae.OnChange("autofarm", c)
ae.OnChange("auto_dig", function() c(af.autofarm) end)
c(af.autofarm)

return true
end a.by=function()local ab=a.cache.by if not ab then ab={c=aa()}a.cache.by=ab end return ab.c end end do local function aa()
const ab = a.W()
ab()
return true
end a.bz=function()local ab=a.cache.bz if not ab then ab={c=aa()}a.cache.bz=ab end return ab.c end end do local function aa()a.b()

const ac = a.h().State

const ad = a.f()
const ae = ad.Context

const af = a.g()
const ag = af.EnabledTasks
const ah = af.Queue
const ai = af.Fallback

const aj = a.d()
.IsPlayerFrozen
const ak = a.B()

const b = a.a()
const c = b.LocalPlayer
const d = b.RunService

const e = 1
const f= {}

const function g(h)	for i, j in h do
		if ae[j] then
			return true
		end
	end

	return false
end

const function h()	
return ad.Active and ac.autofarm and ad.Humanoid.Health > 0
end

const function i(j, k)	
ae.Cancelled = nil
	ae.Cancelled2 = nil

	if k then
		ad.Task2 = j
		const l = af.Priorities.movetofield

		if l and j.Priority > l then
			ad.Status = "farm"
		end
	else
		ad.Task1 = j
		ad.Task2 = nil
	end

	const l, m = pcall(j.FN, ae)
	ad.Status = nil

	if k then
		ad.Task2 = nil
		ae.Priority = nil
	end

	if l then
		return m
	end

	const n = os.clock()
	const o = f[j.Name]

	if not o or n - o >= e then
		f[j.Name] = n

		const p = ad.Notify		
p(`Task Error: {j.Name}`, tostring(m), { Type = "error" })
	end

	return nil
end

const function j()	
for k, l in ai do
		if not h() or ae.Cancelled then
			return false
		end

		if
			ag[l.Name]
			and not (l.SkipConditions and g(l.SkipConditions))
			and not i(l, true)
		then
			return false
		end
	end
	return true
end

const function k(l)	
table.clear(ae)

	if l then
		for m, n in l do
			ae[m] = n
		end
	end

	return j()
end

const function l()
	ak.Add("farm", function()
		while d.Heartbeat:Wait() do
			if ad.Humanoid.Health == 0 then
				c.CharacterAdded:Wait()
				task.wait(1)
				continue
			end

			if h() then
				table.clear(ae)

				for m, n in ah do
					if not h() then
						break
					end

					if
						ag[n.Name]
						and (n.Name == "menus" or not aj())
						and not (n.SkipConditions and g(n.SkipConditions))
					then
						
						const o = i(n, false)
						if o == "farm" then j() end
						ad.Task1 = nil
						

						if not o or ae.Cancelled then
							break
						end
					end
				end
			else
				task.wait(0.05)
			end
		end
	end)
end

return {
	Farm = k,
	Start = l,
}
end a.bA=function()local ab=a.cache.bA if not ab then ab={c=aa()}a.cache.bA=ab end return ab.c end end do local function aa()a.b()

const ac = a.g()

const ad = a.h().State

const ae = a.f()
const af = ae.Context

const ag = a.v().Items
const ah = ag.Sprout

const ai = a.a()
const aj = ai.Lighting
const ak = ai.RunService
const b = ai.LocalPlayer
const c = ai.WaitWhile

const d = a.d()
const e = d.IsMobReady
const f = d.Cache

const g = a.i()
const h = g.Find
const i = g.Set

const j = a.bm()
const k = a.bl().Pathfind

const l = a.bA().Farm
const m = a.h()

local n = 0
local o
local p

const function q()
	const r = m.GetUpdateEvent"sprouts_left"	
if r then
		r(`Amount Left: {n}`)
	end
end

m.OnChange("sprouts_amount", function(r)
	if type(r) == "number" and r >= 0 and r % 1 == 0 then
		n = r
		q()
	end
end)

const function r()
	local s = 0
	for t in ah do
		s += 1
	end
	return s
end

const function s(t)	
for u, v in ah do
		if v.Field == t then
			return true
		end
	end
	return false
end

const function t(u, v, w)	
i(v.Field, true)

	while not af.Cancelled and u.Parent and ak.Heartbeat:Wait() do
		l()
	end

	if af.Cancelled then
		return false
	end

	ag.SproutLooting = true
	af.Priority = 0

	local x = os.clock()
	local y, z

	const A= {
		Loot = true,
	}

	while not af.Cancelled and os.clock() - x < 20 and ak.Heartbeat:Wait() do
		if ae.Humanoid.Health == 0 then
			af.Cancelled = nil
			b.CharacterAdded:Wait()
			task.wait(1)
			continue
		end

		if not w or ad.sprouts_collect then
			if l(A) then
				y = os.clock()
			end

			if y and os.clock() - y > 1.5 then
				break
			end
		end

		if z then
			for B, C in ah do
				if C.Field == v.Field then
					ag.SproutLooting = nil
					o = B
					p = C

					const D = ae.Console					
D.Status(nil, "Farming", C.RarityName, "Sprout in", C.Field)
					return t(B, C, true)
				end
			end
		end

		if
			ad.sprouts_plant
			and ad.field == v.Field
			and n > 0
			and (v.Field ~= "Stump Field" or not e"StumpSnail")
			and (v.Field ~= "Coconut Field" or not e"CoconutCrab")
			and (v.Field ~= "Mountain Top Field" or not ag.Mondo)
			and (not ad.sprouts_plant_day and not ad.sprouts_plant_night or ad.sprouts_plant_night and (aj.ClockTime >= 19 or aj.ClockTime <= 5) or ad.sprouts_plant_day and aj.ClockTime < 19 and aj.ClockTime > 5)
			and not s(v.Field)
		then
			const B = f()
			const C = B.PlayerActiveTimes["Magic Bean"]
			const D = B.Eggs.MagicBean

			if D and D > 0 and (not C or os.time() - C > 5) then
				n -= 1
				q()
				

				d.Event.PlayerActivesCommand{
					Name = "Magic Bean",
				}
				
const E = ae.Console				
E.Log("Planting sprout in", v.Field)

				x = os.clock()
				y = nil
				z = true
			end
		end
	end

	ag.SproutLooting = nil
	return true
end

const function u()	
const v = f()
	const w = v.Eggs.MagicBean
	local x = r()

	if w and w > 0 then
		const y = ae.Console		
y.Status(nil, "Planting sprout in", ad.field)
		i(ad.field)

		if h(ae.Root.Position) ~= ad.field then
			if not j.GummyLeave() then
				return false
			end

			if not k(ae.FieldPosition, ad.field) then
				return false
			end
		end

		const z = v.PlayerActiveTimes["Magic Bean"]
		if z and os.time() - z < 5 then
			c(function()
				return not af.Cancelled and r() <= x
			end, 5)

			if af.Cancelled then
				return false
			end

			if r() > x then
				return true
			end
		end

		n -= 1
		q()

		d.Event.PlayerActivesCommand{
			Name = "Magic Bean",
		}
		
c(function()
			return not af.Cancelled and r() <= x
		end, 5)

		if af.Cancelled then
			return false
		end

		if r() > x then
			return true
		end
	end

	return true
end

ac.Add("sprouts", function(v)
	if not next(ah) then
		ac.EnabledTasks.sprouts = nil
		return true
	end

	if o and not o.Parent then
		o = nil
		p = nil
		ag.SproutCurrentRarity = nil
	end

	const w = o ~= nil
	if not w then
		local x
		local y, z
		const A = ae.Root.Position

		for B, C in ah do
			const D = C.Field
			const E = C.Rarity

			if
				(D == ad.field or not ad.sprouts_rarity_bl[C.RarityName])
				and not (
					D ~= ad.field and ad.sprouts_fields_bl[D]
					or D == "Stump Field" and e"StumpSnail"					
or D == "Coconut Field" and e"CoconutCrab"					
or D == "Mountain Top Field" and ag.Mondo
				)
			then
				const F = C.Pos
				const G = F.X - A.X
				const H = F.Z - A.Z
				const I = G * G + H * H

				if not y or not z or E > y.Rarity or I < z then
					x = B
					y = C
					z = I
				end
			end
		end

		if x and y then
			o = x
			p = y
			ag.SproutCurrentRarity = y.Rarity
		end
	end

	const x = o
	const y = p

	if not x or not y then
		if
			ad.sprouts_plant
			and n > 0
			and (ad.field ~= "Stump Field" or not e"StumpSnail")
			and (ad.field ~= "Coconut Field" or not e"CoconutCrab")
			and (ad.field ~= "Mountain Top Field" or not ag.Mondo)
			and (
				not ad.sprouts_plant_day and not ad.sprouts_plant_night
				or ad.sprouts_plant_night and (aj.ClockTime >= 19 or aj.ClockTime <= 5)
				or ad.sprouts_plant_day and aj.ClockTime < 19 and aj.ClockTime > 5
			)
		then
			return u()
		end

		return true
	end

	if w then
		
		const z = ae.Console		
z.Status(nil, "Farming", y.RarityName, "Sprout in", y.Field)
	end

	return t(x, y)
end)
return nil
end a.bB=function()local ab=a.cache.bB if not ab then ab={c=aa()}a.cache.bB=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.v().Items
const af = a.d()
.GetBuffInfo

ab.Add("interrupt", function(ag)
	const ah = ac.FarmingField
	const ai = ac.Root

	if not ah or (ai.Position - ah.Position).Magnitude > 200 then
		return true
	end

	if
		ad.scorching and (ae.Scorching and ae.Scorching >= 26 or af"Scorching Star Aura")
		or ad.pop_star and af"Pop Star Aura"		or ad.gummy_star and af"Gummy Star Aura"	
then
		ag.Passive = true
		return true
	end

	return true
end)
return nil
end a.bC=function()local ab=a.cache.bC if not ab then ab={c=aa()}a.cache.bC=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.h().State
const ad = a.i()
const ae = a.f()

ab.Add("setfield", function()
	const af = ac.field

	if af ~= ae.FieldName then
		ad.Set(af, true, true)
	end

	const ag = ae.Console	
ag.Status(true, `Farming {af}`)
	return "farm"
end)

ab.EnabledTasks.setfield = true
return true
end a.bD=function()local ab=a.cache.bD if not ab then ab={c=aa()}a.cache.bD=ab end return ab.c end end do local function aa()a.b()
local _=a.h()
.State

const ad = a.f()
const ae = ad.Context

const af = a.d()
const ag = a.a4()
const ah = a.bm().Move

const ai = {
	["Gummy Mask"] = ag.GummyBearShop,
Gummyballer=ag.GummyBearShop,
	["Bubble Mask"] = ag.BlueHQ,
	["Tide Popper"] = ag.BlueHQ,
	["Fire Mask"] = ag.RedHQ,
	["Dark Scythe"] = ag.RedHQ,
	["Diamond Mask"] = ag.DiamondMaskShop,
	["Demon Mask"] = ag.LavaShop,
	["Honey Mask"] = ag.MasterRoomShop,
	["Petal Wand"] = ag["Petal Shop"],
}

local aj

const function ak(b, c)	
if aj then
		if os.clock() < aj then
			return true
		end

		aj = nil
	end

	const d = ai[b]
	local e

	if not d then
		return true
	end

	const f = af.Cache()
	const g = string.find(b, "Mask") ~= nil
	const h = if g then f.Accessories else f.Collectors

	for i, j in h do
		if j == b then
			e = true
			break
		end
	end

	if not e then
		return true
	end

	if not c then
		const i = ad.Console		
i.Status(nil, "Equiping", b)
	end

	for i = 1, 4 do
		if ah(ai[b], b) then
			task.wait(0.25)
			break
		end

		if ae.Cancelled or ae.Cancelled2 then
			return false
		end

		if i == 4 then
			aj = os.clock() + 60
			return true
		end
	end

	const i= {
		Type = b,
		Category = if g then "Accessory" else "Collector",
	}

	if af.Event.ItemPackageEvent("Equip", i) then
		task.wait(0.25)
		return true
	else
		const j = ad.Console		
j.Error("Failed to equip", b)

		aj = os.clock() + 60
		return true
	end
end









return {
	Equip = ak,
	
}
end a.bE=function()local ab=a.cache.bE if not ab then ab={c=aa()}a.cache.bE=ab end return ab.c end end do local function aa()a.b()

const ac = a.g()
const ad = a.h().State

const ae = a.d()
const af = ae.Cache

const ag = a.a4()
const ah = a.al()
.Run
const ai = a.i().Find
const aj = a.bE().Equip
const ak = a.bm().Move

const b = a.f()
const c = b.Context

const d = a.a()
const e = d.WaitWhile
const f = d.RunService
const g = d.LocalPlayer

local h const function i()	
const j = g.CoreStats.Pollen.Value
	const k = g.CoreStats.Capacity.Value
	const l = j / k * 100

	if ad.convert_wait then
		const m = ad.convert_honey_at

		if not h and l >= math.min(m, 95) then
			h = os.clock()
		elseif l < m then
			h = nil
		end
	end

	return l
end

const function j()
	b.Humanoid.Health = 0
	g.CharacterAdded:Wait()
	task.wait(1)
end

const function k(l)	
const m = g.SpawnPos.Value.Position
	const n = b.Root

	const o = workspace:GetServerTimeNow()
	const p = l.Whirligig
	
if (not p or o - p > 180) and (m - n.Position).Magnitude > 9 then
		ae.Event.PlayerActivesCommand{
			Name = "Whirligig",
		}
		
const function q()
			if c.Cancelled or c.Cancelled2 then
				return false
			end

			const r = m.X - n.Position.X
			const s = m.Z - n.Position.Z
			const t = r * r + s * s
			return t >= 81
		end

		if not e(q, 4) or c.Cancelled or c.Cancelled2 then
			return false
		end
	end

	return true
end

const function l()	
if ad.convert_balloon_bag then
		return true
	elseif not ad.convert_balloon_bloat then
		return false
	end

	const m = ae.GetBuffTile"Bubble Bloat"	
const n = if m then m.Obj:FindFirstChild"BG"else nil
	const o = if n then n:FindFirstChild"Bar"else nil
	return o ~= nil and o:IsA"Frame"and o.Size.Y.Scale > 0.8
end

const function m(
	n,
	o,
	p,
	q
)	
if
		not (ad.convert_honey and o >= ad.convert_honey_at)
		or ae.GetBuffInfo"Festive Blessing"	
then
		return false
	end

	const r = ad.convert_snowflake
		and o >= ad.convert_snowflake_at
		and (not n.Snowflake or p - n.Snowflake> 3)

	const s = ad.convert_coconut_stand
		and o >= ad.convert_coconut_stand_at
		and (not n.Coconut or p - n.Coconut> 10)

	const t = b.FieldName
	if not (r or s) or not t or ai(q.Position) ~= t then
		return false
	end

	if r and not ae.GetBuffInfo"Cool Breeze"then
		ae.Event.PlayerActivesCommand{ Name = "Snowflake" }		
return true
	end

	if s then
		ae.Event.PlayerActivesCommand{ Name = "Coconut" }		
return true
	end

	return false
end

const function n(o, p, q)	
if
		o
		and ad.convert_honey_mask
		and not p:FindFirstChild"Honey Mask"		
and not aj"Honey Mask"	
then
		return "restart"
	end

	if ad.convert_reset then
		j()
	elseif o and ad.convert_instant and ad.convert_allowed_instants.Whirligig then
		k(q or af().PlayerActiveTimes)
	end

	return "balloon"
end

const function o(p, q)	
if c.Cancelled or c.Cancelled2 then
		return nil
	end

	const r = i()
	const s = if p then af().PlayerActiveTimes else nil
	const t = workspace:GetServerTimeNow()

	if s then
		const u = s["Micro-Converter"]
		const v = s.Coconut
		
if u and t - u < 5 or v and t - v < 10 then
			return nil
		end
	end

	const u = b.Character
	const v = b.Root

	if s and m(s, r, t, v) then
		return nil
	end

	if
		p
		and (
			ad.pop_star and (ae.GetBuffInfo"Pop Star Aura"or ae.GetBuffInfo"Tidal Surge")
			or ad.scorching and ae.GetBuffInfo"Scorching Star Aura"			
or ad.gummy_star and ae.GetBuffInfo"Gummy Star Aura"			
or ae.GetBuffInfo"Festive Blessing"		
)
	then
		return nil
	end

	

	







if q and r > 0 then
		return "honey"
	end

	const w = if ad.balloons then af"HiveBalloon"else nil

	if q and w and l() then
		return "balloon"
	end

	if w then
		const x = ae.GetBuffInfo"Balloon Blessing"		
if not x or 3600 - (t - x) <= ad.convert_balloon_at * 60 then
			return n(p, u, s)
		end
	end

	if ad.convert_wait and (not h or os.clock() - h < ad.convert_wait_time) then
		return nil
	end

	if
		(w or ad.convert_honey)
		and r >= ad.convert_honey_at
		and (
			not ad.convert_field
			or h == 0
			or b.FieldName and ai(v.Position) == b.FieldName
			or (v.Position - ag.MasterRoomShop).Magnitude < 20
		)
	then
		if w and l() then
			return n(p, u, s)
		end

		if ad.convert_honey and not ae.GetBuffInfo"Festive Blessing"then
			if ad.convert_reset then
				j()
			end

			return "honey"
		end
	end

	return nil
end

local p

ac.Add("convert", function(q, r)
	if not p then
		p = g.Honeycomb.Value
	end

	if not p or (not r and not ad.convert_honey and not ad.convert_balloon) then
		return true
	end

	const s = p.Phase
	const t = p.Platform.Value
	const u = o(true, s.Value ~= "Idle")

	if not u and not r then
		return true
	elseif u == "restart" then
		return false
	end

	const v = b.Console	
v.Status(true, "Converting", if r then "honey for rbc" else u)

	while o(nil, true) and f.Heartbeat:Wait() do
		if not ak(g.SpawnPos.Value.Position, "Hive") then
			return false
		end

		

		


if ad.convert_balloon and ad.convert_enzymes and af"HiveBalloon"then
			ah(q, { Skip = true, Enzymes = true })
		end

		if ad.convert_cool_breeze and not ae.GetBuffInfo"Cool Breeze"then
			const w = af().PlayerActiveTimes
			const x = workspace:GetServerTimeNow()

			if not w.Snowflake or x - w.Snowflake> 3 then
				ae.Event.PlayerActivesCommand{
					Name = "Snowflake",
				}			
end
		end

		if t and s.Value == "Idle" then
			ae.Button("Hives", nil, g, t)

			e(function()
				return s.Value == "Idle"
			end, 2)

			if s.Value == "Idle" then
				v.Error"Failed to press convert button"			
end
		end

		if ad.convert_festive_gift then
			
		end

		e(function()
			return not c.Cancelled
		end, 1)
	end

	e(function()
		return not c.Cancelled
	end, 5)

	return not c.Cancelled
end, true, { "ComboField", "IgnoreField", "IgnoreConvert" })

ac.EnabledTasks.convert = true
return nil
end a.bF=function()local ab=a.cache.bF if not ab then ab={c=aa()}a.cache.bF=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.bE().Equip

const ad = a.f()
const ae = a.h().State

ab.Add("mask", function(af)
	const ag = ae.convert_default_mask
	const ah = ad.Character

	const ai = not ah:FindFirstChild(ag) and not ac(ag)
	return not ai
end, true, { "ComboField", "IgnoreMask" })
return nil
end a.bG=function()local ab=a.cache.bG if not ab then ab={c=aa()}a.cache.bG=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.bm()
const ae = a.bl().Pathfind
const af = a.i()

ab.Add("movetofield", function(ag)
	const ah = ac.Root
	const ai = ah.Position

	const aj = ac.FieldName
	local ak = ac.FieldPosition

	if not aj or not ak then
		return false
	end

	if af.Find(ai) == aj then
		return true
	end

	if not ad.GummyLeave() then
		return false
	end

	if aj == "Coconut Field" then
		ak += Vector3.new(0, 0, -10)
	end

	if not ae(ak, aj) then
		return false
	end

	return af.Find(ah.Position) == aj
end, true, { "IgnoreField" })

ab.EnabledTasks.movetofield = true
return nil
end a.bH=function()local ab=a.cache.bH if not ab then ab={c=aa()}a.cache.bH=ab end return ab.c end end do local function aa()a.b()


return function(ac)	
const ad = ac.Avoid or {}
	ac.Avoid = ad

	ac.IgnoreMask = true
	ac.IgnoreMats = true
	ac.IgnoreConvert = true
	ac.IgnoreSprinklers = true
	ac.IgnoreAvoidMobs = true
	ac.IgnoreStatus = true

	return ad
end
end a.bI=function()local ab=a.cache.bI if not ab then ab={c=aa()}a.cache.bI=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.v().Items

const af = a.al()
.Run
const ag = a.bI()

local ah
ab.Add("avoidmondo", function(ai)
	if ac.FieldName ~= "Mountain Top Field" then
		ah = nil
		return true
	end

	const aj = ae.Mondo
	if not aj then
		ab.EnabledTasks.avoidmondo = nil
		ah = nil
		return true
	end

	if not ah or not ah.Parent then
		const ak = aj:FindFirstChild"HumanoidRootPart"		
ah = if ak and ak:IsA"BasePart"then ak else nil
	end

	if not ah then
		return true
	end

	const ak = if ad.stingers then ad.stingers_wl["Mondo Chick"] else nil
	const b = if ad.starsaw then ad.starsaw_wl["Mondo Chick"] else nil

	if ak or b then
		af(ai, {
			Skip = true,
			Stingers = ak,
			StarSaw = b,
		})
	end

	const c = ag(ai)
	c[ah] = 40

	ai.Range = nil
	return true
end, true, { "IgnoreField" })
return nil
end a.bJ=function()local ab=a.cache.bJ if not ab then ab={c=aa()}a.cache.bJ=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.h().State
const ad = a.v().Items
const ae = a.a()
.LocalPlayer

const af = a.al()
.Run
const ag = a.bI()

local ah
ab.Add("avoidsnail", function(ai)
	const aj = ad.StumpSnail

	if not aj then
		ab.EnabledTasks.avoidsnail = nil
		ah = nil
		return true
	end

	if ah and not ah.Parent then
		ah = nil
	end

	if not ah then
		const ak = aj:FindFirstChild"Target"		const b = aj:FindFirstChild"HumanoidRootPart"
		
if b and b:IsA"BasePart"and ak and ak:IsA"ObjectValue"then
			const c = ak.Value

			if c and c.Name == ae.Name then
				ah = b
			end
		end
	end

	if not ah then
		return true
	end

	local ak = if ac.stingers then ac.stingers_wl["Stump Snail"] else nil
	local b = if ac.starsaw then ac.starsaw_wl["Stump Snail"] else nil

	if ak or b then
		af(ai, {
			Skip = true,
			Stingers = ak,
			StarSaw = b,
		})
	end

	const c = ag(ai)
	c[ah] = 25

	ai.Range = nil
	return true
end, true, { "IgnoreField" })
return nil
end a.bK=function()local ab=a.cache.bK if not ab then ab={c=aa()}a.cache.bK=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.v().Items
const ae = a.bI()

ab.Add("avoidvicious", function(af)
	const ag = ad.Vicious

	if not ag then
		ab.EnabledTasks.avoidvicious = nil
		return true
	end

	if ag.Field ~= ac.FieldName then
		return true
	end

	const ah = ae(af)
	for ai, aj in ad.Avoid do
		ah[ai] = aj
	end

	af.Origin = ag.Root.Position
	af.Range = 30

	local ai = workspace.Particles.WTs:FindFirstChild"WaitingThorn"	
if ai and ai:IsA"BasePart"then
		af.Loot = true
		af.Origin = ai.Position + Vector3.new(0, 0, 5)
		af.Range = 6
	end

	return true
end, true, { "IgnoreField" })
return nil
end a.bL=function()local ab=a.cache.bL if not ab then ab={c=aa()}a.cache.bL=ab end return ab.c end end do local function aa()a.b()

const ac = a.g()
const ad = a.f()

const ae = a.bI()
const af = a.v().Items.Aphid

local ag
local ah

ac.Add("avoidaphid", function(ai)
	if ag and not ag.Parent then
		ag = nil
		ah = nil
	end

	if not ag then
		for aj, ak in af do
			if ak.Field == ad.FieldName then
				ag = aj
				ah = ak
				break
			end
		end
	end

	const aj = ag
	const ak = ah

	if not aj or not ak then
		return true
	end

	const b = ae(ai)
	b[ak.Root] = 20

	ai.Origin = ak.Root.Position
	ai.Range = 60

	return true
end, true, { "IgnoreField" })
return nil
end a.bM=function()local ab=a.cache.bM if not ab then ab={c=aa()}a.cache.bM=ab end return ab.c end end do local function aa()

return nil
end a.bN=function()local ab=a.cache.bN if not ab then ab={c=aa()}a.cache.bN=ab end return ab.c end end do local function aa()a.b()


return function(ac, ad, ae)	
const af, ag, ah = ad.X, ad.Y, ad.Z
	const ai = ae.X - af
	const aj = ae.Y - ag
	const ak = ae.Z - ah

	const b = ai * ai + aj * aj + ak * ak
	

	for c, d in ac do
		const e = if typeof(c) == "Vector3" then c else c.Position
		const f = d * d

		
		const g, h, i = e.X - af, e.Y - ag, e.Z - ah

		
		const j, k, l = g - ai, h - aj, i - ak
		if j * j + k * k + l * l < f then return true end

		
		const m = g * g + h * h + i * i
		if m <= f then continue end

		
		const n = g * ai + h * aj + i * ak

		if n > 0 and n < b then
			const o = n / b

			const p = g - ai * o
			const q = h - aj * o
			const r = i - ak * o

			if p * p + q * q + r * r < f then
				return true
			end
		end
	end

	return false
end
end a.bO=function()local ab=a.cache.bO if not ab then ab={c=aa()}a.cache.bO=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.a()
.RunService

return function(
	ae,
	af,
	ag,
	ah,
	ai)	
const aj, ak = ac.Root, ac.Humanoid
	local b = aj.Position

	const c = os.clock()
	local d = 0

	while true do
		if ae.Cancelled or ae.Cancelled2 or not af[ag] then
			return false
		end

		const e = aj.Position
		const f = ag.X - e.X
		const g = ag.Z - e.Z
		const h = f * f + g * g

		if h < ah then
			break
		end

		ak:Move(Vector3.new(f, 0, g).Unit, false)
		const i = ad.PreRender:Wait()

		const j = aj.Position
		const k = j - b

		if os.clock() - c > 0.2 and k:Dot(k) < 0.01 then
			d += i
			if d > 0.1 then
				return true
			end
		else
			b = j
			d = 0
		end
	end

	while not ae.Cancelled and not ae.Cancelled2 and af[ag] do
		if ai then
			ak:Move(Vector3.zero, false)
			ad.PreRender:Wait()
		else
			ad.Heartbeat:Wait()
		end
	end

	return true
end
end a.bP=function()local ab=a.cache.bP if not ab then ab={c=aa()}a.cache.bP=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.v().Items.ComboCoconut

const af = a.E()
const ag = a.bO()

const ah = a.d()
.GetBuffInfo
const ai = a.bP()

ab.Add("combo", function(aj, ak)
	if not next(ae) then
		ab.EnabledTasks.combo = nil
		return true
	end

	
	const b = ac.FieldName
	if not b then return false end
	

	if ad.combo_amount < 100 then
		const c, d = ah"Coconut Combo"
		if c and d and os.time() - c < 10 and d >= ad.combo_amount then
			return true
		end
	end

	const c = ac.Humanoid.WalkSpeed
	const d = ac.Root.Position

	const e = os.clock()
	local f

	for g, h in ae do
		if af(g, h, ae, g) ~= b then
			continue
		end

		if ak then
			print("background combo", g, h.End - e)
			const i = g.X - d.X
			const j = g.Z - d.Z
			const k = i * i + j * j

			const l = math.sqrt(k) / c
			const m = e + l

			if h.End - m > 1 then
				continue
			end
		end

		if aj.Avoid and ag(aj.Avoid, d, g) then
			continue
		end

		f = g
		break
	end

	if not f then
		return true
	end

	return ai(aj, ae, f, 64, ak)
end, true, { "Loot", "NoWait" })
return nil
end a.bQ=function()local ab=a.cache.bQ if not ab then ab={c=aa()}a.cache.bQ=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()
const ad = a.h().State
const ae = a.Q()

const af = a.C()
const ag = a.bm().FarmParticle

const ah = a.d()
const ai = ah.Event
const aj = ah.Cache

const ak= {
	["Silver Soakers"] = {
		Vector3.new(-12, 0, -12),
		Vector3.new(12, 0, 12),
	},
	["Golden Gushers"] = {
		Vector3.new(12, 0, -12),
		Vector3.new(-16, 0, -12),
		Vector3.new(0, 0, 12),
	},
	["Diamond Drenchers"] = {
		Vector3.new(-16, 0, 0),
		Vector3.new(16, 0, 0),
		Vector3.new(0, 0, 16),
		Vector3.new(0, 0, -16),
	},
}

ab.Add("sprinklers", function(b)
	if not ad.auto_sprinklers then return true end
	const c = ac.FieldName
	const d = ac.FieldPosition

	if not c or not d then
		return true
	end

	if ac.SprinklersField == c or ae.Field ~= c and ad.follow_sprinkler_only then
		return true
	end

	const e = aj().EquippedSprinkler
	local f
	
if b.OneSprinkler and b.Origin then
		f = { b.Origin }
	elseif e == "The Supreme Saturator" or e == "Basic Sprinkler" then
		f = { d }
	else
		
		const g = if e then ak[e] else nil
		if not g then return true end
		

		f = {}
		for h, i in g do
			f[h] = d + i
		end
	end

	const g = #f
	for h, i in f do
		if b.Cancelled or b.Cancelled2 or not ag(i, 4) then
			return false
		end

		task.wait(0.1)
		if h > 1 then
			af.Jump()
			task.wait(0.2)
		end

		af.WaitUntilLanded(ac.Character, ac.Humanoid)
		if b.Cancelled or b.Cancelled2 then
			return false
		end

		ai.PlayerActivesCommand{
			Name = "Sprinkler Builder",
		}
		
if h < g then
			task.wait(0.8)
		end
	end

	ac.SprinklersField = c
	return true
end, true, { "ComboField", "Loot", "IgnoreSprinklers" })
return nil
end a.bR=function()local ab=a.cache.bR if not ab then ab={c=aa()}a.cache.bR=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.al()
.Run

ab.Add("materials", ac, true, { "IgnoreMats" })
return nil
end a.bS=function()local ab=a.cache.bS if not ab then ab={c=aa()}a.cache.bS=ab end return ab.c end end do local function aa()return function(ab, ac, ad)
	if ac and ad then
		const ae = ab.X - ac.X
		const af = ab.Z - ac.Z
		const ag = ae * ae + af * af

		if ag > ad * ad then
			return false
		end
	end

	return true
end
end a.bT=function()local ab=a.cache.bT if not ab then ab={c=aa()}a.cache.bT=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.v().Items
const ae = ad.Flame

const af = a.E()
const ag = a.bT()
const ah = a.bO()

const ai = a.h().State
const aj = a.d()
.GetBuffInfo
const ak = a.bm().FarmParticle

const b = 15
const c = b * b

ab.Add("xflame", function(d)
	const e = ac.FieldName
	const f = ac.FieldPosition
	const g = ac.FieldSize

	if not e or not f or not g then
		return false
	end
local h, i =aj"Scorching Star Aura"	
if not i or ai.scorching_score ~= 0 and i > ai.scorching_score then
		return true
	end

	
	const j, k = aj"Precision"	
const l = j and ai.precise and k == 10 and os.time() - j > 40

	if l then
		
		if ab.EnabledTasks.precise then
			const m = ad.Precise
			const n = ad.PreciseCollected

			if not next(m) then
				ab.EnabledTasks.preciseavoid = nil
				ab.EnabledTasks.precisemaintain = nil
				ab.EnabledTasks.precise = nil
			else
				const o = ac.Humanoid.WalkSpeed
				const p = ac.Root.Position

				local q
				local r, s

				for t, u in m do
					if u.Touched or u.Field ~= e or n[t] then
						continue
					end

					const v = u.Position
					const w = v.X - p.X
					const x = v.Z - p.Z
					const y = w * w + x * x

					if u.End - os.clock() - 0.5 < y / (o * o) then
						continue
					end

					if s and y >= s or d.Avoid and ah(d.Avoid, p, v) then
						continue
					end

					q = t
					r = v
					s = y
				end

				if r then
					ak(r, 6, m, q, nil, true)
					return false
				end
			end
		end

		
		const m = ad.Field[e]
		if not m then
			return false
		end

		const n = m.BuffToken
		const o = ac.Root.Position

		local p
		local q, r

		for s, t in n do
			const u = t.Pos
			if t.Name ~= "Precision" or not d.IgnoreHeight and math.abs(u.Y - o.Y) > 6 then
				continue
			end

			const v = u.X - o.X
			const w = u.Z - o.Z
			const x = v * v + w * w

			if r and x >= r or d.Avoid and ah(d.Avoid, o, u) then
				continue
			end

			p = s
			q = u
			r = x
		end

		if q and not ak(q, 4, n, p, true) then
			return true
		end
	end

	const m = {}

	for n, o in ae do
		
		if af(n, o, ae, n) ~= e
			or not ag(n, d.Origin, d.Range)
		then
			continue
		end

		m[n] = true
	end

	const n = ac.Root.Position
	const o = n.Y

	const p = g.X * 0.5
	const q = g.Z * 0.5

	local r = 0
	local s, t

	for u = f.X - p, f.X + p, 3 do
		for v = f.Z - q, f.Z + q, 3 do
			local w = 0
			local x = 0

			for y in m do
				const z = y.X - u
				const A = y.Z - v
				const B = z * z + A * A

				if B <= c then
					w += 1
					x += B
				end
			end

			if
				(w > r or t and w == r and w > 0 and x < t)
				and not (d.Avoid and ah(d.Avoid, n, Vector3.new(u, o, v)))
			then
				t = x
				r = w
				s = Vector3.new(u, 0, v)
			end
		end
	end

	return if s then ak(s, 5) else true
end, true, { "Loot" })
return nil
end a.bU=function()local ab=a.cache.bU if not ab then ab={c=aa()}a.cache.bU=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.v().Items
const ae = ad.Precise

const af = a.h().State
const ag = a.bO()

const ah = a.bm().FarmParticle
const ai = a.a()
.WaitWhile

ab.Add("xflamelineup", function(aj)
	const ak = ac.FieldName
	const b = ac.FieldPosition

	if not ak or not b then
		return false
	end

	const c = ad.XFlame
	const d = ad.Scorching

	
	if
		not c or c < 18
		or not ad.ScorchingActive and (not d or d < af.xflame_tokens)
	then
		return true
	end

	const e = if c >= 22 then 30 else 40
	aj.Range = e

	aj.Origin = b
	aj.XFlame = true

	if not ab.EnabledTasks.precise then
		return true
	end

	if not next(ae) then
		ab.EnabledTasks.preciseavoid = nil
		ab.EnabledTasks.precisemaintain = nil
		ab.EnabledTasks.precise = nil
		return false
	end

	
	const f = ac.Humanoid.WalkSpeed
	const g = ac.Root.Position

	local h
	local i, j

	for k, l in ae do
		if l.Field ~= ak then
			continue
		end

		const m = l.Position
		const n = m.X - b.X
		const o = m.Z - b.Z
		const p = n * n + o * o

		if l.End - os.clock() - 0.5 < p / (f * f) then
			continue
		end

		if
			j and p >= j
			or p > e * e
			or aj.Avoid and ag(aj.Avoid, g, m)
		then
			continue
		end

		h = k
		i = m
		j = p
	end

	if not i or not ah(i, 6, ae, h, nil, true) then
		return true
	end

	ai(function()
		return not aj.Cancelled and not aj.Cancelled2 and h ~= nil and ae[h] ~= nil
	end, 4)

	return true
end, true, { "Avoid", "Loot", "Range", "Origin" })
return nil
end a.bV=function()local ab=a.cache.bV if not ab then ab={c=aa()}a.cache.bV=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.d()
.GetBuffInfo

const af = a.v().Items
const ag = af.PreciseCollected
const ah = af.PreciseGroup
const ai = af.Precise

const aj = a.bT()
const ak = a.bO()

const b = a.a()
const c = b.LocalPlayer.CoreStats
const d = c.Capacity
const e = c.Pollen

ab.Add("preciseavoid", function(f)
	if not next(ai) then
		ab.EnabledTasks.preciseavoid = nil
		ab.EnabledTasks.precisemaintain = nil
		ab.EnabledTasks.precise = nil
		return false
	end

	
	const g = ac.FieldName
	if not g then return false end
	

	const h = ad.convert_precise_stand
		and e.Value / d.Value * 100 >= ad.convert_precise_stand_at

	if not ad.precise and not h then
		return true
	end

	const i, j = ae"Precision"
	
	local k = if ad.scorching then ae"Scorching Star Aura"else nil

	
	if k then
		local l = 0
		for m in af.PreciseMark do
			l += 1
		end

		if l < 3 then
			k = false
		end
	end

	
	const l = i
		and not k
		and ad.precise_mark
		and j == 10
		and os.time() - i < 30

	const m = ac.Humanoid.WalkSpeed
	const n = ac.Root.Position

	local o, p
	local q, r

	for s, t in ai do
		if t.Touched or t.Field ~= g or ag[s] then
			continue
		end

		local u = "Collect"
		if l then
			u = nil
			local v = 0
			const w = ah[s]

			for x, y in ah do
				if w == y then
					v += 1
					const z = ai[x]

					if z and not z.Mark and z.Touched then
						u = "Collect"
					end
				end
			end

			if not u then
				if v == 3 and t.Mark then
					u = "Purple"
				else
					const x = f.Avoid or {}
					f.Avoid = x

					x[t.Position] = 8
				end
			end
		end

		if u then
			const v = t.Position
			const w = v.X - n.X
			const x = v.Z - n.Z
			const y = w * w + x * x

			if t.End - os.clock() - 0.5 < y / (m * m) then
				continue
			end

			if
				r and y >= r
				or f.XFlame and not aj(v, f.Origin, f.Range)
				or f.Avoid and ak(f.Avoid, n, v)
			then
				continue
			end

			o = s
			q = v
			r = y
			p = u
		end
	end

	if o and p and q then
		f.Precise = {
			ID = o,
			Action = p,
			Pos = q,
		}
	end

	return true
end, true, { "Loot" })
return nil
end a.bW=function()local ab=a.cache.bW if not ab then ab={c=aa()}a.cache.bW=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()
const ad = a.d()
.GetBuffInfo

ab.Add("precisemaintain", function(ae)
	if not ae.Precise then
		return true
	end

	const af, ag = ad"Precision"	if af and ag and ag >= 10 and os.time() - af <= 40 then
		return true
	end

	for ah, ai in ab.Fallback do
		if ai.Name == "precise" then
			ac.Task2 = ai
			return ai.FN(ae)
		end
	end

	return true
end, true, { "Loot" })
return nil
end a.bX=function()local ab=a.cache.bX if not ab then ab={c=aa()}a.cache.bX=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.bP()
const ae = a.E()
const af = a.bT()
const ag = a.bO()







const function ah(ai, aj)	
const ak, b = aj.X - ai.X, aj.Z - ai.Z
	return math.sqrt(ak * ak + b * b)
end

const function ai(aj, ak, b)	
return ak < aj.ArriveTime and (not b or aj.EndTime - ak <= 1)
end

const function aj(ak, b, c, d)	
return ak > c or (ak == c and b < d)
end

return function(
	ak,
	b,
	c,
	d,
	e,
	f,
	g,
	h
)	
const i = math.sqrt(e)

	while not ak.Cancelled and not ak.Cancelled2 do
		const j = ac.Root.Position
		const k = ac.Humanoid.WalkSpeed

		const l = os.clock()
		const m = ak.Avoid
		const n= {}

		for o, p in b do
			const q = math.min(p.Start + d, p.End)
			if q <= l or (f and not af(o, ak.Origin, ak.Range)) then
				continue
			end

			if ae(o, p, b, o) == c then
				n[#n + 1] = { Pos = o, ArriveTime = q, EndTime = p.End }
			end
		end

		table.sort(n, function(o, p)
			return o.EndTime < p.EndTime
		end)

		const o = #n
		local p, q, r = 0, math.huge, math.huge

		const s = table.create(o, 1)
		const t = table.create(o, 0)
		local u
		
for v = o, 1, -1 do
			const w = n[v]
			const x = w.Pos

			local y = w.EndTime
			local z = 1

			if k > 0 then
				for A = v + 1, o do
					const B = n[A]
					if B.ArriveTime <= w.EndTime then
						continue
					end

					const C = 1 + s[A]
					const D = t[A]

					if not aj(C, D, z, y) then
						continue
					end

					const E = ah(x, B.Pos)
					const F = w.EndTime + E / k

					if
						not ai(B, F, g)
						or m and ag(m, x, B.Pos)
					then
						continue
					end

					z = C
					y = D
				end
			end

			s[v] = z
			t[v] = y

			if aj(p, q, z, y) then
				continue
			end

			const A = p == z and q == y
			const B = ah(j, x)

			const C = if B < i
				then l
				elseif k > 0 then l + (B - i + 0.1) / k
				else math.huge

			if
				not ai(w, C, g)
				or (A and C >= r)
				or m and ag(m, j, x)
			then
				continue
			end

			u = x
			p = z
			q = y
			r = C
		end

		if not u then
			return true
		end

		if h then
			ak.Priority = h
		end

		if not ad(ak, b, u, e, g) then
			return false
		end
	end

	return true
end
end a.bY=function()local ab=a.cache.bY if not ab then ab={c=aa()}a.cache.bY=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.v().Items.Shower
const ae = a.bY()

ab.Add("showers", function(af, ag)
	if not next(ad) then
		ab.EnabledTasks.showers = nil
		return true
	end

	
	const ah = ac.FieldName
	if not ah then return false end
	

	return ae(af, ad, ah, 1.75, 25, true, ag)
end, true, { "Loot", "NoWait" })
return nil
end a.bZ=function()local ab=a.cache.bZ if not ab then ab={c=aa()}a.cache.bZ=ab end return ab.c end end do local function aa()a.b()


const ac = 3
const ad = (ac * 2) ^ 2
const ae = 1








const function af(ag, ah, ai)
	ag[ah][ai] = ""
	ag[ai][ah] = ""
end

const function ag(ah, ai)	
const aj = if ai > ac then ai - ac else ai
	const ak = math.floor(aj / ac)
	const b = ah - (ak * ac) * 0.5
	return b, ak + 1
end

const function ah(ai, aj)	
const ak, b, c = aj.X, aj.Y, aj.Z

	for d, e in ai do
		const f = e.X - ak
		const g = e.Y - b
		const h = e.Z - c

		if f * f + g * g + h * h < e.RadiusSquared then
			return true
		end
	end

	return false
end

return function(ai, aj, ak)
	const b, c = ag(ai.X, aj.X)
	const d, e = ag(ai.Z, aj.Z)
	const f = math.floor(ai.Y - aj.Y * 0.5 + ae)

	const g= {}
	const h= {}

	const i= {}
	const j= {}

	if ak then
		for k, l in ak do
			const m = if typeof(k) == "Vector3" then k else k.Position

			table.insert(j, {
				X = m.X,
				Y = m.Y,
				Z = m.Z,
				RadiusSquared = l * l,
			})
		end
	end

	const k = #j > 0
	local l = 1

	for m = 1, c do
		const n = math.floor(b + ac * (m - 1))
		const o= {}

		for p = 1, e do
			const q = math.floor(d + ac * (p - 1))
			const r = Vector3.new(n, f, q)

			if not k or not ah(j, r) then
				const s = l
				l += 1

				g[s] = r
				h[s] = {}
				o[p] = s
			end
		end

		i[m] = o
	end

	for m = 1, c do
		const n = i[m - 1]
		const o = i[m]
		const p = i[m + 1]

		for q = 1, e do
			
			const r = o[q]
			if not r then continue end
			

			const s = o[q + 1]
			if s then
				af(h, r, s)
			end

			if p then
				const t = p[q]
				if t then
					af(h, r, t)
				end

				const u = p[q + 1]
				if u then
					af(h, r, u)
				end
			end

			if n then
				const t = n[q + 1]
				if t then
					af(h, r, t)
				end
			end
		end
	end

	const m= {}
	local n = 0

	for o = 1, c do
		const p = i[o]
		const q = o == 1 or o == c

		for r = 1, e do
			
			const s = p[r]
			if not s then continue end
			

			if not next(h[s]) then
				g[s] = nil
				h[s] = nil
			elseif q or r == 1 or r == e then
				n += 1
				m[n] = s
			end
		end
	end

	for o = 1, n - 1 do
		const p = m[o]
		const q = h[p]
		const r = g[p]
		const s, t, u = r.X, r.Y, r.Z

		for v = o + 1, n do
			const w = m[v]

			if not q[w] then
				const x = g[w]
				const y = x.X - s
				const z = x.Y - t
				const A = x.Z - u

				if y * y + z * z + A * A < ad then
					af(h, p, w)
				end
			end
		end
	end

	return g, h
end
end a.b_=function()local ab=a.cache.b_ if not ab then ab={c=aa()}a.cache.b_=ab end return ab.c end end do local function aa()a.b()

const ac = a.b_()












local ad

const function ae(af, ag, ah, ai)	
if af.FieldPosition ~= ag or af.FieldSize ~= ah then
		return false
	end

	local aj = 0

	if ai then
		for ak, b in ai do
			aj += 1

			if
				af.Avoid[ak] ~= b
				or typeof(ak) ~= "Vector3" and af.Positions[ak] ~= ak.Position
			then
				return false
			end
		end
	end

	return aj == af.AvoidCount
end

return function(af, ag, ah)	
const ai = ad
	if ai and ae(ai, af, ag, ah) then
		return ai
	end

	const aj= {}
	local ak = 0

	if ah then
		for b in ah do
			ak += 1
			if typeof(b) ~= "Vector3" then
				aj[b] = b.Position
			end
		end
	end

	const b, c = ac(af, ag, ah)
	const d = {}

	for e in b do
		table.insert(d, e)
	end

	const e= {
		FieldPosition = af,
		FieldSize = ag,
		Avoid = if ah then table.clone(ah) else {},
		Positions = aj,
		AvoidCount = ak,
		Waypoints = b,
		Connections = c,
		PointIds = d,
	}

	ad = e
	return e
end
end a.b0=function()local ab=a.cache.b0 if not ab then ab={c=aa()}a.cache.b0=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.bm().FarmParticle
const af = a.bO()

const ag = a.v().Items
const ah = ag.Precise
const ai = ag.PreciseCollected

const aj = a.b0()
const ak = a.bl().GetPath
const b = a.d()
.GetBuffInfo

const c = a.a()
const d = c.RunService
const e = c.WaitWhile

const f = c.LocalPlayer.CoreStats
const g = f.Capacity
const h = f.Pollen

ab.Add("precise", function(i)
	const j = i.Precise
	if not j then
		return true
	end

	local k = ad.convert_precise_stand
		and h.Value / g.Value * 100 >= ad.convert_precise_stand_at

	local l = j.ID
	local m = j.Pos

	if j.Action == "Purple" then
		const n = ac.FieldPosition
		const o = ac.FieldSize

		if not n or not o then
			return true
		end

		const p = aj(n, o, i.Avoid)
		const q = ak(ac.Root.Position, m, nil, p.Waypoints, p.Connections)

		if i.Cancelled or i.Cancelled2 then
			return false
		elseif not q then
			const r = ac.Console			r.Warn"No path to precise found"
			
ai[l] = true
			return false
		else
			for r, s in ipairs(q) do
				if not ae(s.Position, 4, ah, l) then
					return false
				end
			end

			k = ad.convert_precise_stand
				and h.Value / g.Value * 100 >= ad.convert_precise_stand_at

			ai[l] = true

			if k or ad.convert_precise_stand and not b"Scorching Star Aura"then
				i.Priority = ab.Priorities.preciseavoid
				const r = os.clock() + 4

				while not i.Cancelled and not i.Cancelled2 and ah[l] and os.clock() < r do
					d.Heartbeat:Wait()
				end
			end

			return true
		end
	elseif k then
		
		const n = ac.FieldName
		if not n then return false end
		

		const o = ac.Root
		const p = ac.Humanoid.WalkSpeed
		const q = os.clock() + 4

		while m and os.clock() < q and d.Heartbeat:Wait() do
			if not ae(m, 6, ah, l, nil, true) then
				return false
			end

			local r, s = 0, 0
			local t, u, v

			for w, x in ah do
				s += 1

				if
					not x.Touched
					and x.Field == n
					and not ai[w]
					and not (i.Avoid and af(i.Avoid, o.Position, x.Position))
				then
					const y = x.Position.X - o.Position.X
					const z = x.Position.Z - o.Position.Z
					const A = y * y + z * z

					if x.End - os.clock() - 0.5 < A / (p * p) then
						continue
					end

					r += 1
					if not v or A < v then
						u = x.Position
						v = A
						t = w
					end
				end
			end

			if s > 2 and r == 0 then
				i.Priority = ab.Priorities.preciseavoid

				e(function()
					return not i.Cancelled and not i.Cancelled2 and l ~= nil and ah[l] ~= nil
				end, 4)

				return true
			else
				m = u
				l = t
			end
		end
	elseif not ae(m, 6, ah, l, nil, true) then
		return true
	end

	return true
end, true, { "Loot" })
return nil
end a.b1=function()local ab=a.cache.b1 if not ab then ab={c=aa()}a.cache.b1=ab end return ab.c end end do local function aa()
const ab= {
	["Brown Bear Morph"] = "rbxassetid://1472425802",
	["Panda Bear Morph"] = "rbxassetid://1472580249",
	["Polar Bear Morph"] = "rbxassetid://1472532912",
	["Mother Bear Morph"] = "rbxassetid://2032949183",
	["Black Bear Morph"] = "rbxassetid://1472491940",
	["Science Bear Morph"] = "rbxassetid://1489734171",
	["Gummy Bear Morph"] = "rbxassetid://1837410537",
}

return ab
end a.b2=function()local ab=a.cache.b2 if not ab then ab={c=aa()}a.cache.b2=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.v().Items
const ae = ad.DupedSmiley

const af = a.h()
const ag = a.as()
const ah = a.b2()
const ai = a.d()
.GetBuffInfo

const aj = a.E()
const ak = a.bT()
const b = a.bO()

const c = a.a()
const d = c.RunService

const e = {
	inspire = "Inspire",
	focus = "Focus",
	red = "Red Boost",
	blue = "Blue Boost",
}

ab.Add("dupedsmiley", function(f)
	if not next(ae) then
		ab.EnabledTasks.dupedsmiley = nil
		return false
	end

	
	const g = ac.FieldName
	if not g then return false end
	

	local h = true
	if af.State.smiley then
		for i, j in ag do
			const k = j.value

			if k == "morph" then
				for l in ah do
					if ai(l) then
						h = false
						break
					end
				end

				if not h then
					break
				end
			elseif k == "love" and not ai"Baby Love"then
				h = false
				break
			elseif k == "inspire" or k == "focus" or k == "red" or k == "blue" then
				const l = af.Values[`{k}_min`]
				if type(l) ~= "number" then
					continue
				end
local m, n =ai(e[k])
				if not n or n < l then
					h = false
					break
				end
			elseif k == "duped" then
				local l = 0

				for m, n in { ad.DupedBear, ad.DupedSmiley, ad.DupedTokens } do
					for o in pairs(n) do
						l += 1
					end
				end

				if l < af.State.smiley_duped_min then
					h = false
					break
				end
			elseif k == "marks" then
				local l = 0

				for m, n in { ad.Mark, ad.PreciseMark } do
					for o in n do
						l += 1
					end
				end

				if l < af.State.smiley_marks_min then
					h = false
					break
				end
			end
		end
	end

	const i, j = ac.Root, ac.Humanoid
	const k = i.Position

	local l
	local m, n

	for o, p in ae do
		if not h and p.End - os.clock() > 6 then
			continue
		end

		const q = p.Position
		if aj(q, p, ae, o) ~= g then
			continue
		end

		const r = q.X - k.X
		const s = q.Z - k.Z
		const t = r * r + s * s

		if
			n and t >= n
			or f.XFlame and not ak(q, f.Origin, f.Range)
			or f.Avoid and b(f.Avoid, k, q)
		then
			continue
		end

		l = o
		m = p
		n = t
	end

	if not m then
		return true
	end

	const o = os.clock()
	local p = i.Position
	local q = 0

	while true do
		if f.Cancelled or f.Cancelled2 or l and not ae[l] then
			return true
		end

		const r = m.Position.X - k.X
		const s = m.Position.Z - k.Z
		const t = r * r + s * s

		if m.ChargeStart or t < 16 then
			break
		end

		j:Move(Vector3.new(r, 0, s).Unit, false)
		local u = d.PreRender:Wait()

		if os.clock() - o > 0.2 and (i.Position - p).Magnitude < 0.1 then
			q += u
			if q > 0.1 then
				return true
			end
		else
			p = i.Position
			q = 0
		end
	end

	while
		not f.Cancelled
		and not f.Cancelled2
		and m.ChargeStart
		and os.clock() - m.ChargeStart < 1
	do
		d.Heartbeat:Wait()
	end

	return true
end, true, { "Loot" })
return nil
end a.b3=function()local ab=a.cache.b3 if not ab then ab={c=aa()}a.cache.b3=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.v().Items.DupedBear
const ae = a.b2()
const af = a.d()
.GetBuffInfo

const ag = a.E()
const ah = a.bT()
const ai = a.bO()

const aj = a.a()
const ak = aj.RunService

const b = {}
for c, d in ae do
	b[d] = c
end

ab.Add("dupedbear", function(c)
	if not next(ad) then
		ab.EnabledTasks.dupedbear = nil
		return false
	end

	
	const d = ac.FieldName
	if not d then return false end
	

	const e, f = ac.Root, ac.Humanoid
	const g = e.Position

	local h
	local i, j

	for k, l in ad do
		if not l.IconId or l.End - os.clock() > 6 and af(b[l.IconId]) then
			continue
		end

		const m = l.Position
		if ag(m, l, ad, k) ~= d then
			continue
		end

		const n = m.X - g.X
		const o = m.Z - g.Z
		const p = n * n + o * o

		if
			j and p >= j
			or c.XFlame and not ah(m, c.Origin, c.Range)
			or c.Avoid and ai(c.Avoid, g, m)
		then
			continue
		end

		h = k
		i = l
		j = p
	end

	if not i then
		return true
	end

	const k = os.clock()
	local l = g
	local m = 0

	while true do
		if c.Cancelled or c.Cancelled2 or h and not ad[h] then
			return true
		end

		const n = i.Position.X - g.X
		const o = i.Position.Z - g.Z
		const p = n * n + o * o

		if i.ChargeStart or p < 16 then
			break
		end

		f:Move(Vector3.new(n, 0, o).Unit, false)
		const q = ak.PreRender:Wait()

		if os.clock() - k > 0.2 and (e.Position - l).Magnitude < 0.1 then
			m += q
			if m > 0.1 then
				return true
			end
		else
			l = e.Position
			m = 0
		end
	end

	while
		not c.Cancelled
		and not c.Cancelled2
		and i.ChargeStart
		and os.clock() - i.ChargeStart < 1
	do
		ak.Heartbeat:Wait()
	end

	return true
end, true, { "Loot" })
return nil
end a.b4=function()local ab=a.cache.b4 if not ab then ab={c=aa()}a.cache.b4=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.v().Items.Field
const ae = a.bm().FarmParticle

const af = a.bT()
const ag = a.bO()

ab.Add("petals", function(ah)
	const ai = ac.FieldName
	const aj = if ai then ad[ai] else nil
	const ak = if aj then aj.Petal else nil

	if not ak then
		return false
	end

	const b = ac.Root
	const c = b.Position

	local d
	local e, f

	for g in pairs(ak) do
		const h = g.X - c.X
		const i = g.Z - c.Z
		const j = h * h + i * i

		if
			f and j >= f
			or not af(g, ah.Origin, ah.Range)
			or ah.Avoid and ag(ah.Avoid, c, g)
		then
			continue
		end

		d = g
		e = g
		f = j
	end

	return if e and d then ae(e, 5, ak, d, true) else true
end, true, { "Loot" })
return nil
end a.b5=function()local ab=a.cache.b5 if not ab then ab={c=aa()}a.cache.b5=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.v().Items.DupedTokens
const ae = a.h().State

const af = a.E()
const ag = a.bT()
const ah = a.bO()

const ai = a.a()
const aj = ai.RunService

ab.Add("dupedtokens", function(ak)
	if not next(ad) then
		ab.EnabledTasks.dupedtokens = nil
		return true
	end

	
	const b = ac.FieldName
	if not b then return false end
	

	const c, d = ac.Root, ac.Humanoid
	const e = c.Position

	local f
	local g, h

	for i, j in ad do
		if not j.IconId or not ae.duped_tokens_wl[j.IconId] then
			ad[i] = nil
			continue
		end

		const k = j.Position
		if af(k, j, ad, i) ~= b then
			continue
		end

		const l = k.X - e.X
		const m = k.Z - e.Z
		const n = l * l + m * m

		if
			h and n >= h
			or ak.XFlame and not ag(k, ak.Origin, ak.Range)
			or ak.Avoid and ah(ak.Avoid, e, k)
		then
			continue
		end

		f = i
		g = j
		h = n
	end

	if not g then
		return true
	end

	const i = os.clock()
	local j = e
	local k = 0

	while true do
		if ak.Cancelled or ak.Cancelled2 or f and not ad[f] then
			return true
		end

		const l = g.Position.X - e.X
		const m = g.Position.Z - e.Z
		const n = l * l + m * m

		if g.ChargeStart or n < 16 then
			break
		end

		d:Move(Vector3.new(l, 0, m).Unit, false)
		const o = aj.PreRender:Wait()

		if os.clock() - i > 0.2 and (c.Position - j).Magnitude < 0.1 then
			k += o
			if k > 0.1 then
				return true
			end
		else
			j = c.Position
			k = 0
		end
	end

	while
		not ak.Cancelled
		and not ak.Cancelled2
		and g.ChargeStart
		and os.clock() - g.ChargeStart < 1
	do
		aj.Heartbeat:Wait()
	end

	return true
end, true, { "Loot" })
return nil
end a.b6=function()local ab=a.cache.b6 if not ab then ab={c=aa()}a.cache.b6=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.v().Items.Coconut

const af = a.bY()

const ag = a.a()
const ah = ag.LocalPlayer.CoreStats
const ai = ah.Capacity
const aj = ah.Pollen

ab.Add("coconuts", function(ak)
	if not next(ae) then
		ab.EnabledTasks.coconuts = nil
		return false
	end

	
	const b = ac.FieldName
	if not b then return false end
	

	const c = ad.convert_coconut_stand
		and aj.Value / ai.Value * 100 >= ad.convert_coconut_stand_at

	if not c and not ad.coconuts then
		return true
	end

	return af(
		ak,
		ae,
		b,
		2.5,
		64,
		ak.XFlame == true,
		nil,
		if c then ab.Priorities.preciseavoid else nil
	)
end, true, { "Loot", "NoWait" })
return nil
end a.b7=function()local ab=a.cache.b7 if not ab then ab={c=aa()}a.cache.b7=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.v().Items.Field
const ae = a.bm().FarmParticle

const af = a.bT()
const ag = a.bO()

ab.Add("tokenlink", function(ah)
	const ai = ac.FieldName
	const aj = if ai then ad[ai] else nil
	const ak = if aj then aj.TokenLink else nil

	if not ak then
		return false
	end

	const b = ac.Root
	const c = b.Position

	local d, e
	local f

	for g, h in ak do
		if not ah.IgnoreHeight and math.abs(h.Y - c.Y) > 6 then
			continue
		end

		const i = h.X - c.X
		const j = h.Z - c.Z
		const k = i * i + j * j

		if
			f and k >= f
			or ah.XFlame and not af(h, ah.Origin, ah.Range)
			or ah.Avoid and ag(ah.Avoid, c, h)
		then
			continue
		end

		d = g
		e = h
		f = k
	end

	return if e and d then ae(e, 4, ak, d, true) else true
end, true, { "IgnorePrio" })

ab.EnabledTasks.tokenlink = true
return nil
end a.b8=function()local ab=a.cache.b8 if not ab then ab={c=aa()}a.cache.b8=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.bm().FarmParticle
const ae = a.bT()
const af = a.bO()

const ag = a.v().Items.Field
const ah = a.d()
.GetBuffTile

ab.Add("prioritytoken", function(ai, aj)
	const ak = ac.FieldName
	const b = if ak then ag[ak] else nil

	if not b then
		return false
	end

	const c = ac.Root
	const d = c.Position

	local e
	local f, g, h

	const i = b.PriorityTokenLoot
	for j, k in i do
		if not ai.IgnoreHeight and math.abs(k.Y - d.Y) > 6 then
			continue
		end

		const l = k.X - d.X
		const m = k.Z - d.Z
		const n = l * l + m * m

		if
			h and n >= h
			or ai.XFlame and not ae(k, ai.Origin, ai.Range)
			or ai.Avoid and af(ai.Avoid, d, k)
		then
			continue
		end

		e = i
		f = j
		g = k
		h = n
	end

	if not aj then
		const j = b.PriorityToken
		for k, l in j do
			if not ai.IgnoreHeight and math.abs(l.Y - d.Y) > 6 then
				continue
			end

			const m = l.X - d.X
			const n = l.Z - d.Z
			const o = m * m + n * n

			if
				h and o >= h
				or ai.XFlame and not ae(l, ai.Origin, ai.Range)
				or ai.Avoid and af(ai.Avoid, d, l)
			then
				continue
			end

			e = j
			f = k
			g = l
			h = o
		end

		const k = b.BuffToken
		local l

		for m, n in k do
			const o = n.Pos
			if not ai.IgnoreHeight and math.abs(o.Y - d.Y) > 6 then
				continue
			end

			const p = o.X - d.X
			const q = o.Z - d.Z
			const r = p * p + q * q

			if h and r >= h then
				continue
			end

			const s = ah(n.Name)
			local t = if s then (s.TimerDur - (os.time() - s.TimerStart)) else 0
			local u = if s then (t / s.TimerDur) else 0

			if
				t > 4
				or l and u >= l
				or not ae(o, ai.Origin, ai.Range)
				or ai.Avoid and af(ai.Avoid, d, o)
			then
				continue
			end

			l = u
			e = k
			f = m
			g = o
			h = r
		end
	end

	return if g and f then ad(g, 4, e, f, true) else true
end, true, { "IgnorePrio" })

ab.EnabledTasks.prioritytoken = true
return nil
end a.b9=function()local ab=a.cache.b9 if not ab then ab={c=aa()}a.cache.b9=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.v().Items.Cloud
const ae = a.E()
const af = a.bT()
const ag = a.bO()

const ah = a.bm().FarmParticle
const ai = a.d()
.GetBuffInfo

const function aj()	const ak = os.time()
	const b = ai"Cloud Boost"
	
if b and ak - b < 3 then
		return true
	end

	const c = ai"Cloud Boost+"	
return c ~= nil and ak - c < 3
end

ab.Add("clouds", function(ak)
	if not next(ad) then
		ab.EnabledTasks.clouds = nil
		return true
	end

	
	const b = ac.FieldName
	if not b or aj() then return true end
	

	const c = ac.Root
	const d = c.Position

	local e
	local f, g

	for h, i in ad do
		const j = i.Plane.Position

		if ae(j, i, ad, h) ~= b then
			continue
		end

		const k = j.X - d.X
		const l = j.Z - d.Z
		const m = k * k + l * l

		if
			g and m >= g
			or not af(j, ak.Origin, ak.Range)
			or ak.Avoid and ag(ak.Avoid, d, j)
		then
			continue
		end

		e = h
		f = i.Plane
		g = m
	end

	return if f and e then ah(f, 8, ad, e, nil, nil, true, true) else true
end, true, { "Loot" })
return nil
end a.ca=function()local ab=a.cache.ca if not ab then ab={c=aa()}a.cache.ca=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.v().Items.Bloom
const ae = a.h().State

const af = a.d()
.GetBuffInfo
const ag = a.E()
const ah = a.bO()

ab.Add("blooms", function(ai)
	if not next(ad) then
		ab.EnabledTasks.blooms = nil
		return true
	end

	
	const aj = ac.FieldName
	if not aj then return false end
	

	if
		ae.scorching and af"Scorching Star Aura"		or ae.pop_star and af"Pop Star Aura"		
or ae.gummy_star and af"Gummy Star Aura"	
then
		return true
	end

	const ak = ac.Root
	const b = ak.Position
	local c, d

	for e, f in ad do
		const g = f.Position

		if ag(g, f, ad, e) ~= aj then
			continue
		end

		const h = g.X - b.X
		const i = g.Z - b.Z
		const j = h * h + i * i

		if d and j >= d or ai.Avoid and ah(ai.Avoid, b, g) then
			continue
		end

		c = g
		d = j
	end

	if c then
		ai.Origin = c
		ai.Range = 25
	end

	return true
end, true, { "Avoid", "Loot", "Range", "Origin" })
return nil
end a.cb=function()local ab=a.cache.cb if not ab then ab={c=aa()}a.cache.cb=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.E()
const ae = a.bT()
const af = a.bO()

const ag = a.v().Items.Fuzzbomb
const ah = a.bm().FarmParticle

ab.Add("fuzzbombs", function(ai)
	if not next(ag) then
		ab.EnabledTasks.fuzzbombs = nil
		return true
	end

	const aj = ac.Root
	const ak = aj.Position

	
	const b = ac.FieldName
	if not b then return false end
	

	local c
	local d, e

	for f, g in ag do
		const h = g.Plane.Position

		if ad(h, g, ag, f) ~= b then
			continue
		end

		const i = h.X - ak.X
		const j = h.Z - ak.Z
		const k = i * i + j * j

		if
			e and k >= e
			or not ae(h, ai.Origin, ai.Range)
			or ai.Avoid and af(ai.Avoid, ak, h)
		then
			continue
		end

		c = f
		d = g.Plane
		e = k
	end

	return if d and c then ah(d, 2, ag, c, true, nil, true) else true
end, true, { "Loot" })
return nil
end a.cc=function()local ab=a.cache.cc if not ab then ab={c=aa()}a.cache.cc=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.v().Items.Bubble
const ae = a.h().State

const af = a.bm().FarmParticle
const ag = a.d()
.GetBuffInfo

const ah = a.E()
const ai = a.bT()
const aj = a.bO()

ab.Add("bubbles", function(ak)
	if not next(ad) then
		ab.EnabledTasks.bubbles = nil
		return true
	end

	
	const b = ac.FieldName
	if not b then return false end
	

	if
		not ae.bubbles
		and not (ae.pop_star and (ag"Pop Star Aura"or ag"Tidal Surge"))
	then
		return true
	end

	const c = ac.Root
	const d = c.Position

	local e
	local f, g

	for h, i in ad do
		const j = i.Position

		if ah(j, i, ad, h) ~= b then
			continue
		end

		const k = j.X - d.X
		const l = j.Z - d.Z
		const m = k * k + l * l

		if
			g and m >= g
			or not ai(j, ak.Origin, ak.Range)
			or ak.Avoid and aj(ak.Avoid, d, j)
		then
			continue
		end

		e = h
		f = j
		g = m
	end

	return if f and e then af(f, 8.5, ad, e, true) else true
end, true, { "Loot" })
return nil
end a.cd=function()local ab=a.cache.cd if not ab then ab={c=aa()}a.cache.cd=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.v().Items.Flame
const ae = a.h().State

const af = a.E()
const ag = a.bT()
const ah = a.bO()

const ai = a.d()
.GetBuffInfo
const aj = a.bm().FarmParticle

const ak = 15
const b = ak * ak

ab.Add("flames", function(c)
	if not next(ad) then
		ab.EnabledTasks.flames = nil
		return true
	end

	const d = ac.FieldName
	const e = ac.FieldPosition
	const f = ac.FieldSize

	if not d or not e or not f then
		return false
	end

	const g = if ae.flames then ai"Flame Heat"else nil
	local h, i

	if ae.scorching then
		h, i = ai"Scorching Star Aura"	end

	if
		(not g or os.time() - g <= 4)
		and (not i or ae.scorching_score ~= 0 and i >= ae.scorching_score)
	then
		return true
	end

	const j = {}

	for k, l in ad do
		
		if af(k, l, ad, k) ~= d
			or not ag(k, c.Origin, c.Range)
		then
			continue
		end

		j[k] = true
	end

	const k = ac.Root.Position
	const l = k.Y

	const m = f.X * 0.5
	const n = f.Z * 0.5

	local o = 0
	local p, q

	for r = e.X - m, e.X + m, 3 do
		for s = e.Z - n, e.Z + n, 3 do
			local t = 0
			local u = 0

			for v in j do
				const w = v.X - r
				const x = v.Z - s
				const y = w * w + x * x

				if y <= b then
					t += 1
					u += y
				end
			end

			if t > o or q and t == o and t > 0 and u < q then
				q = u
				o = t
				p = Vector3.new(r, 0, s)
			end

			if
				(t > o or q and t == o and t > 0 and u < q)
				and not (c.Avoid and ah(c.Avoid, k, Vector3.new(r, l, s)))
			then
				q = u
				o = t
				p = Vector3.new(r, 0, s)
			end
		end
	end

	return if p then aj(p, 5) else true
end, true, { "Loot" })
return nil
end a.ce=function()local ab=a.cache.ce if not ab then ab={c=aa()}a.cache.ce=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.E()

const af = a.v().Items
const ag = af.Balloon
const ah = af.Mark















const ai = 10
const aj = 0.25

local ak
local b = 0

const function c(d, e)	
local f = math.huge
	const g = d.X
	const h = d.Z

	for i, j in e do
		const k = j.x - g
		const l = j.z - h
		const m = k * k + l * l

		if m < f then
			f = m
		end
	end

	return f
end

const function d(e, f, g)
	const h = e.count + 1
	e.count = h
	e.x[h] = f.X
	e.z[h] = f.Z
	e.r[h] = g
	e.counts[h] = 1
end

const function e(f)	
const g = {
		x = {},
		z = {},
		r = {},
		counts = {},
		count = 0,
	}

	if ad.balloons then
		for h, i in ag do
			const j = i.Body.Position
			if ae(j, i, ag, h) == f then
				d(g, j, ai)
			end
		end
	end

	if ad.marks then
		for h, i in ah do
			const j = i.Position
			if ae(j, i, ah, h) == f then
				d(g, j, i.Radius)
			end
		end
	end

	return g
end

const function f(g, h, i)	
const j, k, l = g.x, g.z, g.r
	const m = j[h]
	const n = k[h]
	const o = l[h]

	const p = {
		{ x = m, z = n, radius_sq = o * o },
	}

	if i <= 1 then
		return p
	end

	local q = 1
	for r = 1, g.count do
		if r == h then
			continue
		end

		const s = m - j[r]
		const t = n - k[r]
		const u = s * s + t * t

		const v = l[r]
		const w = o + v

		if u < w * w then
			q += 1
			p[q] = { x = j[r], z = k[r], radius_sq = v * v }
		end
	end

	return p
end

const function g(h)	
const i = h.count
	if i == 0 then
		return nil
	end

	const j = h.x
	const k = h.z
	const l = h.r
	const m = h.counts

	if i == 1 then
		const n = l[1]
		return { { x = j[1], z = k[1], radius_sq = n * n } }
	end

	local n = 0
	local o = 1
	local p = 0

	for q = 1, i do
		const r = j[q]
		const s = k[q]
		const t = l[q]
		local u = m[q]

		for v = q + 1, i do
			const w = r - j[v]
			const x = s - k[v]
			const y = w * w + x * x
			const z = t + l[v]

			if y < z * z then
				u += 1
				m[v] += 1
			end
		end

		m[q] = u

		if u > n then
			n = u
			o = q
			p = 1
		elseif u == n then
			p += 1
		end
	end

	if p == 1 then
		return f(h, o, n)
	end

	const q = ac.Root.Position
	local r = math.huge
	local s

	for t = 1, i do
		if m[t] ~= n then
			continue
		end

		const u = f(h, t, n)
		const v = c(q, u)

		if not s or v < r then
			r = v
			s = u
		end
	end

	return s
end

const function h(i)	
if not ak then
		return true
	end

	const j = i.X
	const k = i.Z

	for l, m in ak do
		const n = j - m.x
		const o = k - m.z

		if n * n + o * o < m.radius_sq then
			return true
		end
	end

	return false
end

ab.Add("overlap", function()	
const i = os.clock()
	if i < b then
		return true
	end

	b = i + aj
	const j = ac.FieldName

	if not j then
		return false
	end

	ak = g(e(j))
	return true
end, true, { "Loot" })

return h
end a.cf=function()local ab=a.cache.cf if not ab then ab={c=aa()}a.cache.cf=ab end return ab.c end end do local function aa()a.b()

const ac = a.g()
const ad = a.f()

const ae = a.v().Items.Field
const af = a.h().State

const ag = a.cf()
const ah = a.bT()

const ai = a.bm().FarmParticle
const aj = a.bO()

const function ak(
	b,
	c,
	d,
	e
)	
local f	
local g, h

	if b.Loot2 or not b.Loot and af.honey_tokens then
		const i = c.TreatToken
		for j, k in i do
			if not b.IgnoreHeight and math.abs(k.Y - e.Y) > 6 then
				continue
			end

			const l = k.X - e.X
			const m = k.Z - e.Z
			const n = l * l + m * m

			if
				d and n >= d
				or not ah(k, b.Origin, b.Range)
				or b.Avoid and aj(b.Avoid, e, k)
			then
				continue
			end

			if
				b.Loot
				or b.Avoid
				or not af.balloons and not af.marks
				or ag(k)
			then
				f = i
				g = j
				h = k
				d = n
			end
		end
	end

	const i = c.BuffToken
	for j, k in i do
		const l = k.Pos
		if not b.IgnoreHeight and math.abs(l.Y - e.Y) > 6 then
			continue
		end

		const m = l.X - e.X
		const n = l.Z - e.Z
		const o = m * m + n * n

		if
			d and o >= d
			or not ah(l, b.Origin, b.Range)
			or b.Avoid and aj(b.Avoid, e, l)
		then
			continue
		end

		if b.Loot or b.Avoid or not af.balloons and not af.marks or ag(l) then
			f = i
			g = j
			h = l
			d = o
		end
	end

	const j = c.Token
	for k, l in j do
		if not b.IgnoreHeight and math.abs(l.Y - e.Y) > 6 then
			continue
		end

		const m = l.X - e.X
		const n = l.Z - e.Z
		const o = m * m + n * n

		if
			d and o >= d
			or not ah(l, b.Origin, b.Range)
			or b.Avoid and aj(b.Avoid, e, l)
		then
			continue
		end

		if b.Loot or b.Avoid or not af.balloons and not af.marks or ag(l) then
			f = j
			g = k
			h = l
			d = o
		end
	end

	if b.IgnorePrio then
		for k, l in { c.PriorityToken, c.PriorityTokenLoot, c.TokenLink } do
			for m, n in l do
				if not b.IgnoreHeight and math.abs(n.Y - e.Y) > 6 then
					continue
				end

				const o = n.X - e.X
				const p = n.Z - e.Z
				const q = o * o + p * p

				if
					d and q >= d
					or not ah(n, b.Origin, b.Range)
					or b.Avoid and aj(b.Avoid, e, n)
				then
					continue
				end

				f = l
				g = m
				h = n
				d = q
			end
		end
	end

	return f, g, h, d
end

ac.Add("token", function(b)
	const c = ad.Root
	const d = c.Position

	local e
	local f, g, h

	if b.IgnoreField then
		for i, j in ae do
			const k, l, m, n = ak(b, j, h, d)

			if m then
				e, f, g, h = k, l, m, n
			end
		end
	else
		const i = ad.FieldName
		const j = if i then ae[i] else nil

		if not j then
			return false
		end

		e, f, g, h = ak(b, j, h, d)
	end

	return if g and f then ai(g, 4, e, f, true) else true
end, true)

ac.EnabledTasks.token = true
return nil
end a.cg=function()local ab=a.cache.cg if not ab then ab={c=aa()}a.cache.cg=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.v().Items.Leaves
const ae = a.h().State

const af = a.bm().FarmParticle
const ag = a.a()
.RunService

const ah = a.cf()
const ai = a.bT()

const aj = a.E()
const ak = a.bO()

ab.Add("leaves", function(b)
	if not next(ad) then
		ab.EnabledTasks.leaves = nil
		return true
	end

	
	const c = ac.FieldName
	if not c then return false end
	

	const d = ac.Root
	const e = d.Position

	local f
	local g, h

	for i, j in ad do
		const k = i.Position

		if aj(k, j, ad, i) ~= c then
			continue
		end

		const l = k.X - e.X
		const m = k.Z - e.Z
		const n = l * l + m * m

		if
			h and n >= h
			or not ai(k, b.Origin, b.Range)
			or b.Avoid and ak(b.Avoid, e, k)
		then
			continue
		end

		if b.Loot or b.Avoid or not ae.balloons and not ae.marks or ah(k) then
			f = i
			g = k
			h = n
		end
	end

	if not g then
		return true
	end

	if not af(g, 4, ad, f) then
		return false
	end

	while not b.Cancelled and not b.Cancelled2 and f and ad[f] do
		ag.Heartbeat:Wait()
	end

	return true
end, true, { "Loot" })
return nil
end a.ch=function()local ab=a.cache.ch if not ab then ab={c=aa()}a.cache.ch=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.cf()
const ae = a.bT()
const af = a.a()
.WaitWhile

const ag = a.b0()
const ah = a.bl().GetPath
const ai = a.bm().FarmParticle

const aj = a.h().State
const ak = 100

ab.Add("flower", function(b)
	const c = ac.FieldName
	const d = ac.FieldPosition
	const e = ac.FieldSize

	if not c or not d or not e then
		return false
	end

	const f = ac.Root.Position
	const g, h = e.X, e.Z

	if b.Avoid then
		const i = ag(d, e, b.Avoid)
		const j = i.PointIds
		const k = #j

		if k > 0 then
			for l = 1, ak do
				const m = i.Waypoints[j[math.random(1, k)] ]
				const n = m.X - f.X
				const o = m.Z - f.Z
				const p = n * n + o * o

				if p < 36 or not ae(m, b.Origin, b.Range) then
					continue
				end

				
				const q = ah(f, m, nil, i.Waypoints, i.Connections)

				if b.Cancelled or b.Cancelled2 then
					return false
				end

				if not q then
					continue
				end

				for r, s in q do
					if not ai(s.Position, 4) then
						return false
					end
				end

				return true
			end
		end
	else
		const i = if b.Origin then b.Range else nil
		const j = if i then i * i else math.huge

		const k = if i then b.Origin or f else f
		const l = not b.Loot and (aj.balloons or aj.marks)
		const m, n = g / 2, h / 2

		for o = 1, ak do
			const p = d.X + math.random(-m, m)
			const q = d.Z + math.random(-n, n)

			const r = p - k.X
			const s = q - k.Z
			const t = r * r + s * s

			if t > 36 and t < j then
				const u = Vector3.new(p, 0, q)
				if not l or ad(u) then
					return ai(u, 4)
				end
			end
		end
	end

	b.Priority = ab.Priorities.preciseavoid
	af(function()
		return not b.Cancelled and not b.Cancelled2
	end, 0.25)

	return true
end, true, { "IgnoreFlower" })

ab.EnabledTasks.flower = true
return nil
end a.ci=function()local ab=a.cache.ci if not ab then ab={c=aa()}a.cache.ci=ab end return ab.c end end do local function aa()a.bx()
a.by()
a.bz()
a.y()a.bB()
a.bC()
a.Q()
a.bD()
a.bF()
a.bG()
a.bH()
a.bJ()
a.bK()
a.bL()
a.bM()
a.bN()
a.bQ()
a.bR()
a.bS()
a.bU()
a.bV()
a.bW()
a.bX()
a.bZ()
a.b1()
a.b3()
a.b4()
a.b5()
a.b6()
a.b7()
a.b8()
a.b9()
a.ca()
a.cb()
a.cc()
a.cd()
a.ce()
a.cf()
a.cg()
a.ch()
a.ci()









return true
end a.cj=function()local ab=a.cache.cj if not ab then ab={c=aa()}a.cache.cj=ab end return ab.c end end do local function aa()

const ab = a.h().State
const ac = a.a()
const ad = ac.LocalPlayer
const ae = {"Botnet","Credit","RAM","Subscribe","VPN","Nullify","Homepage","Sharpen","Blue Screen","Commit","Equalize","Expansion","Multithread","Outsource","Router","Saturate","Virus","Bandwidth","Base-15","beeBay","Demarcate","F5","Inject","Invert","Proxy","Refactor","Respec: Red","RGB","Synchronize","Torrent","Virtual Pet","Bluetooth","Bruteforce","Corrupt","Fluid Simulation","Optimize","Overclock","Pseudo-RNG","Reboot","The Cloud","Wifi"}
const af = {"Botnet","Credit","RAM","Subscribe","VPN","Nullify","Homepage","Overfit: Red","Sharpen","Equalize","Expansion","Multithread","Outsource","Router","SSD: Red","Virus","Bandwidth","Base-15","beeBay","Demarcate","F5","Inject","Invert","Proxy","Refactor","Respec: Blue","RGB","Synchronize","Torrent","Virtual Pet","Bruteforce","Corrupt","Fluid Simulation","Optimize","Overclock","Pseudo-RNG","Reboot","The Cloud","Wifi"}
const ag = { Homepage = 5, Sharpen = 6, ["Overfit: Red"] = 5 }
local ah 
const function ai(aj)
	if firesignal then
		local ak = pcall(firesignal, (aj ).MouseButton1Click)
		if ak then return end
	end
	for ak, b in ipairs(getconnections((aj ).MouseButton1Click)) do pcall(b.Function) end
end
const function aj()
	for ak, b in ipairs(ad.PlayerGui:GetDescendants()) do
		if b.Name == "UpgradeSelectScreen" and (b ).Visible then return b end
	end
	return nil
end
const function ak()
	if not ab.rbc_smart_upgrade then return end
	const b = aj()
	if not b then return end
	const c = if ab.rbc_preset == "Red" then af else ae
	const d = b:FindFirstChild"ButtonFrame"	
if not d then return end
	local g ,e,f= false
	for h, i in ipairs(d:GetChildren()) do
		if string.find(i.Name, "Button") and i.Visible then
			const j = i:FindFirstChild"TextTitle"			
if j and j.Visible then
				const k = string.gsub(string.gsub(string.match(j.Text, "%[.-%]") or "", "%[", ""), "%]", "")
				const l = tonumber(string.match(j.Text, "LVL (%d+)")) or 1
				const m = table.find(c, k)
				const n = ag[k]
				if m and (not n or l <= n) then
					const o = i:FindFirstChild"FadeOut"					
if o and o.Visible then
						g = true
						const p = b:FindFirstChild"LockFrame"						
const q = p and p:FindFirstChild("Button" .. (tonumber(string.match(i.Name, "%d+")) or 1))
						if q and q.ImageTransparency ~= 0 then ai(q) end
					elseif not f or m < f then
						e, f = i, m
					end
				end
			end
		end
	end
	if e then
		print("[Smart Upgrade] pick priority", f)
		ai(e)
		task.wait(0.5)
		return
	end
	if g then return end
	
	const h = b.Parent
	const i = h and h:FindFirstChild("RerollButton", true)
	const j = h and h:FindFirstChild("TitleBar", true)
	const k = j and j:FindFirstChild"Title"and j.Title.Text or "?"
	if i and i.Visible and i.BackgroundTransparency == 0 and ah ~= k then
		ah = k
		print("[Smart Upgrade] reroll once, round", k)
		ai(i)
	end
end
const function b()
	task.spawn(function()
		while true do
			pcall(ak)
			task.wait(0.5)
		end
	end)
end
return { Start = b, Blue = ae, Red = af }
end a.ck=function()local ab=a.cache.ck if not ab then ab={c=aa()}a.cache.ck=ab end return ab.c end end do local function aa()





const ab = a.h().State
const ac = a.h()
const ad = a.d()
const ae = a.bm()
const af = a.bE()
const ag = a.y()
const ah = { white = "Repairing The White Drive", red = "Ready For The Red Drive?", blue = "Barter For The Blue Drive", glitched = "Corrupting The Glitched Drive" }
local ai
local aj = false
const function ak(b) print("[Robo Repair]", b) end
const function b()
	const c = ad.Cache()
	const d, e = {}, {}
	for f, g in ipairs(c.Quests and c.Quests.Active or {}) do d[g.Name or g] = true end
	for f, g in ipairs(c.Quests and c.Quests.Completed or {}) do e[g] = true end
	return c, d, e
end
const function c(d, e)	
const f = d.Eggs or {}
	return tonumber(f[e .. "Drive"]) or 0
end
const function d(e)	
const f = workspace.NPCs and workspace.NPCs:FindFirstChild(e)
	if not f then ak("Không tìm thấy " .. e) return false end
	const g = f:FindFirstChild"Platform"	
if g then ae.Move(g.Position, e) end
	return ag.DoDialog()
end
const function e()
	if ai then return end
	ai = {}
	for f, g in ipairs{ "quest_enabled", "autofarm" }do ai[g] = ab[g] end
end
const function f()
	if not ai then return end
	for g, h in pairs(ai) do ac.Set(g, h, true) end
	ai = nil
end
const function g()
	if not ab.robo_repair then f() return end
	e()
	const h, i, j = b()
	if j["Repairing Robo Bear"] then ak"Hoàn tất sửa Robo Bear"f() return end
	const k, l, m, n = c(h, "White"), c(h, "Red"), c(h, "Blue"), c(h, "Glitched")
	if k > 0 and l > 0 and m > 0 and n > 0 then
		ak"Đủ 4 Drive, trả Robo Bear"		
d"Robo Bear"		
return
	end
	if not i[ah.white] and not j[ah.white] and k == 0 then
		if not aj then
			
			const o = workspace:FindFirstChild("Robo Pass Dispenser", true)
			if o then ae.Move((o ).Position, "Robo Pass Dispenser") end
			aj = true
			ak"Đã kiểm tra Broken Drive, tới Robo Bear nhận nhiệm vụ"			
d"Robo Bear"		
end
		af.Equip("Spark Staff", true)
		d"Science Bear"		
return
	end
	if i[ah.white] then af.Equip("Spark Staff", true) ak"Đang làm White Drive (Spark Staff)"return end
	if i[ah.red] then ak"Đang làm Red Drive (Windy Bee thổi 50 lần)"return end
	if i[ah.blue] then ak"Đang làm Blue Drive (beequip Ticket thấp nhất slot 1 Dapper Shop)"return end
	if i[ah.glitched] then
		af.Equip("Porcelain Dipper", true)
		ak"Đang làm Glitched Drive (Porcelain Dipper Beams + Spark Staff, chế 128 Blue Extract)"		
return
	end
	if k > 0 and l == 0 then d"Panda Bear"return end
	if k > 0 and m == 0 then d"Dapper Bear"return end
	if k > 0 and l > 0 and m > 0 and n == 0 then d"Science Bear"return end
end
const function h()
	task.spawn(function()
		while true do
			const i, j = pcall(g)
			if not i then print("[Robo Repair] error", j) end
			task.wait(0.75)
		end
	end)
end
return { Start = h }
end a.cl=function()local ab=a.cache.cl if not ab then ab={c=aa()}a.cache.cl=ab end return ab.c end end do local function aa()



const ab = false
const ac = game:GetService"TeleportService"
const ad = game:GetService"HttpService"
const ae= {}
const function af()	
const ag = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
	const ah, ai = pcall(function() return ad:JSONDecode(game:HttpGet(ag)) end)
	return if ah and ai and ai.data then ai.data else {}
end
const function ag()
	if not ab then return false end
	for ah, ai in ipairs(af()) do
		if ai.id ~= game.JobId and ai.playing < ai.maxPlayers and not ae[ai.id] then
			ae[ai.id] = os.clock()
			ac:TeleportToPlaceInstance(game.PlaceId, ai.id)
			return true
		end
	end
	ac:Teleport(game.PlaceId)
	return true
end



const function ah()
	if not ab then
		print"[Hop] hidden/disabled"		
return
	end
end
return { Start = ah, Hop = ag, Enabled = ab }
end a.cm=function()local ab=a.cache.cm if not ab then ab={c=aa()}a.cache.cm=ab end return ab.c end end do local function aa()

const ab = a.h()
const ac = a.d()
const ad = a.bw()

const ae = {
	{ id = "boss_commando", label = "Commando Chick", mob = "CommandoChick" },
	{ id = "boss_crab", label = "Coconut Crab", mob = "CoconutCrab" },
	{ id = "boss_tunnel", label = "Tunnel Bear", mob = "TunnelBear" },
	{ id = "boss_king", label = "King Beetle", mob = "KingBeetle" },
	{ id = "boss_snail", label = "Stump Snail", mob = "StumpSnail" },
}

const function af()
	task.spawn(function()
		while true do
			for ag, ah in ae do
				const ai = ab.GetUpdateEvent(ah.id)
				if ai then
					const aj = ac.GetMobRemaining(ah.mob)
					if aj == nil then
						ai(`{ah.label}: ?`)
					elseif aj <= 0 then
						ai(`{ah.label}: ✅`)
					else
						ai(`{ah.label}: {ad.FormatTime(aj)}`)
					end
				end
			end
			task.wait(1)
		end
	end)
end

return { Start = af }
end a.cn=function()local ab=a.cache.cn if not ab then ab={c=aa()}a.cache.cn=ab end return ab.c end end do local function aa()

const ab = a.h()
const ac = a.i()
const ad = a.bw()


const ae= {}

const function af()	
local ag= {}
	const ah = workspace:FindFirstChild"Planters"	
if ah then
		for ai, aj in ah:GetChildren() do
			if aj.Name == "PlanterBulb" then
				const ak = aj:FindFirstChild"Gui Attach"				
const b = aj:FindFirstChild"GrowthPercent"				
if ak and b then
					const c = ak:FindFirstChild"Planter Gui"					
const d = if c then c:FindFirstChild"Bar"else nil
					const e = if d then d:FindFirstChild"TextLabel"else nil
					const f = if e then string.match(e.Text, "(.+)%s%(") or e.Text else "Planter"
					const g = math.clamp((b ).Value, 0, 1)
					const h = ac.Find((aj ).Position) or "?"
					local i					
if g >= 1 then
						i = "✅ Ready to harvest"
						ae[f] = nil
					else
						
						const j = os.clock()
						const k = ae[f]
						local l = ""
						if k and g > k.percent and j > k.time then
							const m = (g - k.percent) / (j - k.time)
							if m > 0 then
								l = `, ~{ad.FormatTime((1 - g) / m)} left`
							end
						end
						if not k or g ~= k.percent then
							ae[f] = { percent = g, time = j }
						end
						i = `{math.floor(g * 100)}%{l}`
					end
					table.insert(ag, `{f} ({h}): {i}`)
				end
			end
		end
	end
	table.sort(ag)
	return ag
end

const function ag()
	ab.OnChange("planters_rewards_print_timers", function()
		const ah = af()
		if #ah == 0 then
			print"[Planter Timers] No planters planted"		
else
			for ai, aj in ah do
				print("[Planter Timers]", aj)
			end
		end
	end)
	task.spawn(function()
		while true do
			const ah = af()
			for ai = 1, 3 do
				const aj = ab.GetUpdateEvent(`planter_timer_{ai}`)
				if aj then
					aj(ah[ai] or `Planter {ai}: Empty`)
				end
			end
			task.wait(1)
		end
	end)
end

return { Start = ag }
end a.co=function()local ab=a.cache.co if not ab then ab={c=aa()}a.cache.co=ab end return ab.c end end do local function aa()



const ab = a.h().State
const ac = a.bm()
const ad = a.y()

local ae = 0

const function af()
	task.spawn(function()
		while true do
			task.wait(5)
			if not ab.quest_stickbug then
				continue
			end
			if os.clock() - ae < 60 then
				continue
			end
			ae = os.clock()
			const ag = workspace.NPCs and workspace.NPCs:FindFirstChild"Stick Bug"			
if not ag then
				print"[Stick Bug] NPC not found"				
continue
			end
			const ah = ag:FindFirstChild"Platform"			
print"[Stick Bug] going to Stick Bug Challenge"			
if ah then
				ac.Move(ah.Position, "Stick Bug")
			end
			ad.DoDialog()
			print"[Stick Bug] dialog done, challenge should be running"		
end
	end)
end

return { Start = af }
end a.cp=function()local ab=a.cache.cp if not ab then ab={c=aa()}a.cache.cp=ab end return ab.c end end do local function aa()a.b()





































const ac = a.h()
const ad = ac.State
const ae = a.g()

const af = a.f()
const ag = af.Context

const ah = a.a()
const ai = ah.LocalPlayer
const aj = ah.RunService
const ak = ah.HttpService

const b = a.d()
const c = b.SecureCall
const d = b.GetBuffInfo
const e = b.GetBuffTile

const f = a.i()
const g = a.bm()
const h = g.FarmParticle
const i = a.bE().Equip
const j = a.bA().Farm
const k = a.v().Items
const l = a.bO()
const m = a.bT()

const n = a.ab()
const o = a.ag()
const p = a.au()
const q = a.P()
.AddListLayout

const function r(...)
	print("[Farming Extra]", ...)
end

const function s(t, u)
	const v = af.Notify
	if v then
		v(t, u)
	end
end

const function t()	const u = ai.CoreStats
	const v = u.Capacity.Value
	if v <= 0 then
		return 0
	end
	return u.Pollen.Value / v * 100
end

const function u()	
const v = af.FieldName
	return v ~= nil and f.Find(af.Root.Position) == v
end















local v
local w
local x
local y = 0

const function z()	
if v and x then
		return v, x
	end

	const A = ah.ReplicatedStorage:FindFirstChild"Badges"	
if not A then
		return nil, nil
	end

	const B, C = pcall(function()
		const B = require(A )
		const C = c(B.GetSets, A )
		return { api = B, sets = C }
	end)

	if not B or type(C) ~= "table" or type(C.sets) ~= "table" then
		if os.clock() - y > 60 then
			y = os.clock()
			r("Badges API unavailable:", C)
		end
		return nil, nil
	end

	v = A
	w = C.api
	x = C.sets
	return v, x
end

const function A(B)	
const C, D = z()
	if not C or not D or not D[B] then
		return nil
	end

	const E, F = pcall(function()
		return c(w.GetSetData, C , B, b.Cache())
	end)

	if not E or type(F) ~= "table" then
		return nil
	end
	return F 
end

const function B(C)	
local D = string.gsub(C, " Field$", "")
	D = string.gsub(D, " Patch$", "")
	D = string.gsub(D, " Forest$", "")
	return D
end








local C

const function D(
	E,
	F,
	G,
	H,
	I
)	
if E == "Highest Level" then
		return F > H or F == H and G < I
	elseif E == "Lowest Level" then
		return F < H or F == H and G < I
	end
	
	return G < I or G == I and F < H
end

const function E()
	if not ad.badges then
		C = nil
		return
	end
	if not ad.autofarm then
		return
	end

	const F = ad.badges_prio
	const G = ad.badges_bl

	const H = C
	if H and H.prio == F and not G[H.field] then
		const I = A(H.name)
		if I and (I.PercentProgress or 1) < 1 and (I.LastTier or 0) == H.tier then
			if ad.field ~= H.field then
				ac.Set("field", H.field)
			end
			return
		end
		C = nil
	end

	local I	
local J	
local K, L = 0, math.huge

	for M in f.FieldNames do
		if G[M] then
			continue
		end

		const N = B(M)
		const O = A(N)
		if not O or (O.PercentProgress or 1) >= 1 then
			continue
		end

		const P = O.LastTier or 0
		const Q = (O.GoalAmount or 0) - (O.CurrentAmount or 0)

		if not I or D(F, P, Q, K, L) then
			I = M
			J = N
			K = P
			L = Q
		end
	end

	if not I or not J then
		r"Farm Badges: no badges found, turning off"		
s("Farm Badges", "No badges found")
		ac.Set("badges", false)
		return
	end

	C = {
		field = I,
		name = J,
		tier = K,
		prio = F,
	}
	r(`Farm Badges: farming {J} badge (tier {K}) in {I}`)
	ac.Set("field", I)
end

const function F()
	if not ad.badges_claim then
		return
	end
local
G, H =z()
	if not H then
		return
	end

	for I in H do
		if not ad.badges_claim then
			return
		end

		const J = A(I)
		if J and (J.Collectible or J.NextTier and (J.PercentProgress or 0) >= 1) then
			r("Auto Claim Badges: claiming", J.TierName or I)
			b.Event.BadgeEvent("Collect", I)
			task.wait(0.5)
		end
	end
end






const G= {
	{ name = "Blue Boost", icon = "1442863423" },
	{ name = "Red Boost", icon = "1442859163" },
	{ name = "Haste", icon = "65867881" },
	{ name = "Focus", icon = "1629649299" },
	{ name = "Baby Love", icon = "1472256444" },
	{ name = "Melody", icon = "253828517" },
	{ name = "Inflate Balloon", icon = "8083436978" },
	{ name = "Surprise Party", icon = "8083943936" },
	{ name = "Fuzz Bombs", icon = "4889322534" },
	{ name = "Pollen Haze", icon = "4889470194" },
	{ name = "Target Practice", icon = "8173559749" },
	{ name = "Inferno", icon = "4519549299" },
	{ name = "Flame Fuel", icon = "4528208186" },
	{ name = "Summon Frog", icon = "4528414666" },
	{ name = "Triangulate", icon = "4519523935" },
	{ name = "Pollen Mark", icon = "2499540966" },
	{ name = "Honey Mark", icon = "2499514197" },
	{ name = "Mark Surge", icon = "4528379338" },
	{ name = "Festive Gift", icon = "1874564120" },
	{ name = "Tornado", icon = "3582519526" },
	{ name = "Snowflake", icon = "6087969886" },
	{ name = "Gingerbread Bear", icon = "6077173317" },
	{ name = "Sunflower Seed", icon = "1952682401" },
	{ name = "Strawberry", icon = "1952679735" },
	{ name = "Pineapple", icon = "1952681305" },
	{ name = "Blueberry", icon = "1952680613" },
	{ name = "Coconut", icon = "1952681863" },
	{ name = "Neonberry", icon = "6087992633" },
	{ name = "Bitterberry", icon = "6087985073" },
	{ name = "Honey", icon = "1952683491" },
}

local H= {}
local I= {}







const J= {}

const function K()
	table.clear(I)
	for L, M in G do
		if H[M.name] then
			I[M.icon] = true
		end
	end
end

const function L()
	if ac.Defaults.priority_tokens== nil then
		ac.Defaults.priority_tokens= {}
	end

	local M= ac.Values.priority_tokens
	
if type(M) ~= "table" then
		
		
		const N, O = pcall(function()
			const N = `atlas/{af.ActiveConfig}.json`
			if not isfile(N) then
				return nil
			end
			return ak:JSONDecode(readfile(N))
		end)
		if N and type(O) == "table" then
			M = (O ).priority_tokens		
end
	end

	table.clear(H)
	if type(M) == "table" then
		for N, O in G do
			if (M )[O.name] == true then
				H[O.name] = true
			end
		end
	end

	ac.Values.priority_tokens= table.clone(H)
	K()
end

const function M(N, O)
	if O then
		H[N] = true
	else
		H[N] = nil
	end
	K()
	
	ac.Set("priority_tokens", (table.clone(H) ))
end

const function N(O, P)
	if type(P) ~= "table" then
		return
	end
	const Q = P 
	
if O == "Spawn" then
		const R, S, T, U = Q.ID, Q.Pos, Q.Dur, Q.Icon
		if type(R) ~= "number" or typeof(S) ~= "Vector3" or type(U) ~= "string" then
			return
		end
		const V = string.match(U, "%d+")
		if V and I[V] then
			J[R] = {
				Pos = S,
				End = os.clock() + (if type(T) == "number" then T else 30),
				Field = f.Find(S),
			}
		end
	elseif O == "Collect" then
		const R = Q.ID
		if type(R) == "number" then
			J[R] = nil
		end
	end
end

const function O(P)	
if not next(I) then
		return true
	end

	const Q = af.FieldName
	const R = af.Root
	const S = R.Position
	const T = os.clock()

	local U	
local V	
local W
	
for X, Y in J do
		if not Y or Y.End < T then
			J[X] = nil
			continue
		end
		if not P.IgnoreField and Y.Field ~= Q then
			continue
		end

		const Z = Y.Pos
		if not P.IgnoreHeight and math.abs(Z.Y - S.Y) > 6 then
			continue
		end

		const _ = Z.X - S.X
		const al = Z.Z - S.Z
		const am = _ * _ + al * al

		if
			W and am >= W
			or P.XFlame and not m(Z, P.Origin, P.Range)
			or P.Avoid and l(P.Avoid, S, Z)
		then
			continue
		end

		U = X
		V = Z
		W = am
	end

	return if V and U then h(V, 4, J , U, true) else true
end

local al

const function am()
	if al then
		al:Destroy()
		al = nil
		return
	end

	const P = _G.atlas
	if not P then
		s("Token Priority", "UI not ready")
		return
	end

	const Q = n(P , nil, "Token Priority")
	al = Q.Instance
	const R = Q.Box
	R.TextBox:Destroy()

	const S = Instance.new"Frame"	
S.AutomaticSize = Enum.AutomaticSize.Y
	S.BackgroundTransparency = 1
	S.Size = UDim2.new(1, -20, 0, 0)
	q(S, 4)
	S.Parent = R

	const T = p(S, "Selected tokens are farmed before normal tokens")
	T.AutomaticSize = Enum.AutomaticSize.Y
	T.TextWrapped = true

	for U, V in G do
		const W = V.name
		const X = o(
			S,
			W,
			`priority_tokens_{W}`,
			H[W] == true,
			function(X, Y)
				M(W, Y)
			end
		)
		X.Size = UDim2.new(1, 0, 0, 20)
	end

	Q.Instance.Destroying:Once(function()
		al = nil
	end)
end





local P = 0

const function Q(R)	
if not ad.precise_mark_stand or not ad.precise then
		return true
	end
	if os.clock() < P then
		return true
	end
	if not d"Scorching Star Aura"then
		return true
	end

	const S = af.FieldName
	if not S then
		return true
	end

	const T = af.Root.Position
	local U	
local V	
local W
	
for X in k.PreciseMark do
		const Y = k.Mark[X]
		if not Y or f.Find(Y.Position) ~= S then
			continue
		end
		const Z = Y.Position.X - T.X
		const _ = Y.Position.Z - T.Z
		const an = Z * Z + _ * _
		if not W or an < W then
			U = X
			V = Y.Position
			W = an
		end
	end

	if not U or not V then
		return true
	end

	if not h(V, 3) then
		return false
	end

	
	const an = os.clock() + 3
	while os.clock() < an and aj.Heartbeat:Wait() do
		if
			R.Cancelled
			or R.Cancelled2
			or not ad.precise_mark_stand
			or not k.PreciseMark[U]
			or not d"Scorching Star Aura"		
then
			break
		end
		af.Humanoid:Move(Vector3.zero, false)
	end

	P = os.clock() + 2
	return not R.Cancelled and not R.Cancelled2
end





const function an()
	if not ad.convert_coconut_use or not ad.autofarm then
		return
	end
	if t() < ad.convert_coconut_use_at then
		return
	end
	if not u() or d"Festive Blessing"then
		return
	end

	const R = b.Cache()
	if (R.Eggs.Coconut or 0) <= 0 then
		return
	end

	const S = R.PlayerActiveTimes.Coconut
	const T = workspace:GetServerTimeNow()
	if S and T - S <= 10 then
		return
	end

	r(`Use Coconuts: using Coconut at {math.floor(t())}% bag`)
	b.Event.PlayerActivesCommand{ Name = "Coconut" }
end





local R = 0

const function S(T)	
const U = ad.convert_honey_mask_wreath
	const V = ad.convert_instant
		and ad.convert_allowed_instants["Honey Wreath"] == true

	if not U and not V then
		return true
	end
	if not ad.convert_honey or t() < ad.convert_honey_at then
		return true
	end
	if os.clock() < R or d"Festive Blessing"then
		return true
	end

	const W = workspace.Toys:FindFirstChild"Honey Wreath"	
const X = if W then W:FindFirstChild"Platform"else nil
	if not W or not X or not X:IsA"BasePart"then
		
		R = os.clock() + 300
		return true
	end

	if not g.Move(X.Position, "Honey Wreath") then
		if ag.Cancelled or ag.Cancelled2 then
			return false
		end
		R = os.clock() + 60
		return true
	end

	const Y, Z = b.Button("Toys", true, ai, W)
	if Z == "Red" or type(Y) == "string" and string.find(string.lower(Y), "uninspired", 1, true) then
		r("Honey Wreath not ready:", Y)
		R = os.clock() + 300
		return true
	end

	if U and not af.Character:FindFirstChild"Honey Mask"then
		r"Honey Wreath: equipping Honey Mask first"		
if not i"Honey Mask"then
			return false
		end
		if not af.Character:FindFirstChild"Honey Mask"then
			r"Honey Wreath: Honey Mask not owned/equipped, using wreath anyway"		
end
		if not g.Move(X.Position, "Honey Wreath") then
			if ag.Cancelled or ag.Cancelled2 then
				return false
			end
			R = os.clock() + 60
			return true
		end
	end

	r"Honey Wreath: activating"	
b.Button("Toys", nil, ai, W)
	task.wait(1)
	R = os.clock() + 600
	
	return true
end







const T= {
	Common = 1,
	Rare = 2,
	Epic = 3,
	Legendary = 4,
	Mythic = 5,
}












local U = false

const function V(W)	
for X, Y in W:GetChildren() do
		if Y.Name == "BarRow" then
			const Z = Y:FindFirstChild"Bar"			
const _ = if Z then Z:FindFirstChild"NumberLabel"else nil
			if _ and _:IsA"TextLabel"then
				const ao = _.Text
				const ap, aq = string.match(ao, "(%d+):(%d+)")
				if ap and aq then
					return tonumber(ap) * 60 + tonumber(aq)
				end
				const ar = string.match(ao, "(%d+)%s*s")
				if ar then
					return tonumber(ar)
				end
				if not U then
					U = true
					r("Puffshroom time parse failed, label text:", ao)
				end
			end
		end
	end
	return 0
end

const function ao()	
const ap = e"Puffshroom Blessing"	
if not ap or (ap.Combo or 0) < 100 then
		return false
	end
	
	const aq = ap.TimerDur - (os.time() - ap.TimerStart)
	return ap.TimerDur > 0 and aq / ap.TimerDur > 0.3
end

const function ap(aq, ar)	
if aq.rank ~= ar.rank then
		return aq.rank > ar.rank
	end
	if aq.priority_field ~= ar.priority_field then
		return aq.priority_field
	end
	if ad.puffs_high_lvl_priority and aq.level ~= ar.level then
		return aq.level > ar.level
	end
	return aq.distance < ar.distance
end

const function aq()	
const ar = workspace:FindFirstChild"Happenings"	
const W = if ar then ar:FindFirstChild"Puffshrooms"else nil
	if not W then
		return nil
	end

	const X = T[ad.puffs_min_rarity] or 1
	const Y = af.Root.Position
	local Z
	
for _, as in W:GetChildren() do
		const at = as:FindFirstChild"Puffball Top"		
const au = as:FindFirstChild"Puffball Stem"		
const av = if at then at:FindFirstChild"Attachment"else nil
		const aw = if av then av:FindFirstChild"Gui"else nil
		const ax = if aw then aw:FindFirstChild"NameRow"else nil
		const ay = if ax then ax:FindFirstChild"TextLabel"else nil

		if
			not au
			or not au:IsA"BasePart"			
or not aw
			or not ay
			or not ay:IsA"TextLabel"		
then
			continue
		end

		if V(aw) <= ad.puffs_min_time then
			continue
		end

		const az = ay.Text
		local aA = string.match(az, "(%a*)%s+Puffshroom") or "Common"
		if aA == "" then
			aA = "Common"
		end
		const aB = T[aA] or 1
		const aC = tonumber(string.match(az, "Lvl (%d+)")) or 1

		if aB < X or aC < ad.puffs_min_lvl or aC > ad.puffs_max_lvl then
			continue
		end

		const aD = f.Find(au.Position)
		if not aD or not f.FieldNames[aD] or ad.puffs_fields_bl[aD] then
			continue
		end
		if
			aD == "Stump Field" and b.IsMobReady"StumpSnail"			
or aD == "Coconut Field" and b.IsMobReady"CoconutCrab"			
or aD == "Mountain Top Field" and k.Mondo
		then
			continue
		end

		const aE = au.Position.X - Y.X
		const aF = au.Position.Z - Y.Z
		const aG= {
			instance = as,
			field = aD,
			rarity = aA,
			rank = aB,
			level = aC,
			position = au.Position,
			priority_field = ad.puffs_priority_fields[aD] == true,
			distance = aE * aE + aF * aF,
		}

		if not Z or ap(aG, Z) then
			Z = aG
		end
	end

	return Z
end

const function ar(as)	
f.Set(as.field, true)

	const at = af.Console
	if at then
		at.Status(nil, "Farming", as.rarity, `Puffshroom (lvl {as.level}) in`, as.field)
	end
	r(`Puffshrooms: farming {as.rarity} lvl {as.level} in {as.field}`)

	if f.Find(af.Root.Position) ~= as.field then
		if not g.Move(as.position, as.field) then
			return not ag.Cancelled
		end
	end

	const au= {
		Loot = true,
		Origin = as.position,
		Range = 25,
	}

	const av = os.clock()
	while
		as.instance.Parent
		and ad.puffs_enabled
		and os.clock() - av < 300
		and aj.Heartbeat:Wait()
	do
		if ag.Cancelled then
			return false
		end
		if af.Humanoid.Health == 0 then
			ag.Cancelled = nil
			ai.CharacterAdded:Wait()
			task.wait(1)
			continue
		end
		j(au)
	end

	if ag.Cancelled or not ad.puffs_enabled then
		return not ag.Cancelled
	end

	
	const aw = os.clock()
	local ax	
while not ag.Cancelled and os.clock() - aw < 20 and aj.Heartbeat:Wait() do
		if af.Humanoid.Health == 0 then
			ag.Cancelled = nil
			ai.CharacterAdded:Wait()
			task.wait(1)
			continue
		end
		if j(au) then
			ax = os.clock()
		end
		if ax and os.clock() - ax > 1.5 then
			break
		end
	end

	return true
end

const function as(at)	
if not ad.puffs_enabled then
		return true
	end
	if ad.puffs_maintain and ao() then
		return true
	end

	const au = aq()
	if not au then
		return true
	end

	return ar(au)
end





local at = false

const function au(av)	
const aw = ae.Priorities[av]
	return if aw then aw + 1 else nil
end

const function av(aw)	
const ax = ae.Priorities[aw]
	return if ax then ax - 1 else nil
end

const function aw()
	if at then
		return
	end
	at = true

	L()
	ac.OnChange("priority_tokens_open", am)

	const ax, ay = pcall(function()
		b.Events.CollectibleEvent.OnClientEvent:Connect(N)
	end)
	if not ax then
		r("CollectibleEvent connect failed, Token Priority inactive:", ay)
	end

	
	ae.Add("puffshrooms", as, false, nil, au"sprouts")
	ae.EnabledTasks.puffshrooms = true

	
	
	ae.Add("honeywreath", S, true, { "Loot", "IgnoreConvert" }, av"convert")
	ae.EnabledTasks.honeywreath = true

	ae.Add("prioritytokens", O, true, { "IgnorePrio" }, av"prioritytoken")
	ae.EnabledTasks.prioritytokens = true

	ae.Add("precisemarkstand", Q, true, { "Loot" }, av"tokenlink")
	ae.EnabledTasks.precisemarkstand = true

	task.spawn(function()
		local az = 0
		while af.Active do
			az += 1

			const aA, aB = pcall(function()
				an()
				if az % 6 == 0 then 
					E()
				end
				if az % 20 == 0 then 
					F()
				end
			end)
			if not aA then
				r("poll error:", aB)
			end

			task.wait(0.5)
		end
	end)

	r"loaded (all new features default off)"
end

return { Start = aw }
end a.cq=function()local ab=a.cache.cq if not ab then ab={c=aa()}a.cache.cq=ab end return ab.c end end do local function aa()













const ab = a.h()
const ac = ab.State
const ad = a.f()
const ae = ad.Context
const af = a.a()
const ag = af.LocalPlayer
const ah = af.RunService
const ai = a.d()
const aj = a.bm()
const ak = a.i()
const al = a.al()
const am = a.v().Items
const an = a.g()

const function ao(...)
	print("[Combat]", ...)
end

local ap= {}
const function aq(ar, as, ...)
	const at = os.clock()
	if ap[ar] and at - ap[ar] < as then
		return
	end
	ap[ar] = at
	ao(...)
end

const function ar(as)	
return (ac )[as]
end

local as = 0
local at = 0
const function au()	
if os.clock() - at > 5 then
		at = os.clock()
		const av, aw = pcall(function()
			return ai.StatTools.CountBees()
		end)
		as = if av and type(aw) == "number" and aw > 0 then aw else ad.Bees or 0
	end
	return as
end

const function av()	
return ad.Humanoid and ad.Humanoid.Health > 0
end

const function aw(ax, ay)	
const az, aA = ax.X - ay.X, ax.Z - ay.Z
	return math.sqrt(az * az + aA * aA)
end


const function ax(ay, az, aA, aB)	
const aC = os.clock() + aA
	local aD = ad.Root.Position
	local aE = os.clock()
	local aF = false
	while os.clock() < aC do
		if not av() or (aB and aB()) then
			ad.Humanoid:Move(Vector3.zero, false)
			return false
		end
		const aG = ad.Root.Position
		const b = Vector3.new(ay.X - aG.X, 0, ay.Z - aG.Z)
		if b.Magnitude <= az then
			ad.Humanoid:Move(Vector3.zero, false)
			return true
		end
		ad.Humanoid:Move(b.Unit, false)
		if (aG - aD).Magnitude > 1 then
			aD = aG
			aE = os.clock()
		elseif os.clock() - aE > 1.5 then
			if not aF then
				aF = true
				ad.Humanoid.Jump = true
				aE = os.clock()
			else
				ad.Humanoid:Move(Vector3.zero, false)
				return false
			end
		end
		ah.Heartbeat:Wait()
	end
	ad.Humanoid:Move(Vector3.zero, false)
	return aw(ad.Root.Position, ay) <= az + 2
end


const function ay(az, aA)	
const aB, aC = pcall(aj.Move, az, aA)
	if aB and aC then
		return true
	end
	if aw(ad.Root.Position, az) < 90 then
		return ax(az, 8, 12)
	end
	aq("move_" .. aA, 120, "pathfinding failed to", aA)
	return false
end

const function az(aA)	
const aB = workspace.FlowerZones:FindFirstChild(aA)
	if not aB or not aB:IsA"BasePart"then
		return false
	end
	ak.Set(aA)
	local aC = aB.Position
	if aA == "Coconut Field" then
		aC += Vector3.new(0, 0, -10)
	end
	if ak.Find(ad.Root.Position) == aA then
		return true
	end
	return ay(aC, aA)
end


const function aA(aB, aC)
	const aD = if ac.stingers then ac.stingers_wl[aB] else nil
	const aE = if ac.starsaw then ac.starsaw_wl[aB] else nil
	if aD or aE or aC then
		pcall(al.Run, nil, { Skip = true, Stingers = aD, StarSaw = aE, Oil = aC })
	end
end













local aB




const function aC(aD)	
const aE = os.clock() + aD.seconds
	local aF	
local aG, b = 20, 20
	if aD.field then
		const c = workspace.FlowerZones:FindFirstChild(aD.field)
		if c and c:IsA"BasePart"then
			aF = c.Position
			aG = math.max(c.Size.X / 2 - 6, 4)
			b = math.max(c.Size.Z / 2 - 6, 4)
		else
			aF = aD.origin or ad.Root.Position
		end
	else
		aF = aD.origin or ad.Root.Position
		aG = aD.range or 25
		b = aD.range or 25
	end
	if aD.origin and aD.range then
		aF = aD.origin
		aG = math.min(aG, aD.range)
		b = math.min(b, aD.range)
	end

	local c = 0
	local d = 0
	while os.clock() < aE do
		if not av() then
			return "dead"
		end
		if aD.abort and aD.abort() then
			return "abort"
		end
		if os.clock() - c > 2 then
			c = os.clock()
			if aD.items then
				aA(aD.items, aD.oil)
			end
		end
		if os.clock() - d > 2 then
			d = os.clock()
			aB()
		end

		const e = if aD.avoid then aD.avoid() else {}
		local f		
for g = 1, 24 do
			const h = Vector3.new(
				aF.X + math.random(-aG * 10, aG * 10) / 10,
				aF.Y,
				aF.Z + math.random(-b * 10, b * 10) / 10
			)
			local i = true
			for j, k in e do
				if aw(h, k.pos) < k.radius then
					i = false
					break
				end
			end
			if i and aw(h, ad.Root.Position) > 6 then
				f = h
				break
			end
		end
		if not f then
			
			
			local g			
local h = math.huge
			for i, j in e do
				const k = aw(ad.Root.Position, j.pos)
				if k < h then
					h = k
					g = j
				end
			end
			if g then
				const i = ad.Root.Position - g.pos
				const j = if i.Magnitude > 0.1 then Vector3.new(i.X, 0, i.Z).Unit else Vector3.new(1, 0, 0)
				f = ad.Root.Position + j * (g.radius + 6)
			else
				task.wait(0.25)
				continue
			end
		end
		const g = aE - os.clock()
		ax(f, 4, math.min(4, math.max(g, 0.1)), aD.abort)
	end
	return "done"
end

const function aD(aE, aF)	
const aG = workspace:FindFirstChild"Monsters"	
if not aG then
		return nil, nil
	end
	local b	
local c	
local d = math.huge
	for e, f in aG:GetChildren() do
		if not f:IsA"Model"or not string.find(f.Name, aE, 1, true) then
			continue
		end
		const g = f:FindFirstChild"HumanoidRootPart"		
if not g or not g:IsA"BasePart"then
			continue
		end
		if aF then
			const h = f:FindFirstChild"Target"			
const i = if h and h:IsA"ObjectValue"then h.Value else nil
			if not i or i.Name ~= ag.Name then
				continue
			end
		end
		const h = aw(ad.Root.Position, g.Position)
		if h < d then
			d = h
			b = f
			c = g
		end
	end
	return b, c
end




const function aE(aF)	
for aG, b in aF do
		const c, d = pcall(ai.GetMobRemaining, b)
		if c and type(d) == "number" then
			return d <= 0
		end
	end
	return true
end

const function aF(aG)	
const b, c = pcall(ai.Cache)
	if not b or type(c) ~= "table" then
		return 0
	end
	return tonumber((c.Eggs or {})[aG]) or 0
end

const function aG(b)	
const c, d = pcall(ai.GetBuffInfo, b)
	return c and d ~= nil
end

const function b(c)
	const d = pcall(function()
		for d, e in getconnections((c ).MouseButton1Click) do
			if e.Function then
				e.Function()
			end
		end
	end)
	if not d then
		pcall(function()
			firesignal((c ).MouseButton1Click)
		end)
	end
end



const function c(d, e)	
const f = workspace.Toys:FindFirstChild(d)
	const g = if f then f:FindFirstChild"Platform"else nil
	if not f or not g or not g:IsA"BasePart"then
		aq("toy_" .. d, 300, "toy not found:", d)
		return false
	end
	if e and aw(ad.Root.Position, g.Position) > 30 then
		return true 
	end
	if not e and not ay(g.Position, d) then
		return false
	end
local h, i, j =pcall(ai.Button, "Toys", true, ag, f)
	if not h or j == "Red" then
		return false
	end
	if e then
		return true
	end
	pcall(ai.Button, "Toys", nil, ag, f)
	task.wait(1)
	return true
end









const d= { Bronze = 1, Silver = 2, Gold = 3, Diamond = 4 }
const e = { "Any", "Bronze", "Silver", "Gold", "Diamond" }
const f = {
	{ key = "amulet_kb", old_key = "amulet_kb_old", open_key = "amulet_kb_open", title = "King Beetle Amulet" },
	{ key = "amulet_snail", old_key = "amulet_snail_old", open_key = "amulet_snail_open", title = "Shell Amulet" },
	{ key = "amulet_ant", old_key = "amulet_ant_old", open_key = "amulet_ant_open", title = "Ant Amulet" },
}
local g= {}

const function h(i)	
for j, k in d do
		if string.find(i, j, 1, true) then
			return k
		end
	end
	return 0
end

const function i(j)	
const k, l = pcall(ai.Cache)
	if not k or type(l) ~= "table" or type(l.Amulets) ~= "table" then
		return nil
	end
	for m, n in l.Amulets do
		if type(n) == "table" and type(n.Type) == "string"
			and string.find(n.Type, j, 1, true)
		then
			return h(n.Type)
		end
	end
	return nil
end

local j = 0
local k = ""
local l = 0

aB = function()
	const m = ag:FindFirstChild"PlayerGui"	
const n = if m then m:FindFirstChild"ScreenGui"else nil
	const o = if n then n:FindFirstChild"RewardsPopUp"else nil
	if not o or not (o ).Visible then
		k = ""
		l = 0
		return
	end
	const p = o:FindFirstChild"AmuletFrame"	
const q = if p then p:FindFirstChild"Title"else nil
	const r = if q and q:IsA"TextLabel"then q.Text else ""
	if r == "" then
		return
	end
	local s 	
for t, u in f do
		if string.find(r, u.title, 1, true) then
			s = u
			break
		end
	end
	if not s or not ar(s.key) then
		return 
	end
	if k ~= r then
		k = r
		j = os.clock()
		l = 0
	end
	
	if os.clock() - j < 0.6 or l >= 3 then
		return
	end

	const t = p:FindFirstChild"InfoOld"	
const u = if t and t:IsA"TextLabel"then t.Text else ""
	const v = h(r)
	const w = g[s.key] or 0
	local x	
local y	
if ar(s.old_key) then
		x, y = false, "Auto Keep Old is on"
	elseif w > 0 and v < w then
		x, y = false, `tier below configured minimum {e[w + 1]}`
	elseif u == "None" or u == "" then
		x, y = true, "no old amulet equipped"
	else
		const z = i(s.title)
		if z == nil then
			x, y = false, "could not read old amulet tier, keeping old to be safe"
		elseif v > z then
			x, y = true, `tier upgrade {z} -> {v}`
		elseif v == z and w > 0 and v >= w then
			x, y = true, "same tier as configured preference (user opted in via Configure)"
		else
			x, y = false, `new tier {v} does not beat old tier {z}`
		end
	end

	ao(`amulet popup "{r}": {if x then "accept" else "reject"} ({y})`)
	l += 1
	j = os.clock()
	if x then
		const z = o:FindFirstChild"YesButton"		
if z then
			b(z)
		end
		
		task.spawn(function()
			const A = os.clock() + 4
			while os.clock() < A do
				const B = if n then n:FindFirstChild"QuestionBox"else nil
				if B and (B ).Visible then
					const C = B:FindFirstChild"Box"					
const D = if C then C:FindFirstChild"TextBox"else nil
					const E = if D and D:IsA"TextLabel"then D.Text else ""
					if string.find(string.lower(E), "amulet", 1, true) then
						task.wait(0.3)
						const F = if C then C:FindFirstChild"YesButton"else nil
						if F then
							b(F)
						end
						return
					end
				end
				task.wait(0.1)
			end
		end)
	else
		const z = o:FindFirstChild"NoButton"		
if z then
			b(z)
		end
	end
end




local m = false
local n= {}

const function o(p)	
return not n[p] or os.clock() >= n[p]
end

const function p(q, r)
	n[q] = os.clock() + r
end

const function q(r, s)	
if m or not av() then
		return false
	end
	m = true
	const t = ac.autofarm
	const u = ac.movement_method
	const v = ad.FieldName
	if t then
		ab.Set("autofarm", false, true)
		ae.Cancelled = true 
	end
	if u ~= "Walk" then
		ab.Set("movement_method", "Walk", true)
		ao(r, ": forcing Walk movement for combat (no tween)")
	end
	task.wait(0.3)
	ae.Cancelled = nil 
	const w, x = pcall(s)
	if not w then
		ao(r, "error:", x)
		p(r, 120)
	end
	
	const y = ad.FarmingFieldName
	if y and ad.FieldName ~= y then
		ak.Set(y)
	elseif v and ad.FieldName ~= v then
		ak.Set(v)
	end
	if ac.movement_method ~= u then
		ab.Set("movement_method", u, true)
	end
	if t and not ac.autofarm then
		ab.Set("autofarm", true, true)
	end
	m = false
	return true
end



const function r(s, t, u)	
if not ac.baby_love or aG"Baby Love"then
		return true
	end
	if not ac.baby_love_farm then
		aq("babylove_" .. s, 300, s, ": waiting for Baby Love buff (Farm Baby Love is off)")
		return false
	end
	ao(s, ": farming Baby Love buff before the fight")
	const v = ad.FarmingFieldName or ak.Find(ad.Root.Position) or "Sunflower Field"
	if not az(v) then
		return false
	end
	const w = os.clock() + 240
	while os.clock() < w and av() do
		if aG"Baby Love"then
			ao(s, ": Baby Love buff active, starting fight")
			return true
		end
		if not ac.baby_love then
			return true
		end
		aC{
			field = v,
			seconds = 10,
			abort = function()
				return not ar(u) or aG"Baby Love"			
end,
		}	
end
	ao(s, ": Baby Love did not proc in 240s, skipping this cycle")
	p(t, 300)
	return false
end




const function s()
	if not r("King Beetle", "king", "king_beetle") then
		return
	end
	ao"Killing King Beetle"	
if not ay(Vector3.new(182, 9, 150), "King Beetle") then
		p("king", 300)
		return
	end
	local t	
const u = os.clock() + 4
	while os.clock() < u and not t do
		t = aD("King Beetle", true)
		if not t then
			task.wait(0.25)
		end
	end
	if not t then
		ao"King Beetle did not target us, retry in 600s"		
p("king", 600)
		return
	end
	const v = {
		{ Vector3.new(132, 5, 160), Vector3.new(122, 5, 180) },
		{ Vector3.new(132, 5, 220), Vector3.new(182, 5, 240) },
		{ Vector3.new(232, 5, 220), Vector3.new(242, 5, 180) },
		{ Vector3.new(232, 5, 160), Vector3.new(182, 5, 150) },
	}
	local w = 1
	const x = os.clock() + 300
	while t.Parent and av() and os.clock() < x and ac.king_beetle do
		aA"King Beetle"		
aB()
		for y, z in v[w] do
			if not t.Parent or not av() then
				break
			end
			ax(z, 8, 12, function()
				return not t.Parent or not ac.king_beetle
			end)
		end
		w = w % 4 + 1
		task.wait(1)
	end
	if t.Parent then
		ao"King Beetle fight ended early (timeout/death/switch off), retry in 600s"		
p("king", 600)
		return
	end
	ao"King Beetle defeated, collecting loot"	
aC{ origin = Vector3.new(178, 5, 188), range = 45, seconds = 6 }	
p("king", 600)
end






const function t()
	if au() < 15 then
		aq("tunnel_bees", 600, "Tunnel Bear needs 15 bees, have", au())
		p("tunnel", 300)
		return
	end
	if not r("Tunnel Bear", "tunnel", "tunnel_bear") then
		return
	end
	ao"Killing Tunnel Bear"	
const u = Vector3.new(403, 7, -37)
	if not ay(u, "Tunnel Bear") then
		p("tunnel", 300)
		return
	end
	local v	
local w	
const x = os.clock() + 4
	while os.clock() < x and not v do
		v, w = aD("Tunnel Bear", true)
		if not v then
			task.wait(0.25)
		end
	end
	if not v or not w then
		ao"Tunnel Bear did not target us, leaving and retrying in 600s"		
p("tunnel", 600)
		ay(ag.SpawnPos.Value.Position, "Hive")
		return
	end

	local y = -56	
local z = false
	local A = 1
	local B = 0
	local C = 999
	local D = 0
	local E = 0
	local F = 0
	local G = 0
	const H = os.clock()
	ao"Tunnel Bear lead: start kite lead 26"	
while v.Parent and av() and os.clock() - H < 150 and ac.tunnel_bear do
		if os.clock() - G > 2 then
			G = os.clock()
			aA"Tunnel Bear"		
end
		const I = ad.Root.Position
		const J = w.Position
		const K = aw(I, J)
		if K < C then
			C = K
		end
		if os.clock() - F >= 5 then
			F = os.clock()
			ao(
				"Tunnel Bear lead: dist",
				math.floor(K),
				"bearX",
				math.floor(J.X),
				"playerX",
				math.floor(I.X),
				"hp",
				math.floor(ad.Humanoid.Health)
			)
		end

		const L = Vector3.new(I.X - J.X, 0, I.Z - J.Z)
		local M = false
		if L.Magnitude > 0 then
			const N = L.Unit
			const O = w.AssemblyLinearVelocity
			const P = Vector3.new(O.X, 0, O.Z)
			const Q = P.Magnitude > 8 and P.Unit:Dot(N) > 0.5
			if K < 34 and (Q or K < 22) then
				const R = Vector3.new(-N.Z, 0, N.X)
				const S = I + R * 24
				const T = I - R * 24
				const function U(V)					
return V.X >= 406 and V.X <= 550 and V.Z >= -57 and V.Z <= -39				
end
				local V = if U(S) then S elseif U(T) then T else S
				V = Vector3.new(math.clamp(V.X, 406, 550), u.Y, math.clamp(V.Z, -57, -39))
				if z and B == 1 then
					V = Vector3.new(if A > 0 then 545 else 411, u.Y, if y == -56 then -39 else -56)
					B = 2
					ao("Tunnel Bear turn: loop around (charge) dist", math.floor(K))
				end
				D += 1
				ax(V, 3, 3, function()
					return not v.Parent
				end)
				M = true
			end
		end
		if M then
			continue
		end

		const N = w.AssemblyLinearVelocity
		const O = v:FindFirstChild"Humanoid"		
local P = 1
		if O and O:IsA"Humanoid"and O.MaxHealth > 0 then
			P = O.Health / O.MaxHealth
		end
		local Q		
if math.abs(I.X - J.X) > 10 then
			Q = if I.X >= J.X then 1 else -1		
elseif math.abs(N.X) > 2 then
			Q = if N.X > 0 then 1 else -1		
else
			Q = if I.X >= J.X then 1 else -1		
end
		const R = if Q > 0 then 548 - I.X else I.X - 408
		if P > 0.95 and R > 60 then
			z = false
		end
		if not z and R < 34 and P > 0.2 and K < 60 then
			z = true
			B = 1
			A = Q
			E += 1
			ao(
				"Tunnel Bear turn: start hp",
				math.floor(P * 100),
				"remaining",
				math.floor(R),
				"dist",
				math.floor(K)
			)
		end

		local S		
if z then
			const T = if y == -56 then -39 else -56			
const U = if A > 0 then 545 else 411
			if B == 3 then
				S = Vector3.new(math.clamp(J.X - A * 36, 408, 548), u.Y, T)
				if (I.X - J.X) * A < -24 then
					z = false
					B = 0
					y = T
					ao"Tunnel Bear turn: done, leading back"				
end
			elseif B == 2 then
				S = Vector3.new(U, u.Y, T)
				if math.abs(I.Z - T) < 3 then
					B = 3
					ao"Tunnel Bear turn: crossed end wall"				
end
			else
				S = Vector3.new(U, u.Y, y)
				if K < 16 then
					B = 2
					ao("Tunnel Bear turn: loop around (close) dist", math.floor(K))
				end
			end
		else
			const T = J.X + math.clamp(N.X * 0.35, -12, 12)
			S = Vector3.new(math.clamp(T + Q * 26, 408, 548), u.Y, y)
		end

		const T = Vector3.new(S.X - I.X, 0, S.Z - I.Z)
		if T.Magnitude > 2 then
			const U = I + T.Unit * math.min(9, T.Magnitude)
			ax(Vector3.new(U.X, u.Y, U.Z), 2, 2, function()
				return not v.Parent
			end)
		else
			task.wait(0.05)
		end
	end

	ao(
		"Tunnel Bear lead: end",
		if not v.Parent then "bear_dead" elseif not av() then "player_dead" else "timeout/switch_off",
		"minDist",
		math.floor(C),
		"dodges",
		D,
		"turns",
		E,
		"seconds",
		math.floor(os.clock() - H)
	)
	p("tunnel", 600)
	if not v.Parent then
		aC{ origin = Vector3.new(550, 5, -50), range = 60, seconds = 8 }	
end
	
	
	ay(ag.SpawnPos.Value.Position, "Hive")
end




const function u()
	if au() < 35 then
		aq("crab_bees", 600, "Coconut Crab needs 35 bees, have", au())
		p("crab", 300)
		return
	end
	ao"Killing Coconut Crab"	
if not az"Coconut Field"then
		p("crab", 300)
		return
	end
	local v	
local w	
const x = os.clock() + 6
	while os.clock() < x and not v do
		v, w = aD("Coconut Crab", true)
		if not v then
			task.wait(0.25)
		end
	end
	if not v or not w then
		ao"Coconut Crab did not target us, retry in 600s"		
p("crab", 600)
		return
	end
	const y = aC{
		field = "Coconut Field",
		seconds = 900,
		items = "Coconut Crab",
		oil = ac.crab_oil,
		avoid = function()
			if not w.Parent then
				return {}
			end
			const y= { { pos = w.Position, radius = 50 } }
			
			for z = 1, 5 do
				table.insert(y, { pos = w.Position + Vector3.new(30 * z, 0, 0), radius = 30 })
				table.insert(y, { pos = w.Position + Vector3.new(-30* z, 0, 0), radius = 30 })
			end
			return y
		end,
		abort = function()
			return not v.Parent or not ac.crab
		end,
	}	
if v.Parent then
		ao("Coconut Crab fight ended early:", y, "retry in 600s")
		p("crab", 600)
		return
	end
	ao"Coconut Crab defeated, collecting loot"	
aC{ field = "Coconut Field", seconds = 20 }	
p("crab", 600)
end




const function v(w)	
const x = w:FindFirstChild"Head"	
const y = if x then x:FindFirstChild"GuiAttachment"else nil
	const z = if y then y:FindFirstChild"MonsterGui"else nil
	if not z then
		return nil
	end
	for A, B in z:GetChildren() do
		if B.Name == "BarRow" then
			const C = B:FindFirstChild"Bar"			
const D = if C then C:FindFirstChild"NumberLabel"else nil
			const E = if C then C:FindFirstChild"FillBar"else nil
			if D and D:IsA"TextLabel"and string.find(D.Text, "Time", 1, true)
				and E and E:IsA"GuiObject"			
then
				return E.Size.X.Scale * 15
			end
		end
	end
	return nil
end

const function w(x)
	const y = x:FindFirstChild"HumanoidRootPart"	
if not y or not y:IsA"BasePart"then
		return
	end
	ao"Killing Mondo Chick"	
if not az"Mountain Top Field"then
		p("mondo", 300)
		return
	end
	const z = aC{
		field = "Mountain Top Field",
		seconds = 300,
		items = "Mondo Chick",
		avoid = function()
			return if y.Parent then { { pos = y.Position, radius = 40 } } else {}
		end,
		abort = function()
			return not x.Parent or not ac.mondo
		end,
	}	
p("mondo", 600)
	if x.Parent then
		ao("Mondo Chick fight ended early:", z)
		return
	end
	if ac.mondo_loot then
		ao"Mondo Chick defeated, collecting loot (Collect Mondo Chick Loot on)"		
aC{ field = "Mountain Top Field", seconds = 30 }	
else
		ao"Mondo Chick defeated"		
aC{ field = "Mountain Top Field", seconds = 4 }	
end
end

const function x()	
const y = workspace:FindFirstChild"Clock"	
const z = if y then y:FindFirstChild"SurfaceGui"else nil
	const A = if z then z:FindFirstChild"TextLabel"else nil
	const B = if A and A:IsA"TextLabel"then A.Text else ""
	const C, D = string.match(B, "(%d+):(%d+)")
	if C and D then
		return tonumber(C) * 60 + tonumber(D)
	end
	return tonumber(string.match(B, "%d+"))
end

const function y()
	if au() < 25 then
		aq("mondo_bees", 600, "Mondo Chick needs 25 bees, have", au())
		p("mondo", 300)
		return
	end
	local z = am.Mondo
	if not z then
		z = aD("Mondo Chick", false)
	end
	if not z then
		
		if not ac.mondo_prep then
			return
		end
		const A = x()
		if not A or A > ac.mondo_prep_time then
			return
		end
		ao("Preparing to kill Mondo Chick, spawning in", A, "seconds")
		if not az"Mountain Top Field"then
			p("mondo", 120)
			return
		end
		const B = os.clock() + 90
		while os.clock() < B and av() and ac.mondo do
			z = am.Mondo or aD("Mondo Chick", false)
			if z then
				break
			end
			aC{ field = "Mountain Top Field", seconds = 5 }		
end
		if not z then
			ao"Mondo Chick did not spawn while preparing"			
p("mondo", 300)
			return
		end
	end
	
	
	if ac.mondo_time < 15 then
		const A = v(z)
		if A and A > ac.mondo_time then
			aq(
				"mondo_time",
				120,
				`Mondo Chick has {math.floor(A)} minutes left, waiting until {ac.mondo_time}`
			)
			p("mondo", 30)
			return
		end
	end
	w(z)
end







local z= {}

const function A(B)	
const C = if B then "gifted" else "regular"
	local D = z[C]
	if not D then
		const E, F = pcall(ai.Cache)
		if E and type(F) == "table" and type(F.MonsterTimes) == "table" then
			for G, H in F.MonsterTimes do
				if string.find(string.lower(G), "vicious", 1, true) and type(H) == "number" then
					D = H
					break
				end
			end
		end
	end
	if not D then
		return true
	end
	return workspace:GetServerTimeNow() - D >= 792E2
end

local B


const function C()	
const D = am.Vicious
	if not D or not ac.vicious then
		return "ignore"
	end
	const E = math.min(ac.vicious_min, ac.vicious_max)
	const F = math.max(ac.vicious_min, ac.vicious_max)
	local G	
if D.Lvl < E or D.Lvl > F then
		G = `level {D.Lvl} outside {E}-{F}`
	elseif ac.vicious_gifted and not D.Gifted then
		G = "Gifted Vicious Only is on and this one is not gifted"
	elseif ac.vicious_daily
		and not A(D.Gifted)
		and not (ac.vicious_ignore and D.Gifted)
	then
		G = "Daily Reward Only is on and the 22h daily bonus is not ready"
	end
	if G then
		if B ~= D.Instance then
			B = D.Instance
			ao("Skipping Vicious Bee:", G)
		end
		
		an.EnabledTasks.vicious = nil
		an.EnabledTasks.avoidvicious = nil
		return "reject"
	end
	B = nil
	return "fight"
end

const function D()
	const E = am.Vicious
	if not E then
		return
	end
	ao(
		`{if E.Gifted then "Gifted " else ""}Vicious Bee (lvl {E.Lvl}): found in {E.Field}`
	)
	if not az(E.Field) then
		p("vicious", 120)
		return
	end
	const F = workspace.Particles.WTs:FindFirstChild"WaitingThorn"	
if F and F:IsA"BasePart"then
		ax(F.Position + Vector3.new(0, 0, 5), 6, 8)
	end
	const G = E.Instance
	local H = "done"
	const I = os.clock() + 300
	while G.Parent and av() and os.clock() < I and ac.vicious do
		H = aC{
			field = E.Field,
			origin = E.Root.Position,
			range = 30,
			seconds = 10,
		avoid = function()
			const J= {}
			if E.Root.Parent then
				table.insert(J, { pos = E.Root.Position, radius = 12 })
			end
			const K = workspace.Particles.WTs:FindFirstChild"WaitingThorn"			
if K and K:IsA"BasePart"then
				table.insert(J, { pos = K.Position, radius = 8 })
			end
			return J
		end,
			abort = function()
				return not G.Parent or not ac.vicious
			end,
		}	
end
	if G.Parent then
		ao("Vicious Bee fight ended early:", H)
		p("vicious", 120)
		return
	end
	z[if E.Gifted then "gifted" else "regular"] = workspace:GetServerTimeNow()
	ao"Vicious Bee defeated, daily bonus timer recorded"	
aC{ field = E.Field, seconds = 6 }
end







local E = ""
local F = 0
const G = 5

const function H()	
local I = ac.windy_max_kills
	if ac.windy_degrade then
		I = math.min(I, G)
	end
	return I
end

const function I()	
const J = os.date"%Y-%m-%d"	
if J ~= E then
		E = J
		F = 0
	end
	return F
end

const function J()	
for K in am.WindyMob do
		if K:IsA"Model"and K.Parent then
			const L = K:FindFirstChild"HumanoidRootPart"			
if L and L:IsA"BasePart"then
				const M = K:FindFirstChild"Level"				
const N = if M and M:IsA"NumberValue"					
then M.Value
					else tonumber(string.match(K.Name, "%d+")) or 1
				return K, L, N
			end
		end
	end
	const K, L = aD("Windy Bee", false)
	if K and L then
		const M = K:FindFirstChild"Level"		
const N = if M and M:IsA"NumberValue"			
then M.Value
			else tonumber(string.match(K.Name, "%d+")) or 1
		return K, L, N
	end
	return nil, nil, 0
end

const function K()
	const L, M, N = J()
	if not L or not M then
		return
	end
	const O = math.min(ac.windy_min, ac.windy_max)
	const P = math.max(ac.windy_min, ac.windy_max)
	if N < O or N > P then
		aq("windy_level", 300, `Windy Bee level {N} outside {O}-{P}, skipping`)
		p("windy", 120)
		return
	end
	if I() >= H() then
		aq(
			"windy_cap",
			600,
			`Windy Bee daily kills {F} reached cap {H()}`
				.. if ac.windy_degrade then " (degraded loot cap)" else ""
		)
		p("windy", 600)
		return
	end
	ao(`Windy Bee (lvl {N}) found, kills today {F}/{H()}`)
	local Q = ak.Find(M.Position)
	local R = N
	const S = os.clock() + 360
	while L.Parent and av() and os.clock() < S and ac.windy do
		const T = ak.Find(M.Position)
		const U = L:FindFirstChild"Level"		
const V = if U and U:IsA"NumberValue"then U.Value else R
		if (T and Q and T ~= Q) or V > R then
			
			F += 1
			ao(`Windy Bee defeated, kills today {F}/{H()}`)
			if F >= H() then
				ao"Windy Bee daily cap reached, stopping"				
break
			end
		end
		if T then
			Q = T
		end
		R = V
		if T and ak.Find(ad.Root.Position) ~= T then
			if not az(T) then
				task.wait(1)
				continue
			end
		end
		
		const W = M.Position
		const X = aw(ad.Root.Position, W)
		if X > 28 then
			ax(W, 22, 4, function()
				return not L.Parent
			end)
		elseif X < 12 then
			const Y = ad.Root.Position - W
			const Z = if Y.Magnitude > 0.1 then Vector3.new(Y.X, 0, Y.Z).Unit else Vector3.new(1, 0, 0)
			ax(ad.Root.Position + Z * 16, 4, 3)
		else
			aC{
				field = T,
				origin = W,
				range = 26,
				seconds = 5,
				avoid = function()
					return if M.Parent then { { pos = M.Position, radius = 12 } } else {}
				end,
				abort = function()
					return not L.Parent or not ac.windy
				end,
			}		
end
	end
	p("windy", 60)
end

local L = 0
const function M()
	const N = aF"CloudVial"	
if N < ac.vials_min then
		return
	end
	if os.clock() < L then
		return
	end
	const O, P = pcall(ai.Cache)
	if O and type(P) == "table" and type(P.SystemTimes) == "table" then
		const Q = P.SystemTimes.WindShrine
		if type(Q) == "number" and workspace:GetServerTimeNow() - Q < 3600 then
			L = os.clock() + (3600 - (workspace:GetServerTimeNow() - Q))
			aq("shrine_cd", 600, "Wind Shrine donation on cooldown")
			return
		end
	end
	const Q = workspace.NPCs:FindFirstChild"Wind Shrine"	
const R = if Q then Q:FindFirstChild"Platform"else nil
	if not R or not R:IsA"BasePart"then
		aq("shrine_missing", 600, "Wind Shrine platform not found")
		p("vials", 600)
		return
	end
	ao(`Donating x{N} Cloud Vial at Wind Shrine (minimum {ac.vials_min})`)
	if not ay(R.Position, "Wind Shrine") then
		p("vials", 300)
		return
	end
	L = os.clock() + 3600
	pcall(ai.Event.WindShrineDonation, "CloudVial", N)
	task.wait(0.5)
	pcall(ai.Event.WindShrineTrigger)
	aC{ origin = R.Position, range = 45, seconds = 10 }	
p("vials", 600)
end




const function N()
	if au() < 20 then
		aq("ant_bees", 600, "Ant Challenge needs 20 bees, have", au())
		p("ant", 300)
		return
	end
	const O = workspace.Toys:FindFirstChild"Ant Challenge"	
if not O then
		aq("ant_missing", 600, "Ant Challenge toy not found")
		p("ant", 600)
		return
	end
	const P = O:FindFirstChild"Busy"	
if not P or not P:IsA"BoolValue"then
		aq("ant_busy_missing", 600, "Ant Challenge Busy value not found")
		p("ant", 600)
		return
	end
	if P.Value then
		p("ant", 60)
		return
	end
	if aF"AntPass"< 1 then
		if not ac.ant_buy_pass then
			aq("ant_pass", 600, "No Ant Pass and Auto Buy Ant Pass is off")
			p("ant", 600)
			return
		end
		if aF"Ticket"< 10 then
			aq("ant_ticket", 600, "Auto Buy Ant Pass needs 10 Tickets, have", aF"Ticket")
			p("ant", 600)
			return
		end
		ao"Buying Ant Pass (10 Tickets)"		
if not c"Ant Pass Dispenser"or aF"AntPass"< 1 then
			ao"Ant Pass purchase failed, retry in 300s"			
p("ant", 300)
			return
		end
	end
	ao"Doing Ant Challenge"	
if not c"Ant Challenge"then
		ao"Failed to activate Ant Challenge, retry in 300s"		
p("ant", 300)
		return
	end
	task.wait(1)
	if not P.Value then
		ao"Ant Challenge did not start, retry in 300s"		
p("ant", 300)
		return
	end
	ak.Set"Ant Field"	
const Q = os.clock() + 300
	while P.Value and av() and os.clock() < Q and ac.ant do
		aC{
			field = "Ant Field",
			seconds = 10,
			items = "Ant Challenge",
			avoid = function()
				const R= {}
				const S = workspace:FindFirstChild"Monsters"				
if S then
					for T, U in S:GetChildren() do
						if U:IsA"Model"and string.find(U.Name, "Ant", 1, true) then
							const V = U:FindFirstChild"HumanoidRootPart"							
if V and V:IsA"BasePart"then
								const W = if string.find(U.Name, "Giant Ant", 1, true) then 25 else 15
								table.insert(R, { pos = V.Position, radius = W })
							end
						end
					end
				end
				
				
				for T = 20, 160, 20 do
					table.insert(R, { pos = Vector3.new(T, 39, 612), radius = 20 })
				end
				const T = O:FindFirstChild"Walls"				
const function U(V, W)					
const X = if T then T:FindFirstChild(V) else nil
					const Y = if X then X:FindFirstChild(W) else nil
					return Y ~= nil and Y:IsA"BasePart"and Y.BrickColor.Name == "Really red"
				end
				local V				
if U("WallLeft", "Door1") or U("WallRight", "Door1") then
					V = 574
				elseif U("WallLeft", "Door2") or U("WallRight", "Door2") then
					V = 593
				end
				if V then
					for W = 20, 160, 20 do
						table.insert(R, { pos = Vector3.new(W, 39, V), radius = 20 })
					end
				end
				return R
			end,
			abort = function()
				return not P.Value or not ac.ant
			end,
		}	
end
	ao"Ant Challenge finished"	
p("ant", 60)
end




const function O()
	if au() < 15 then
		aq("snail_bees", 600, "Stump Snail needs 15 bees, have", au())
		p("snail", 300)
		return
	end
	ao"Training Stump Snail"	
if not az"Stump Field"then
		p("snail", 300)
		return
	end
	local P	
local Q	
const R = os.clock() + 6
	while os.clock() < R and not P do
		P, Q = aD("Stump Snail", true)
		if not P then
			task.wait(0.25)
		end
	end
	if not P or not Q then
		ao"Stump Snail did not target us, retry in 600s"		
p("snail", 600)
		return
	end
	const S = aC{
		field = "Stump Field",
		seconds = 300,
		items = "Stump Snail",
		avoid = function()
			return if Q.Parent then { { pos = Q.Position, radius = 25 } } else {}
		end,
		abort = function()
			return not P.Parent or not ac.snail
		end,
	}	
if P.Parent then
		ao("Stump Snail training paused:", S, "(resumes in 60s if still ready)")
		p("snail", 60)
		return
	end
	ao"Stump Snail defeated, collecting loot"	
aC{ field = "Stump Field", seconds = 8 }	
p("snail", 600)
end







const P= {
	{
		key = "werewolf",
		name = "Werewolf",
		groups = { { spawners = { "WerewolfCave" }, bees = 15, field = "Cactus Field" } },
	},
	{
		key = "mantis",
		name = "Mantis",
		groups = {
			{ spawners = { "ForestMantis1", "ForestMantis2" }, bees = 15 },
			{ spawners = { "PineappleMantis1" }, bees = 10 },
		},
	},
	{
		key = "scorpion",
		name = "Scorpion",
		groups = { { spawners = { "RoseBush", "RoseBush2" }, bees = 15 } },
	},
	{
		key = "ladybug",
		name = "Ladybug",
		groups = {
			{ spawners = { "MushroomBush" }, bees = 0 },
			{ spawners = { "Ladybug Bush" }, bees = 0 },
			{ spawners = { "Ladybug Bush 2", "Ladybug Bush 3" }, bees = 5 },
		},
	},
	{
		key = "beetle",
		name = "Rhino Beetle",
		groups = {
			{ spawners = { "Rhino Bush" }, bees = 0 },
			{ spawners = { "Rhino Cave 1" }, bees = 0 },
			{ spawners = { "Rhino Cave 2", "Rhino Cave 3" }, bees = 5 },
			{ spawners = { "PineappleBeetle" }, bees = 10 },
		},
	},
	{
		key = "spider",
		name = "Spider",
		groups = { { spawners = { "Spider Cave" }, bees = 5 } },
	},
}

const function Q(R)	
const S = workspace:FindFirstChild"MonsterSpawners"	
const T = if S then S:FindFirstChild(R) else nil
	if T and T:IsA"BasePart"then
		return T.Position
	end
	return nil
end


const function R()	
for S, T in P do
		if not ar(T.key) then
			continue
		end
		for U, V in T.groups do
			const W = `mob_{T.key}_{U}`
			if au() < V.bees or not o(W) then
				continue
			end
			local X = false
			for Y, Z in V.spawners do
				if aE{ Z }then
					X = true
					break
				end
			end
			if not X then
				continue
			end
			q(W, function()
				const Y = Q(V.spawners[1])
				const Z = V.field or (if Y then ak.Find(Y) else nil)
				ao("Killing", T.name, "in", Z or "unknown field")
				if Z then
					if not az(Z) then
						p(W, 300)
						return
					end
				elseif Y then
					if not ay(Y, T.name) then
						p(W, 300)
						return
					end
				end
				local _				
local aH				
const aI = os.clock() + 5
				while os.clock() < aI and not _ do
					_, aH = aD(T.name, true)
					if not _ then
						task.wait(0.25)
					end
				end
				if not _ or not aH then
					ao(T.name, "did not target us, retry in 300s")
					p(W, 300)
					return
				end
				const aJ = Z or ak.Find(aH.Position)
				aC{
					field = aJ,
					origin = aH.Position,
					range = 40,
					seconds = 120,
					avoid = function()
						return if aH.Parent then { { pos = aH.Position, radius = 18 } } else {}
					end,
					abort = function()
						return not _.Parent or not ar(T.key)
					end,
				}				
if _.Parent then
					ao(T.name, "fight ended early, retry in 300s")
					p(W, 300)
					return
				end
				ao(T.name, "defeated, collecting loot")
				aC{ field = aJ, origin = aH.Position, range = 25, seconds = 6 }				
p(W, 60)
			end)
			return true
		end
	end
	return false
end




const function aH()
	if au() < 5 then
		p("snowbear", 300)
		return
	end
	local aI, aJ = aD("Snowbear", true)
	if not aI then
		if c("Snowbear", true) then
			ao"Spawning Snowbear"			
if not c"Snowbear"then
				p("snowbear", 600)
				return
			end
			const S = os.clock() + 5
			while os.clock() < S and not aI do
				aI, aJ = aD("Snowbear", true)
				if not aI then
					task.wait(0.25)
				end
			end
		end
	end
	if not aI or not aJ then
		aq("snowbear_none", 600, "Snowbear not available (already done or on cooldown)")
		p("snowbear", 600)
		return
	end
	ao"Killing Snowbear"	
if not az"Spider Field"then
		p("snowbear", 300)
		return
	end
	aC{
		field = "Spider Field",
		seconds = 120,
		items = "Snowbear",
		avoid = function()
			return if aJ.Parent
				then { { pos = aJ.Position, radius = aJ.Size.X + 20 } }
				else {}
		end,
		abort = function()
			return not aI.Parent or not ac.snowbear
		end,
	}	
if aI.Parent then
		ao"Snowbear fight ended early, retry in 600s"		
p("snowbear", 600)
		return
	end
	ao"Snowbear defeated, collecting loot"	
aC{ field = "Spider Field", seconds = 8 }	
p("snowbear", 600)
end

const aI = { "Party Cogmower", "Party Cogturret", "Party Mechsquito", "Party Mega Mechsquito" }



const function aJ()	
const S= {}
	const T = ac.roboparty_mobs_bl or {}
	const U= { workspace }
	const V = workspace:FindFirstChild"Monsters"	
if V then
		table.insert(U, V)
	end
	for W, X in U do
		for Y, Z in X:GetChildren() do
			if table.find(aI, Z.Name) and not T[Z.Name] then
				const _ = Z:FindFirstChild"Body"				
if _ and _:IsA"BasePart"then
					table.insert(S, { name = Z.Name, body = _, field = ak.Find(_.Position) })
				end
			end
		end
	end
	return S
end

const function S()
	local T = aJ()
	if #T == 0 and ac.roboparty_spawn then
		if c("Robo Party Cake", true) then
			ao"Spawning Robo Party"			
if c"Robo Party Cake"then
				const U = os.clock() + 8
				while os.clock() < U and #T == 0 do
					task.wait(0.5)
					T = aJ()
				end
			end
		end
	end
	if #T == 0 then
		p("roboparty", 120)
		return
	end
	if not ac.roboparty and not ac.roboparty_spawn then
		return
	end
	const U = T[1]
	const V = U.field
	ao("Robo Party: killing", U.name, "in", V or "unknown field")
	if V and not az(V) then
		p("roboparty", 300)
		return
	end
	local W	
const X = os.clock() + 600
	while av() and os.clock() < X and (ac.roboparty or ac.roboparty_spawn) do
		const Y = aJ()
		local Z= {}
		for _, aK in Y do
			if not V or aK.field == V then
				table.insert(Z, aK)
			end
		end
		if #Z == 0 then
			if not W then
				W = os.clock()
			elseif os.clock() - W > 4 then
				break
			end
			task.wait(0.5)
			continue
		end
		W = nil
		const aK = Z[1]
		aC{
			field = V,
			origin = aK.body.Position,
			range = 34,
			seconds = 8,
			items = "Robo Party",
			avoid = function()
				const _= {}
				for aL, aM in aJ() do
					table.insert(_, { pos = aM.body.Position, radius = 20 })
				end
				return _
			end,
			abort = function()
				return not aK.body.Parent
			end,
		}	
end
	ao"Robo Party finished, collecting loot"	
if V then
		aC{ field = V, seconds = 8 }	
end
	p("roboparty", 120)
end




local aK = false

const function aL()
	aB()
	if not av() then
		return
	end

	
	const aM = C()
	if aM == "fight" and o"vicious"then
		q("vicious", D)
		return
	end

	if ac.windy and o"windy"then
		const T = J()
		if T then
			q("windy", K)
			return
		end
	end

	if ac.mondo and o"mondo"then
		const T = am.Mondo ~= nil or aD("Mondo Chick", false) ~= nil
		const U = ac.mondo_prep
			and (x() or math.huge) <= ac.mondo_prep_time
		if T or U then
			q("mondo", y)
			return
		end
	end

	if ac.king_beetle and o"king"and aE{ "King Beetle Cave", "KingBeetle" }then
		q("king", s)
		return
	end

	if ac.tunnel_bear and o"tunnel"and aE{ "TunnelBear" }then
		q("tunnel", t)
		return
	end

	if ac.crab and o"crab"and aE{ "CoconutCrab" }then
		q("crab", u)
		return
	end

	if ai.IsBeesmas then
		if ac.snowbear and o"snowbear"then
			q("snowbear", aH)
			return
		end
		if (ac.roboparty or ac.roboparty_spawn) and o"roboparty"then
			if #aJ() > 0 or ac.roboparty_spawn then
				q("roboparty", S)
				return
			end
		end
	end

	if ac.ant and o"ant"and au() >= 20 then
		const T = workspace.Toys:FindFirstChild"Ant Challenge"		
const U = if T then T:FindFirstChild"Busy"else nil
		const V = U ~= nil and U:IsA"BoolValue"and U.Value
		const W = aF"AntPass">= 1
			or (ac.ant_buy_pass and aF"Ticket">= 10)
		if T and not V and W then
			q("ant", N)
			return
		end
	end

	if ac.snail and o"snail"and aE{ "StumpSnail" }then
		q("snail", O)
		return
	end

	if R() then
		return
	end

	if ac.vials_donate and o"vials"and aF"CloudVial">= ac.vials_min then
		q("vials", M)
		return
	end
end

const function aM()
	if aK then
		return
	end
	aK = true
	for T, U in f do
		ab.OnChange(U.open_key, function()
			const V = ((g[U.key] or 0) + 1) % 5
			g[U.key] = V
			const W = `{U.title}: minimum tier = {e[V + 1]}`
				.. " (session only, click Configure again to change)"
			ao(W)
			if ad.Notify then
				ad.Notify("Configure Amulet", W)
			end
		end)
	end
	task.spawn(function()
		while true do
			const T, U = pcall(aL)
			if not T then
				ao("error:", U)
				task.wait(5)
			end
			task.wait(1)
		end
	end)
	ao"combat_extra started (all Combat switches default off)"
end

return { Start = aM }
end a.cr=function()local ab=a.cache.cr if not ab then ab={c=aa()}a.cache.cr=ab end return ab.c end end do local function aa()

























const ab = a.h()
const ac = a.h().State
const ad = a.d()
const ae = a.c()
const af = a.bm()
const ag = a.i()
const ah = a.y()
const ai = a.al()
const aj = a.w()
const ak = a.a()
const al = ak.LocalPlayer
const am = ak.ReplicatedStorage
const an = a.f()

const ao = {
	"Bee Bear",
	"Black Bear",
	"Brown Bear",
	"Bucko Bee",
	"Dapper Bear",
	"Honey Bee",
	"Mother Bear",
	"Onett",
	"Panda Bear",
	"Polar Bear",
	"Riley Bee",
	"Science Bear",
	"Spirit Bear",
}


const ap = {
	{
		Name = "Main bears first",
		Order = {
			"Bee Bear",
			"Science Bear",
			"Dapper Bear",
			"Spirit Bear",
			"Onett",
			"Mother Bear",
			"Panda Bear",
			"Black Bear",
			"Brown Bear",
			"Bucko Bee",
			"Riley Bee",
			"Honey Bee",
			"Polar Bear",
		},
	},
	{
		Name = "Repeatable bears first",
		Order = {
			"Brown Bear",
			"Bucko Bee",
			"Riley Bee",
			"Honey Bee",
			"Polar Bear",
			"Black Bear",
			"Mother Bear",
			"Panda Bear",
			"Science Bear",
			"Dapper Bear",
			"Onett",
			"Spirit Bear",
			"Bee Bear",
		},
	},
	{ Name = "Schema order", Order = ao },
}



const aq= {
	["Panda Bear"] = 5,
	["Science Bear"] = 10,
	["Dapper Bear"] = 10,
	["Polar Bear"] = 15,
	["Honey Bee"] = 15,
	["Riley Bee"] = 15,
Onett=30,
	["Spirit Bear"] = 35,
}

const ar = {
	"Paper Planter",
	"Plastic Planter",
	"Candy Planter",
	"Red Clay Planter",
	"Blue Clay Planter",
	"Tacky Planter",
	"Pesticide Planter",
	"Petal Planter",
	"Heat-Treated Planter",
	"Hydroponic Planter",
	"The Planter Of Plenty",
}


const as= {
	Comforting = { "Pine Tree Forest", "Bamboo Field", "Dandelion Field" },
	Invigorating = { "Pepper Patch", "Mountain Top Field", "Cactus Field", "Clover Field" },
	Refreshing = { "Coconut Field", "Strawberry Field", "Blue Flower Field" },
	Satisfying = { "Pumpkin Patch", "Pineapple Patch", "Sunflower Field" },
	Motivating = { "Rose Field", "Spider Field", "Stump Field", "Mushroom Field" },
}


const at= {
	Blueberry = { "Blue Flower Field", "Bamboo Field", "Stump Field", "Pine Tree Forest" },
	Strawberry = { "Mushroom Field", "Strawberry Field", "Rose Field", "Pepper Patch" },
	Pineapple = { "Pineapple Patch" },
	Gumdrops = { "Blue Flower Field", "Strawberry Field", "Pineapple Patch", "Stump Field" },
	SunflowerSeed = { "Sunflower Field" },
	Honeysuckle = { "Sunflower Field", "Blue Flower Field", "Rose Field" },
	Stinger = { "Cactus Field", "Rose Field" },
	Whirligig = { "Pine Tree Forest" },
	Neonberry = { "Pineapple Patch", "Cactus Field" },
}

const au= {
	Treat = true,
	SunflowerSeed = true,
	Pineapple = true,
	Strawberry = true,
	Blueberry = true,
	MoonCharm = true,
	GingerbreadBear = true,
	AgedGingerbreadBear = true,
	Neonberry = true,
}


const av = {
	10, 50, 250, 1000, 5000, 20000, 80000, 350000, 800000, 2000000,
	4000000, 8000000, 15000000, 30000000, 150000000, 600000000, 2.5e9,
	1e10, 2.5e10, 5e11, 5e12, 1e14, 1e15, 1e16,
}

const aw= {
	Basic = true,
	Bomber = true,
	Brave = true,
	Bumble = true,
	Cool = true,
	Hasty = true,
	Looker = true,
	Rad = true,
	Rascal = true,
	Stubborn = true,
}

local ax = 1
local ay = false
local az = 0
local aA = 0
local aB = 0
local aC = 0
local aD = 0
local aE= {}
local aF = 0
const aG= {}
const aH= {}
const aI= {}
local aJ

const function aK(aL)
	print("[Quests Extra]", aL)
end

const function aL(aM, b, c)
	const d = os.clock()
	if aI[aM] and d - aI[aM] < (c or 60) then
		return
	end
	aI[aM] = d
	aK(b)
end

const function aM(b, c)	
return type(b) == "table" and b[c] == true
end

const function b(c)	
if type(c) ~= "table" then
		return false
	end
	for d, e in pairs(c) do
		if e == true then
			return true
		end
	end
	return false
end


const function c(d, e)	
return d == "Black Bear" and not e and ac.quest_blackbear
		or d == "Mother Bear" and ac.quest_motherbear
		or d == "Panda Bear" and ac.quest_pandabear
		or d == "Science Bear" and ac.quest_sciencebear
		or d == "Dapper Bear" and ac.quest_dapperbear
		or d == "Onett" and ac.quest_onett
		or d == "Spirit Bear" and ac.quest_spiritbear
		or d == "Black Bear" and e and ac.quest_blackbear2
		or d == "Brown Bear" and ac.quest_brownbear
		or d == "Bucko Bee" and ac.quest_buckobee
		or d == "Riley Bee" and ac.quest_rileybee
		or d == "Honey Bee" and ac.quest_honeybee
		or d == "Polar Bear" and ac.quest_polarbear
		or string.find(d, "Gummy Bear", 1, true) ~= nil and ac.quest_gummybear
		or string.find(d, "Bee Bear", 1, true) ~= nil and ac.quest_beebear
		or false
end

const function d(e)	
if not e then
		return 99
	end
	const f = if ac.quest_bear_priority then ap[ax].Order else ao
	const g = table.find(f, e)
	return g or 99
end


const function e(f, g)	
local h = d(g)
	if ac.quest_xmas_prio and f == "Xmas" then
		h -= 1000
	end
	return h
end
















const function f(g)	
const h= {}
	const i = g.Quests and g.Quests.Active or {}
	for j, k in ipairs(i) do
		const l = if type(k) == "table" then k.Name else k
		const m = if type(l) == "string" then ad.QuestData[l] else nil
		if not m or not m.NPC or m.Hidden then
			continue
		end
		if m.Theme == "Xmas" and not ac.quest_xmas then
			continue
		end
		if not c(m.NPC, m.Repeatable == true) then
			continue
		end
		local n = m.Tasks
		if type(n) == "function" then
			const o, p = pcall(ae, n, am.Quests, g)
			n = if o then p else nil
		end
		if type(n) ~= "table" then
			continue
		end
		const o, p = pcall(
			ad.QuestProgress,
			n,
			g,
			if type(k) == "table" then k.StartValues else nil,
			l
		)
		if not o or type(p) ~= "table" then
			continue
		end
		const q= { Name = l, NPC = m.NPC, Theme = m.Theme, Tasks = {} }
		for r, s in pairs(p) do
			const t = n[r]
			if type(t) ~= "table" or type(s) ~= "table" then
				continue
			end
			local u = t.Description
			if type(u) == "function" then
				const v, w = pcall(
					ae,
					u,
					am.Gui.QuestMenu.QuestMenuData,
					g
				)
				u = if v then w else nil
			end
			table.insert(q.Tasks, {
				Info = t,
				Frac = tonumber(s[1]) or 0,
				Cur = tonumber(s[2]) or 0,
				Goal = tonumber(s[3]) or 0,
				Desc = if type(u) == "string" then u else "",
			})
		end
		table.insert(h, q)
	end
	table.sort(h, function(j, k)
		return e(j.Theme, j.NPC) < e(k.Theme, k.NPC)
	end)
	return h
end



const function g()
	if not ac.quest_enabled then
		return
	end
	if not ac.quest_xmas_prio and not ac.quest_bear_priority then
		return
	end
	const h = os.clock()
	if h - aC < 5 then
		return
	end
	aC = h
	const i, j = pcall(aj.Refresh)
	if not i then
		aL("refresh", "Quest Refresh lỗi: " .. tostring(j))
		return
	end
	for k, l in ipairs{
		aj.State.List,
		aj.State.Priority,
		aj.State.Planters,
		aj.State.Puffshrooms,
	}do
		table.sort(l, function(m, n)
			return e(m.Theme, m.NPC) < e(n.Theme, n.NPC)
		end)
	end
end


const function h(i, j)
	if not ac.quest_enabled or not ac.quest_goo then
		return
	end
	local k	
for l, m in ipairs(j) do
		for n, o in ipairs(m.Tasks) do
			if o.Info.Type == "Collect Goo" and o.Frac < 1 then
				k = m
				break
			end
		end
		if k then
			break
		end
	end
	if not k then
		return
	end
	if ac.quest_goo_method ~= "Gumdrops" then
		aL(
			"goo_passive",
			`Goo Method = Passive: farm goo quest "{k.Name}" không dùng Gumdrops`
		)
		return
	end
	
	if not ag.Find(an.Root.Position) then
		return
	end
	ai.Run(nil, { Skip = true, Gumdrops = true }, i)
end


const function i(j)	
const k = workspace:FindFirstChild"NPCs"	
if not k then
		return nil
	end
	if j == "Bee Bear" then
		for l, m in ipairs(k:GetChildren()) do
			if string.find(m.Name, "Bee Bear", 1, true) then
				return m
			end
		end
		return nil
	end
	if j == "Onett" then
		return k:FindFirstChild"Onett With Stickers"or k:FindFirstChild"Onett"	
end
	return k:FindFirstChild(j)
end

const function j(k, l, m)	
const n = k:FindFirstChild"Platform"	
const o = if n then n:FindFirstChild"AlertPos"else nil
	const p = if o then o:FindFirstChild"AlertGui"else nil
	const q = if p then p:FindFirstChild"ImageLabel"else nil
	if q and (q ).ImageTransparency == 0 then
		return true
	end
	
	if l == "Polar Bear" and type(m.NPCs) == "table" and m.NPCs[l] then
		return true
	end
	return false
end

const function k(l, m)	
const n = i(l)
	if not n then
		aL("claim_missing_" .. l, `Auto Claim: không tìm thấy NPC {l}`)
		return false
	end
	if not j(n, l, m) then
		return false
	end
	const o = n:FindFirstChild"Platform"	
if not o then
		return false
	end
	aK(`Auto Claim Quests: tới {l} nhận/trả nhiệm vụ`)
	aG[l] = os.clock() + 20
	for p = 1, 3 do
		if not af.Move((o ).Position, l) then
			aK(`Auto Claim: không tới được {l} (lần {p})`)
			return true
		end
		ad.Button("NPCs", nil, al, n)
		const q = os.clock() + 2
		while not ah.Dialog.Visible and os.clock() < q do
			task.wait(0.1)
		end
		if not ah.Dialog.Visible then
			aK(`Auto Claim: dialog {l} không mở`)
			return true
		end
		ah.DoDialog()
		task.wait(0.5)
		if not j(n, l, m) then
			aK(`Auto Claim: xong {l}`)
			return true
		end
	end
	aK(`Auto Claim: {l} vẫn còn dấu chấm than sau 3 lần, chờ vòng sau`)
	return true
end

const function l(m)
	if not b(ac.quest_claim) then
		return
	end
	const n = os.clock()
	if n - az < 8 then
		return
	end
	az = n
	const o, p = pcall(ad.StatTools.CountBees)
	const q = (if o then tonumber(p) else nil) or an.Bees or 0
	const r = table.clone(
		if ac.quest_bear_priority then ap[ax].Order else ao
	)
	if ac.quest_xmas_prio and ad.IsBeesmas then
		const s = table.find(r, "Bee Bear")
		if s then
			table.remove(r, s)
			table.insert(r, 1, "Bee Bear")
		end
	end
	for s, t in ipairs(r) do
		if not aM(ac.quest_claim, t) then
			continue
		end
		if aG[t] and n < aG[t] then
			continue
		end
		const u = aq[t]
		if u and q < u then
			continue
		end
		if k(t, m) then
			return 
		end
	end
end




const function m(n)	
const o= {}
	const p = n.Honeycomb
	if type(p) ~= "table" then
		return o
	end
	for q, r in pairs(p) do
		if type(r) ~= "table" then
			continue
		end
		for s, t in pairs(r) do
			if type(t) == "table" and t.Type then
				const u = tonumber(string.sub(tostring(q), 2))
				const v = tonumber(string.sub(tostring(s), 2))
				if u and v then
					table.insert(o, { Col = u, Row = v, Bee = t })
				end
			end
		end
	end
	return o
end

const function n()
	const o = al.SpawnPos and al.SpawnPos.Value
	if o and (an.Root.Position - o.Position).Magnitude > 9 then
		af.Move(o.Position, "Hive")
		task.wait(0.5)
	end
end

const function o(p, q, r)	
n()
	const s, t, u = pcall(
		ad.Event.ConstructHiveCellFromEgg,
		p.Col,
		p.Row,
		q,
		r,
		false
	)
	if not s then
		aK(`ConstructHiveCellFromEgg lỗi ({q} x{r}): {tostring(t)}`)
		return false
	end
	return u == true
end

const function p(q, r)	
return tonumber(q.Eggs and q.Eggs[r]) or 0
end

const function q(r, s, t)	
const u = t.Info.Item
	const v = math.max(0, math.floor(t.Goal - t.Cur))
	if v < 1 then
		return false
	end
	const w = p(r, u)
	if w < 1 then
		aL(
			"feed_stock_" .. u,
			`Feed Bees: hết {u} cho quest "{s.Name}", chờ có thêm`
		)
		return false
	end
	local x	
for y, z in ipairs(m(r)) do
		if not x or (z.Bee.Bond or 0) < (x.Bee.Bond or 0) then
			x = z
		end
	end
	if not x then
		return false
	end
	const y = math.min(v, w)
	aK(`Feed Bees: cho ăn {u} x{y} (quest "{s.Name}", ô {x.Col},{x.Row})`)
	if o(x, u, y) then
		t.wait(0.25)
		return true
	end
	aL("feed_fail", `Feed Bees: cho ăn {u} thất bại, thử lại vòng sau`, 30)
	return true 
end

const function r(s, t)	
const u = os.clock()
	if u - aF < 10 then
		return false
	end
	const v = al.CoreStats.Honey.Value
	local w	
const x, y = pcall(
		ae,
		require(am.ItemPackages).GetCost,
		am.ItemPackages,
		{ Category = "Eggs", Type = "Treat", Amount = t },
		s
	)
	if x and type(y) == "table" then
		w = 0
		for z, A in ipairs(if y[1] then y else { y }) do
			if A.Category ~= "Honey" or type(A.Amount) ~= "number" then
				w = nil
				break
			end
			w += A.Amount
		end
	end
	if not w then
		aL("treat_cost", "Purchase Treats: không đọc được giá Treat, không mua")
		return false
	end
	if w > v then
		aL(
			"treat_honey",
			`Purchase Treats: cần {w} Honey mua {t} Treat, đang có {v}, chờ farm thêm`
		)
		return false
	end
	aF = u
	aK(`Purchase Treats To Level Up: mua {t} Treat giá {w} Honey`)
	const z, A = pcall(
		ad.Event.ItemPackageEvent,
		"Purchase",
		{ Category = "Eggs", Type = "Treat", Amount = t }
	)
	if not z or A == false then
		aK"Purchase Treats: game từ chối mua Treat"		
return false
	end
	task.wait(0.5)
	return true
end

const function s(t, u, v)	
local w = tonumber(v.Info.Level)
		or tonumber(string.match(v.Desc, "Level (%d+)"))
	if not w then
		return false
	end
	const x = m(t)
	local y	
local z = 0
	while w > 1 and not y do
		for A, B in ipairs(x) do
			if (B.Bee.Lvl or 1) == w - 1 then
				const C = (av[B.Bee.Lvl] or 0) - (B.Bee.Bond or 0)
				if C > 0 and (not y or C < z) then
					y = B
					z = C
				end
			end
		end
		if not y then
			w -= 1
		end
	end
	if not y then
		aL("level_none", `Level Up Bees: không có bee dưới Level {w} cho quest "{u.Name}"`)
		return false
	end
	const A = math.max(1, math.ceil(z / 10))
	local B = p(t, "Treat")
	if B < A and ac.quest_treats then
		if r(t, A - B) then
			B = p(ad.Cache(), "Treat")
		end
	end
	const C = math.min(B, A)
	if C < 1 then
		aL(
			"level_stock",
			`Level Up Bees: cần {A} Treat, đang có {B}`
				.. if ac.quest_treats
					then " (chưa mua được)"
					else " (bật Purchase Treats To Level Up để tự mua)"
		)
		return false
	end
	aK(
		`Level Up Bees: cho ăn Treat x{C}/{A} lên Level {w} `
			.. `(quest "{u.Name}", ô {y.Col},{y.Row})`
	)
	if o(y, "Treat", C) then
		v.wait(0.25)
	end
	return true
end

const function t()
	
	
	for u, v in ipairs{
		"RollToLegendary",
		"RollToMythic",
		"RollToMutation",
		"RollToGifted",
		"RollToBeeType",
		"UntilBeeType",
	}do
		pcall(ad.Event.PlayerSettingsEvent, v, false)
	end
end

const function u(v, w)	
if p(v, "RoyalJelly") < 1 then
		aL("rj_stock", `Use Royal Jelly: hết Royal Jelly cho quest "{w.Name}"`)
		return false
	end
	const x = ac.quest_rj_bee_bl
	for y, z in ipairs(m(v)) do
		const A = z.Bee.Type
		if not aw[A] then
			continue
		end
		
		
		if aM(x, A) or aM(x, A .. "Bee") then
			continue
		end
		local B = false
		for C, D in ipairs(z.Bee.Traits or {}) do
			if D == "Gifted" then
				B = true
				break
			end
		end
		if B then
			continue
		end
		aK(
			`Use Royal Jelly: dùng 1 RJ lên {A} Bee ô {z.Col},{z.Row} (quest "{w.Name}")`
		)
		t()
		if o(z, "RoyalJelly", 1) then
			task.wait(0.25)
		end
		return true
	end
	aL(
		"rj_none",
		`Allowed Bees To RJ: không còn bee Common/Rare chưa gifted được phép RJ cho quest "{w.Name}"`
	)
	return false
end

const function v(w, x)
	if not ac.quest_enabled then
		return
	end
	if not ac.quest_feed_bees and not ac.quest_level_bees and not ac.quest_rj then
		return
	end
	const y = os.clock()
	if y - aA < 4 then
		return
	end
	aA = y
	
	for z, A in ipairs(x) do
		for B, C in ipairs(A.Tasks) do
			if C.Frac >= 1 then
				continue
			end
			const D = C.Info
			if
				ac.quest_feed_bees
				and D.Type == "Use Items"
				and D.Item ~= "RoyalJelly"
				and au[D.Item]
				and string.find(C.Desc, "Feed", 1, true)
			then
				if q(w, A, C) then
					return
				end
			elseif ac.quest_level_bees and D.Type == "Have Bees" and D.Level then
				if s(w, A, C) then
					return
				end
			elseif ac.quest_rj and D.Type == "Use Items" and D.Item == "RoyalJelly" then
				if u(w, A) then
					return
				end
			end
		end
	end
end




const function w()	
const x= {}
	const y = workspace:FindFirstChild"Planters"	
if not y then
		return x
	end
	for z, A in ipairs(y:GetChildren()) do
		if A.Name ~= "PlanterBulb" then
			continue
		end
		
		const B = A:FindFirstChild"Gui Attach"		
const C = A:FindFirstChild"GrowthPercent"		
if not B or not C then
			continue
		end
		const D = B:FindFirstChild"Planter Gui"		
const E = if D then D:FindFirstChild"Bar"else nil
		const F = if E then E:FindFirstChild"TextLabel"else nil
		const G = if F then (F ).Text else ""
		const H = string.match(G, "(.+)%s%(") or G
		if H == "" then
			continue
		end
		table.insert(x, {
			Name = H,
			Field = ag.Find((A ).Position),
			Percent = math.clamp((C ).Value, 0, 1),
			Pos = (A ).Position,
		})
	end
	return x
end

const function x(y, z)	
if not aJ then
		aJ = {}
		const A, B = pcall(
			ae,
			require(am.EggTypes).GetTypes,
			am.EggTypes
		)
		if A and type(B) == "table" then
			for C, D in pairs(B) do
				if type(D) == "table" and D.DisplayName then
					aJ[D.DisplayName] = C
				end
			end
		end
	end
	const A = aJ[z]
	if A and p(y, A) > 0 then
		return true
	end
	
	return p(y, (string.gsub(z, " ", ""))) > 0
		or p(y, z) > 0
end

const function y(z, A, B)	
const C= {}
	for D, E in ipairs(A) do
		C[E.Name] = true
	end
	if B then
		if
			aM(ac.quest_allowed_planters, B)
			and not C[B]
			and x(z, B)
		then
			return B
		end
		aL(
			"planter_specific_" .. B,
			`Allowed Planters: quest cần {B} nhưng chưa được phép/chưa sở hữu/đang trồng`
		)
		return nil
	end
	for D, E in ipairs(ar) do
		if
			aM(ac.quest_allowed_planters, E)
			and not C[E]
			and x(z, E)
		then
			return E
		end
	end
	return nil
end

const function z(A, B, C, D)	
const E = B .. "|" .. C
	const F = os.clock()
	if aH[E] and F < aH[E] then
		return false
	end
	const G = workspace.FlowerZones:FindFirstChild(C)
	if not G then
		return false
	end
	aK(`Plant Planters: trồng {B} ở {C} ({D})`)
	if not af.Move((G ).Position, C) then
		aK(`Plant Planters: không tới được {C}`)
		aH[E] = F + 60
		return true
	end
	ad.Event.PlayerActivesCommand({ Name = B } )
	const H = os.clock() + 3
	while os.clock() < H do
		for I, J in ipairs(w()) do
			if J.Name == B and J.Field == C then
				aK(`Plant Planters: đã trồng {B} ở {C}`)
				return true
			end
		end
		task.wait(0.25)
	end
	aK(`Plant Planters: trồng {B} ở {C} chưa thấy planter, chờ 60 giây mới thử lại`)
	aH[E] = os.clock() + 60
	return true
end

const function A(B)	
	
local C	
for D = 1, 6 do
		const E, F = pcall(debug.getupvalue, ad.LocalPlanters, D)
		if E and type(F) == "table" then
			for G, H in pairs(F) do
				if type(H) == "table" and H.IsMine and H.ActorID then
					const I, J = pcall(function()
						return require(am.PlanterTypes).Get(H.Type)
					end)
					if I and J and J.DisplayName == B.Name then
						C = H.ActorID
						break
					end
				end
			end
		end
		if C then
			break
		end
	end
	if not C then
		aL(
			"harvest_id_" .. B.Name,
			`Plant Planters: {B.Name} đã 100% nhưng không tìm thấy ActorID để thu hoạch`
		)
		return false
	end
	aK(`Plant Planters: thu hoạch {B.Name} ở {B.Field or "?"}`)
	if not af.Move(B.Pos, B.Name) then
		return true
	end
	ad.Event.PlanterModelCollect(C)
	task.wait(1)
	return true
end

const function B(C, D)
	if not ac.quest_enabled or not ac.quest_planters then
		return
	end
	const E = os.clock()
	if E - aB < 6 then
		return
	end
	aB = E
	

const F= {}
	for G, H in ipairs(D) do
		for I, J in ipairs(H.Tasks) do
			if J.Frac >= 1 then
				continue
			end
			const K = J.Info
			if K.Type == "Collect Tokens" and string.find(K.Tag or "", "Planter", 1, true) then
				table.insert(F, { Quest = H, Task = J, Kind = "Tokens" })
			elseif K.Type == "Collect Items" and K.Source == "Planter" then
				table.insert(F, { Quest = H, Task = J, Kind = "Items" })
			elseif K.Type == "Collect Nectar" and K.NectarType then
				table.insert(F, { Quest = H, Task = J, Kind = "Nectar" })
			end
		end
	end
	if #F == 0 then
		return
	end
	if not b(ac.quest_allowed_planters) then
		aL(
			"planter_none_allowed",
			"Allowed Planters: chưa chọn planter nào, không trồng cho quest planter"
		)
		return
	end

	const G = w()
	for H, I in ipairs(G) do
		if I.Percent >= 1 then
			if A(I) then
				return
			end
		end
	end
	if #G >= 3 then
		aL("planter_full", "Plant Planters: đã trồng đủ 3 planter, chờ thu hoạch")
		return
	end
	const H= {}
	for I, J in ipairs(G) do
		if J.Field then
			H[J.Field] = true
		end
	end

	for I, J in ipairs(F) do
		const K = J.Task.Info
		local L= {}
		local M		
if J.Kind == "Tokens" then
			const N = string.gsub(K.Tag or "", "Planter In ", "")
			if ag.FieldNames[N] then
				L = { N }
			else
				
				M = if table.find(ar, K.Tag) then K.Tag else nil
				L = ag.AllFields
			end
		elseif J.Kind == "Items" then
			L = at[K.Item] or ag.AllFields
		else
			L = as[K.NectarType] or ag.AllFields
		end
		for N, O in ipairs(L) do
			if not ag.FieldNames[O] or H[O] then
				continue
			end
			const P = y(C, G, M)
			if not P then
				aL(
					"planter_pick",
					`Allowed Planters: không có planter được phép + đang sở hữu cho quest "{J.Quest.Name}"`
				)
				return
			end
			if z(C, P, O, J.Quest.Name) then
				return
			end
		end
	end
end


const function C()
	if ac.robo_repair then
		return 
	end
	if an.Humanoid.Health <= 0 or ah.Dialog.Visible then
		return
	end
	const D = ad.Cache()
	if ac.quest_enabled and os.clock() - aD >= 2 then
		aD = os.clock()
		aE = f(D)
	end
	const E = if ac.quest_enabled then aE else {}
	g()
	h(D, E)
	l(D)
	v(D, E)
	B(D, E)
end

const function D()
	if ay then
		return
	end
	ay = true
	ab.OnChange("quest_bear_priority_open", function()
		ax = ax % #ap + 1
		const E = ap[ax]
		aK(
			`Configure Bear Priority: preset "{E.Name}" — thứ tự: {table.concat(E.Order, " > ")}`
				.. if ac.quest_bear_priority
					then ""
					else " (bật Prioritise Bears để áp dụng)"
		)
	end)
	ab.OnChange("quest_bear_priority", function(E)
		if E == true then
			aK(
				`Prioritise Bears: bật, preset "{ap[ax].Name}" `
					.. "(bấm Configure Bear Priority để đổi preset)"
			)
		else
			aK"Prioritise Bears: tắt, claim theo thứ tự dropdown"		
end
	end)
	ab.OnChange("quest_xmas_prio", function(E)
		aK(
			if E == true
				then "Prioritise Xmas Quests: bật, quest Xmas/Bee Bear làm trước"
				else "Prioritise Xmas Quests: tắt"
		)
	end)
	ab.OnChange("quest_goo_method", function(E)
		aK(`Goo Method: {tostring(E)}`)
	end)
	aK(
		`đã sẵn sàng (bear preset "{ap[ax].Name}", `
			.. "claim độc lập Auto Complete, còn lại cần Auto Complete + toggle NPC)"
	)
	task.spawn(function()
		while true do
			const E, F = pcall(C)
			if not E then
				aL("step_error", "lỗi vòng quest: " .. tostring(F), 30)
			end
			task.wait(1)
		end
	end)
end

return { Start = D, BearPresets = ap }
end a.cs=function()local ab=a.cache.cs if not ab then ab={c=aa()}a.cache.cs=ab end return ab.c end end do local function aa()























const ab = a.h()
const ac = ab.State
const ad = a.f()
const ae = a.g()
const af = a.bm()
const ag = a.i()
const ah = a.d()
const ai = a.bA()
const aj = a.a()
const ak = aj.LocalPlayer
const al = aj.HttpService
const am = aj.RunService












const an= {
	["Paper Planter"] = 1,
	["Ticket Planter"] = 2,
	["Sticker Planter"] = 3,
	["Festive Planter"] = 4,
	["Plastic Planter"] = 2,
	["Candy Planter"] = 4,
	["Red Clay Planter"] = 6,
	["Blue Clay Planter"] = 6,
	["Tacky Planter"] = 8,
	["Pesticide Planter"] = 10,
	["Hydroponic Planter"] = 12,
	["Heat-Treated Planter"] = 12,
	["Petal Planter"] = 14,
	["The Planter Of Plenty"] = 16,
}


const ao= {
	["Ticket Planter"] = true,
	["Sticker Planter"] = true,
	["Festive Planter"] = true,
}

const ap= {
	comforting = { "Pine Tree Forest", "Bamboo Field", "Dandelion Field" },
	invigorating = { "Pepper Patch", "Mountain Top Field", "Cactus Field", "Clover Field" },
	refreshing = { "Coconut Field", "Strawberry Field", "Blue Flower Field" },
	satisfying = { "Pumpkin Patch", "Pineapple Patch", "Sunflower Field" },
	motivating = { "Rose Field", "Spider Field", "Stump Field", "Mushroom Field" },
}
const aq = { "comforting", "motivating", "satisfying", "refreshing", "invigorating" }


const ar= {
	["Plastic Planter"] = { growth = {}, nectar = { satisfying = 1, comforting = 1, invigorating = 1, refreshing = 1, motivating = 1 } },
	["Ticket Planter"] = { growth = {}, nectar = { satisfying = 2, comforting = 2, invigorating = 2, refreshing = 2, motivating = 2 } },
	["Sticker Planter"] = { growth = {}, nectar = { satisfying = 2, comforting = 2, invigorating = 2, refreshing = 2, motivating = 2 } },
	["Festive Planter"] = { growth = {}, nectar = { satisfying = 3, comforting = 3, invigorating = 3, refreshing = 3, motivating = 3 } },
	["Candy Planter"] = {
		growth = { ["Coconut Field"] = 1.25, ["Strawberry Field"] = 1.25, ["Pineapple Patch"] = 1.25 },
		nectar = { motivating = 1.2 },
	},
	["Red Clay Planter"] = {
		growth = { ["Pepper Patch"] = 1.25, ["Rose Field"] = 1.25, ["Strawberry Field"] = 1.25, ["Mushroom Field"] = 1.25 },
		nectar = { invigorating = 1.2, satisfying = 1.2 },
	},
	["Blue Clay Planter"] = {
		growth = { ["Blue Flower Field"] = 1.25, ["Pine Tree Forest"] = 1.25, ["Stump Field"] = 1.25, ["Bamboo Field"] = 1.25 },
		nectar = { refreshing = 1.2, comforting = 1.2 },
	},
	["Tacky Planter"] = {
		growth = {
			["Sunflower Field"] = 1.25,
			["Mushroom Field"] = 1.25,
			["Dandelion Field"] = 1.25,
			["Clover Field"] = 1.25,
			["Blue Flower Field"] = 1.25,
		},
		nectar = { satisfying = 1.25, comforting = 1.25 },
	},
	["Pesticide Planter"] = {
		growth = { ["Strawberry Field"] = 1.3, ["Spider Field"] = 1.3, ["Bamboo Field"] = 1.3 },
		nectar = { motivating = 1.3, satisfying = 1.3 },
	},
	["Hydroponic Planter"] = {
		growth = { ["Blue Flower Field"] = 1.5, ["Pine Tree Forest"] = 1.5, ["Stump Field"] = 1.5, ["Bamboo Field"] = 1.5 },
		nectar = { refreshing = 1.4, comforting = 1.4 },
	},
	["Heat-Treated Planter"] = {
		growth = { ["Pepper Patch"] = 1.5, ["Rose Field"] = 1.5, ["Strawberry Field"] = 1.5, ["Mushroom Field"] = 1.5 },
		nectar = { invigorating = 1.4, motivating = 1.4 },
	},
	["Petal Planter"] = {
		growth = {
			["Sunflower Field"] = 1.5,
			["Dandelion Field"] = 1.5,
			["Spider Field"] = 1.5,
			["Pineapple Patch"] = 1.5,
			["Coconut Field"] = 1.5,
		},
		nectar = { satisfying = 1.5, comforting = 1.5 },
	},
	["The Planter Of Plenty"] = {
		growth = { ["Mountain Top Field"] = 1.5, ["Coconut Field"] = 1.5, ["Pepper Patch"] = 1.5, ["Stump Field"] = 1.5 },
		nectar = { satisfying = 1.5, comforting = 1.5, invigorating = 1.5, refreshing = 1.5, motivating = 1.5 },
	},
}


const as= {
	["Plastic Planter"] = { field = "Coconut Field", cooldown = 2628000 },
	["Candy Planter"] = { field = "Cactus Field", cooldown = 3110400 },
	["Red Clay Planter"] = { field = "Sunflower Field", cooldown = 2628000 },
	["Blue Clay Planter"] = { field = "Spider Field", cooldown = 2628000 },
	["Tacky Planter"] = { field = "Pumpkin Patch", cooldown = 2628000 },
	["Pesticide Planter"] = { field = "Strawberry Field", cooldown = 3110400 },
	["Heat-Treated Planter"] = { field = "Blue Flower Field", cooldown = 3110400 },
	["Hydroponic Planter"] = { field = "Mushroom Field", cooldown = 3110400 },
	["Petal Planter"] = { field = "Strawberry Field", cooldown = 2628000 },
}
const at= {
	["Plastic Planter"] = { field = "Rose Field", cooldown = 2628000 },
	["Candy Planter"] = { field = "Mountain Top Field", cooldown = 3110400 },
	["Red Clay Planter"] = { field = "Clover Field", cooldown = 2628000 },
	["Blue Clay Planter"] = { field = "Clover Field", cooldown = 2628000 },
	["Tacky Planter"] = { field = "Bamboo Field", cooldown = 2628000 },
	["Heat-Treated Planter"] = { field = "Coconut Field", cooldown = 3110400 },
	["Hydroponic Planter"] = { field = "Coconut Field", cooldown = 3110400 },
	["Petal Planter"] = { field = "Dandelion Field", cooldown = 2628000 },
}


const au= {
	["Paper Planter"] = "PaperPlanter",
	["Ticket Planter"] = "TicketPlanter",
	["Sticker Planter"] = "StickerPlanter",
	["Festive Planter"] = "FestivePlanter",
	["Plastic Planter"] = "PlasticPlanter",
	["Candy Planter"] = "CandyPlanter",
	["Red Clay Planter"] = "Red ClayPlanter",
	["Blue Clay Planter"] = "Blue ClayPlanter",
	["Tacky Planter"] = "TackyPlanter",
	["Pesticide Planter"] = "PesticidePlanter",
	["Heat-Treated Planter"] = "Heat-TreatedPlanter",
	["Hydroponic Planter"] = "HydroponicPlanter",
	["Petal Planter"] = "PetalPlanter",
	["The Planter Of Plenty"] = "PlentyPlanter",
}

const function av(aw)	
return (ac )[aw]
end

const function aw(...)
	print("[Planters]", ...)
end

const ax= {}
const function ay(az, ...)
	const aA = os.clock()
	if ax[az] and aA - ax[az] < 60 then
		return
	end
	ax[az] = aA
	aw(...)
end











const az= {
	swirled = {},
	caustic = {},
	manual_last = {},
	nectar_last = {},
}
const aA = `atlas/atlasplanters-{ak.Name}.json`
const aB = `atlasplanters-{ak.Name}.json`

const function aC()
	pcall(function()
		if not isfolder"atlas"then
			makefolder"atlas"		
end
		writefile(aA, al:JSONEncode(az))
	end)
end

const function aD()
	local aE	
pcall(function()
		if isfile(aA) then
			aE = readfile(aA)
		elseif isfile(aB) then
			aE = readfile(aB)
			aw("loaded legacy monthly timers from", aB)
		end
	end)
	if not aE then
		return
	end
	const aF, aG = pcall(function()
		return al:JSONDecode(aE )
	end)
	if not aF or type(aG) ~= "table" then
		aw("monthly timer file unreadable, starting fresh:", aA)
		return
	end
	
	for aH, aI in { "swirled", "caustic" } do
		if type(aG[aI]) == "table" then
			for aJ, aK in aG[aI] do
				if type(aK) == "number" then
					(az )[aI][aJ] = aK
				end
			end
		end
	end
	az.cycle_current = if type(aG.cycle_current) == "number" then aG.cycle_current else nil
	az.cycle_started = if type(aG.cycle_started) == "number" then aG.cycle_started else nil
	az.cycle_planted = aG.cycle_planted == true
	if type(aG.manual_last) == "table" then
		az.manual_last = aG.manual_last
	end
	if type(aG.nectar_last) == "table" then
		az.nectar_last = aG.nectar_last
	end
end

const function aE(aF)	
if type(aF) ~= "string" then
		return nil
	end
	if aF == "Plenty" then
		return "The Planter Of Plenty"
	end
	const aG = aF .. " Planter"
	return if an[aG] then aG else aF
end




const function aF()	
const aG= {}
	const aH, aI = pcall(function()
		return debug.getupvalue(ah.LocalPlanters, 1)
	end)
	if aH and type(aI) == "table" then
		for aJ, aK in aI do
			if type(aK) == "table" and aK.Active and not aK.Collected then
				const aL = aE(aK.Type)
				const aM = aK.Pos
				if aL and typeof(aM) == "Vector3" then
					local b = aK.Puffshroom == true
					const c = aK.BulbPart
					if not b and typeof(c) == "Instance" then
						const d = c:FindFirstChild"PuffshroomSpores"						
b = d ~= nil and (d ).Enabled == true
					end
					table.insert(aG, {
						name = aL,
						field = ag.Find(aM),
						pos = aM,
						growth = math.clamp(tonumber(aK.GrowthPercent) or 0, 0, 1),
						actor_id = aK.ActorID,
						smoking = b,
						field_deg = tonumber(aK.FieldDeg) or 0,
					})
				end
			end
		end
	end
	if #aG > 0 then
		return aG
	end
	const aJ = workspace:FindFirstChild"Planters"	
if aJ then
		for aK, aL in aJ:GetChildren() do
			if aL.Name == "PlanterBulb" and aL:IsA"BasePart"then
				const aM = aL:FindFirstChild"Gui Attach"				
const b = aL:FindFirstChild"GrowthPercent"				
if aM and b then
					const c = aM:FindFirstChild"Planter Gui"					
const d = if c then c:FindFirstChild"Bar"else nil
					const e = if d then d:FindFirstChild"TextLabel"else nil
					const f = if e then string.match((e ).Text, "(.+)%s%(") else nil
					if f then
						const g = aL:FindFirstChild"PuffshroomSpores"						
table.insert(aG, {
							name = f,
							field = ag.Find(aL.Position),
							pos = aL.Position,
							growth = math.clamp((b ).Value, 0, 1),
							actor_id = nil,
							smoking = g ~= nil and (g ).Enabled == true,
							field_deg = 0,
						})
					end
				end
			end
		end
	end
	return aG
end

const function aG(aH, aI)	
for aJ, aK in aH do
		if aK.name == aI then
			return aK
		end
	end
	return nil
end

const function aH(aI, aJ)	
for aK, aL in aI do
		if aL.field == aJ then
			return true
		end
	end
	return false
end

const function aI(aJ)	
if ag.FieldNames[aJ] then
		return true
	end
	
	
	
	if next(ag.FieldNames) == nil then
		return table.find(ag.AllFields, aJ) ~= nil
			or workspace:FindFirstChild"FlowerZones"~= nil
				and (workspace ).FlowerZones:FindFirstChild(aJ) ~= nil
	end
	return false
end

const function aJ(aK, aL)	
if aG(aL, aK) then
		return true 
	end
	const aM = au[aK]
	if not aM then
		return false
	end
	const b, c = pcall(function()
		return ah.Cache().Eggs
	end)
	return b and type(c) == "table" and (tonumber(c[aM]) or 0) > 0
end

const function aK(aL)	
const aM = string.upper(string.sub(aL, 1, 1)) .. string.sub(aL, 2) .. " Nectar"
	const b = ah.GetBuffTile(aM)
	if b then
		const c = tonumber(b.TimerStart)
		const d = tonumber(b.TimerDur)
		if c and d and d > 0 then
			return math.clamp((c + d - os.time()) / 3600, 0, 24)
		end
		
		const e, f = pcall(function()
			return b.Obj.BG.Bar.Size.Y.Scale
		end)
		if e and type(f) == "number" then
			return math.clamp(f * 24, 0, 24)
		end
	end
	return 0
end

const function aL(aM)	
if not aM then
		return nil
	end
	for b, c in aq do
		if table.find(ap[c], aM) then
			return c
		end
	end
	return nil
end


const function aM(b)	
const c = av"movement_method"	
if c == "Tween" then
		(ac ).movement_method = "Walk"
	end
	const d, e = pcall(b)
	if c == "Tween" then
		(ac ).movement_method = c
	end
	if not d then
		error(e, 0)
	end
	return e
end

const function b(c, d)
	const e = os.clock() + 5
	while os.clock() < e and ad.Humanoid.Health > 0 do
		const f = ad.Root.Position
		const g, h = c.X - f.X, c.Z - f.Z
		if g * g + h * h <= d * d then
			return
		end
		ad.Humanoid:Move(Vector3.new(g, 0, h).Unit, false)
		am.Heartbeat:Wait()
	end
end

const function c(d, e)	
return aM(function()
		if not af.Move(d, e) then
			
			if (ad.Root.Position - d).Magnitude > 25 then
				return false
			end
		end
		b(d, 5)
		return (ad.Root.Position - d).Magnitude <= 14
	end)
end



const function d(e)
	task.spawn(function()
		const f = os.clock() + e
		while os.clock() < f do
			const g = ak:FindFirstChild"PlayerGui"			
const h = if g then g:FindFirstChild"ScreenGui"else nil
			const i = if h and h:FindFirstChild"QuestionBox"				
then h:FindFirstChild"QuestionBox"				
elseif g then g:FindFirstChild("QuestionBox", true)
				else nil
			if i and (i ).Visible then
				const j = i:FindFirstChild"Box"				
const k = if j then j:FindFirstChild"TextBox"else nil
				const l = if k then (k ).Text else ""
				if string.find(string.lower(l), "harvest", 1, true)
					and string.find(string.lower(l), "planter", 1, true)
				then
					const m = if j then j:FindFirstChild"YesButton"else nil
					if m then
						aw("confirming early-harvest QuestionBox:", l)
						
						task.wait(0.3)
						const n = pcall(function()
							for n, o in getconnections((m ).MouseButton1Click) do
								if o.Function then
									o.Function()
								end
							end
						end)
						if not n then
							pcall(function()
								firesignal((m ).MouseButton1Click)
							end)
						end
						return
					end
				end
			end
			task.wait(0.1)
		end
	end)
end

const function e(f)	
if not av"planters_rewards_enabled"or not f.field then
		return nil
	end
	for g, h in { "swirled", "caustic" } do
		if not av(`planters_rewards_{h}`) then
			continue
		end
		const i = (if h == "swirled" then as else at)[f.name]
		if i and i.field == f.field then
			const j = (az )[h][f.name]
			if not j or os.time() - j >= i.cooldown then
				return h
			end
		end
	end
	return nil
end

const function f(g, h)	
aw(`harvesting {g.name} in {g.field or "?"} ({math.floor(g.growth * 100)}%, {h})`)
	if g.field then
		ag.Set(g.field, true)
	end
	if not c(g.pos, g.field or g.name) then
		ay("harvest-move-" .. g.name, "could not reach", g.name, "in", g.field)
		return false
	end
	local i = g.actor_id
	if i == nil then
		const j, k = pcall(function()
			return ah.LocalPlanters(ad.Root.Position)
		end)
		if j and type(k) == "table" then
			i = k.ActorID
		end
	end
	if i == nil then
		ay("harvest-id-" .. g.name, "no ActorID for", g.name, "- cannot harvest")
		return false
	end
	const j = e(g)
	for k = 1, 2 do
		if not aG(aF(), g.name) then
			break
		end
		d(3)
		const l, m = pcall(function()
			(ah.Event ).PlanterModelCollect(i)
		end)
		if not l then
			aw("PlanterModelCollect failed for", g.name, m)
			return false
		end
		const n = os.clock() + 2.5
		while os.clock() < n and aG(aF(), g.name) do
			task.wait(0.2)
		end
	end
	if aG(aF(), g.name) then
		ay("harvest-fail-" .. g.name, "failed to harvest", g.name, "(still planted)")
		return false
	end
	if j then
		(az )[j][g.name] = os.time()
		aC()
		aw(`monthly {j} reward harvested: {g.name} in {g.field}`)
	end
	
	if av"autofarm"then
		const k = ai.Farm
		const l = os.clock() + 6
		while os.clock() < l and av"autofarm"and ad.Humanoid.Health > 0 do
			if not k{ Loot = true }then
				break
			end
			am.Heartbeat:Wait()
		end
	else
		task.wait(1.5)
	end
	return true
end

const g= {}
const function h(i, j, k)	
const l = aF()
	if #l >= 3 then
		return false
	end
	if aG(l, i) then
		return false
	end
	if aH(l, j) then
		ay("plant-occupied-" .. j, j, "already has a planter, skipping", i)
		return false
	end
	if not aI(j) then
		ay("plant-field-" .. j, j, "not available yet (bee gate), skipping", i)
		return false
	end
	if not aJ(i, l) then
		ay("plant-owned-" .. i, "do not own", i, "- buy/craft it first")
		return false
	end
	if g[i] and os.clock() - g[i] < 30 then
		return false
	end
	aw(`planting {i} in {j} ({k})`)
	ag.Set(j, true)
	const m = workspace:FindFirstChild"FlowerZones"	
const n = if m then m:FindFirstChild(j) else nil
	const o = if n and n:IsA"BasePart"then n.Position else nil
	if not o or not c(o, j) then
		ay("plant-move-" .. j, "could not reach", j, "to plant", i)
		g[i] = os.clock()
		return false
	end
	const p, q = pcall(function()
		(ah.Event ).PlayerActivesCommand{ Name = i }	
end)
	if not p then
		aw("plant command failed for", i, q)
		g[i] = os.clock()
		return false
	end
	const r = os.clock() + 3
	while os.clock() < r do
		if aG(aF(), i) then
			aw(`planted {i} in {j}`)
			return true
		end
		task.wait(0.2)
	end
	ay("plant-fail-" .. i, "failed to plant", i, "in", j, "(no planter appeared)")
	g[i] = os.clock()
	return false
end

const function i(
	j,
	k,
	l,
	m,
	n,
	o
)	
if j.smoking and o and j.growth < 1 then
		return false
	end
	
	if e(j) and j.growth < 1 then
		return false
	end
	if j.growth >= 1 then
		return true
	end
	if ao[j.name] then
		return false
	end
	if not k and not m then
		return false
	end
	
	const p = k and j.growth * 100 >= l
	const q = an[j.name]
	const r = m and q ~= nil and j.growth * q >= n
	return p or r
end


const function j()	
if not av"planters_rewards_enabled"then
		return false
	end
	for k, l in aF() do
		const m = e(l)
		if m and l.growth >= 1 then
			if f(l, `monthly {m}`) then
				return true
			end
		end
	end
	return false
end

const function k()	
if not av"planters_rewards_enabled"then
		return false
	end
	for l, m in { "swirled", "caustic" } do
		if av(`planters_rewards_{m}`) then
			const n = av(`planters_rewards_{m}_p`)
			if type(n) == "table" then
				
				const o= {}
				for p, q in n do
					if q then
						table.insert(o, p)
					end
				end
				table.sort(o)
				for p, q in o do
					const r = (if m == "swirled" then as else at)[q]
					if r then
						const s = (az )[m][q]
						if s and os.time() - s < r.cooldown then
							ay(
								`reward-wait-{m}-{q}`,
								`monthly {m} {q}: cooldown, ~{math.ceil((r.cooldown - (os.time() - s)) / 86400)}d left`
							)
						elseif h(q, r.field, `monthly {m}`) then
							return true
						end
					end
				end
			else
				ay(`reward-none-{m}`, `Farm {m} Wax is on but no planters selected`)
			end
		end
	end
	return false
end

const function l()	
	
for m = 1, 3 do
		const n = `planters_manual_planter{m}_`
		if av(n .. "harvest") then
			const o = aG(aF(), av(n .. "planter"))
			if o then
				if not av(n .. "harvest_at_percentage") and not av(n .. "harvest_after_time") then
					ay(`manual-cond-{m}`, `Manual planter {m}: select a harvest condition (full only for now)`)
				end
				if i(
					o,
					av(n .. "harvest_at_percentage") == true,
					tonumber(av(n .. "harvest_at")) or 100,
					av(n .. "harvest_after_time") == true,
					tonumber(av(n .. "time_to_harvest")) or 4,
					av(n .. "ignore_smoking") == true
				) then
					if o.field then
						az.manual_last[tostring(m)] = o.field
						aC()
					end
					if f(o, `manual slot {m}`) then
						return true
					end
				end
			end
		end
	end
	
	for m = 1, 3 do
		const n = `planters_manual_planter{m}_`
		if av(n .. "plant") then
			const o = av(n .. "planter")
			if not aG(aF(), o) then
				const p= {}
				for q = 1, 4 do
					const r = av(n .. "field" .. q)
					if type(r) == "string" and r ~= "None" and not table.find(p, r) then
						table.insert(p, r)
					end
				end
				if #p == 0 then
					ay(`manual-field-{m}`, `Manual planter {m}: no field selected`)
				else
					const q = az.manual_last[tostring(m)]
					const r = if q then (table.find(p, q) or 0) else 0
					for s = 1, #p do
						const t = p[(r + s - 1) % #p + 1]
						if not aH(aF(), t) then
							if h(o, t, `manual slot {m}`) then
								return true
							end
							break 
						end
					end
				end
			end
		end
	end
	return false
end

const function m()	
const n = av"planters_nectar_allowed_planters"	
local o = false
	if type(n) == "table" then
		for p, q in n do
			if q then
				o = true
				break
			end
		end
	end
	if not o then
		ay("nectar-allowed", "Nectar method: select at least one Allowed Planter")
		return false
	end
	const p = av"planters_nectar_comforting"or av"planters_nectar_motivating"		
or av"planters_nectar_satisfying"or av"planters_nectar_refreshing"		
or av"planters_nectar_invigorating"	
if not p then
		ay("nectar-none", "Nectar method: enable at least one nectar type")
		return false
	end
	if not av"planters_nectar_harvest_atpercentage"and not av"planters_nectar_harvest_after_time"then
		ay("nectar-cond", "Nectar method: select a harvest condition (full only for now)")
	end
	
	for q, r in aF() do
		if i(
			r,
			av"planters_nectar_harvest_atpercentage"== true,
			tonumber(av"planters_nectar_harvest_at") or 100,
			av"planters_nectar_harvest_after_time"== true,
			tonumber(av"planters_nectar_time_to_harvest") or 2,
			av"planters_nectar_ignore_smoking"== true
		) then
			const s = aL(r.field)
			if s and r.field then
				az.nectar_last[s] = r.field
				aC()
			end
			if f(r, "nectar") then
				return true
			end
		end
	end
	
	if #aF() >= 3 then
		return false
	end
	
const q= {}
	const r = aF()
	for s, t in aq do
		if av(`planters_nectar_{t}`) then
			local u = 0
			for v, w in r do
				if w.field and table.find(ap[t], w.field) then
					u += 1
				end
			end
			const v = aK(t)
			const w = tonumber(av(`planters_nectar_{t}_min`)) or 16
			if v < 23.9 and (u == 0 or v < w) then
				table.insert(q, {
					key = t,
					hours = v,
					priority = tonumber(av(`planters_nectar_{t}_p`)) or 3,
					minimum = w,
				})
			end
		end
	end
	table.sort(q, function(s, t)
		const u, v = s.hours < s.minimum, t.hours < t.minimum
		if u ~= v then
			return u
		end
		if s.priority ~= t.priority then
			return s.priority < t.priority
		end
		if s.hours ~= t.hours then
			return s.hours < t.hours
		end
		return s.key < t.key
	end)
	const s = av"planters_nectar_fields_bl"	
for t, u in q do
		local v		
local w		
local x = -1		
for y, z in ap[u.key] do
			if aH(r, z) or not aI(z) then
				continue
			end
			if type(s) == "table" and s[z] then
				continue
			end
			if not av"planters_nectar_ignore_field_degradation"				
and az.nectar_last[u.key] == z
			then
				continue
			end
			for A in ar do
				if n[A] and not aG(r, A) and aJ(A, r) then
					const B = ar[A]
					const C = (B.nectar[u.key] or 0) + (B.growth[z] or 0)
					const D = A .. ":" .. z
					const E = if v and w then v .. ":" .. w else nil
					if C > x or (C == x and E and D < E) then
						x, v, w = C, A, z
					end
				end
			end
		end
		if v and w then
			aw(
				`nectar {u.key}: {string.format("%.1f", u.hours)}h left, minimum {u.minimum}h, priority {u.priority} -> {v} in {w}`
			)
			if h(v, w, `nectar {u.key}`) then
				return true
			end
		else
			ay(
				"nectar-noplant-" .. u.key,
				`nectar {u.key}: no allowed/owned planter or free field (check Allowed Planters/Fields, bee gates)`
			)
		end
	end
	return false
end

const function n(o)	
const p = {}
	for q = 1, 3 do
		const r = av(`planters_cycles_cycle{o}_planter{q}`)
		const s = av(`planters_cycles_cycle{o}_field{q}`)
		if type(r) == "string" and r ~= "None" and type(s) == "string" and s ~= "None" then
			table.insert(p, { name = r, field = s })
		end
	end
	return p
end

const function o(p)
	local q = p
	for r = 1, 5 do
		q = q % 5 + 1
		if #n(q) > 0 then
			break
		end
	end
	az.cycle_current = q
	az.cycle_started = os.time()
	az.cycle_planted = false
	aC()
	aw(`cycles: advancing to cycle {q}`)
end

const function p()	
local q = az.cycle_current
	if not q or q < 1 or q > 5 then
		q = 1
		az.cycle_current = 1
		az.cycle_started = os.time()
		az.cycle_planted = false
		aC()
		aw"cycles: starting at cycle 1"	
end
	const r = n(q)
	if #r == 0 then
		if q == 1 then
			ay("cycles-empty", "Cycles method: select at least one planter for cycle 1")
			return false
		end
		o(q)
		return true
	end
	const s = `planters_cycles_cycle{q}_`
	if not av(s .. "harvest_at_percentage") and not av(s .. "harvest_after_time") then
		ay(`cycles-cond-{q}`, `Cycle {q}: select a harvest condition (full only for now)`)
	end
	const t = az.cycle_started or os.time()
	const u = (os.time() - t) / 3600
	
	local v = 0
	for w, x in r do
		const y = aG(aF(), x.name)
		if y then
			v += 1
			az.cycle_planted = true
			const z = av(s .. "harvest_at_percentage") == true
			const A = av(s .. "harvest_after_time") == true
			const B = not z or y.growth * 100 >= (tonumber(av(s .. "harvest_at")) or 100)
			const C = not A or u >= (tonumber(av(s .. "time_to_harvest")) or 2)
			const D = y.smoking and av(s .. "ignore_smoking") and y.growth < 1
			const E = e(y) ~= nil and y.growth < 1
			if not D and not E
				and (y.growth >= 1
					or (not ao[y.name] and (z or A) and B and C))
			then
				if f(y, `cycle {q}`) then
					aC()
					return true
				end
			end
		end
	end
	
	for w, x in r do
		if not aG(aF(), x.name) and not aH(aF(), x.field) then
			if h(x.name, x.field, `cycle {q}`) then
				if not az.cycle_planted then
					az.cycle_started = os.time()
				end
				az.cycle_planted = true
				aC()
				return true
			end
		end
	end
	
	
	
	if v == 0 then
		if az.cycle_planted then
			o(q)
			return true
		elseif os.time() - t > 300 then
			ay(`cycles-stuck-{q}`, `Cycle {q}: nothing plantable for 5m, advancing`)
			o(q)
			return true
		end
	end
	return false
end

const function q()
	if not av"autofarm"or not av"planters_enabled"then
		return
	end
	const r = av"planters_method"	
local s	
if r == "Manual" and av"planters_manual_farm_field"then
		const t = aG(aF(), av"planters_manual_planter1_planter")
		s = if t then t.field else nil
	elseif r == "Nectar" and av"planters_nectar_farm_field"then
		local t = 99
		for u, v in aF() do
			const w = aL(v.field)
			if w and av(`planters_nectar_{w}`) then
				const x = tonumber(av(`planters_nectar_{w}_p`)) or 3
				if x < t then
					t, s = x, v.field
				end
			end
		end
	end
	if s and av"field"~= s then
		aw("farm in planter field:", s)
		ab.Set("field", s, true)
		ag.Set(s, true)
	end
end

local r = false
local s = 0

const function t()	
if r or not ad.Active or ad.Humanoid.Health <= 0 then
		return false
	end
	if not av"planters_enabled"and not av"planters_rewards_enabled"then
		return false
	end
	const u = os.clock()
	if u - s < 5 then
		return false
	end
	s = u
	r = true
	const v, w = pcall(function()		
		
		
if j() then
			return true
		end
		
		
		if k() then
			return true
		end
		if av"planters_enabled"then
			const v = av"planters_method"			
const w = if v == "Manual"
				then l()
				elseif v == "Nectar" then m()
				elseif v == "Cycles" then p()
				else false
			if w then
				return true
			end
		end
		q()
		return false
	end)
	r = false
	if not v then
		aw("error:", w)
		return false
	end
	return w == true
end

const function u()
	aw("Monthly Rewards:", if av"planters_rewards_enabled"then "on" else "off")
	for v, w in { "swirled", "caustic" } do
		const x = if w == "swirled" then as else at
		const y = av(`planters_rewards_{w}_p`)
		aw(` {w} wax:`, if av(`planters_rewards_{w}`) then "on" else "off")
		const z= {}
		for A in x do
			table.insert(z, A)
		end
		table.sort(z)
		for A, B in z do
			const C = x[B]
			const D = (az )[w][B]
			const E = if not D
				then "ready (no timer)"
				elseif os.time() - D >= C.cooldown then "ready"
				else `~{math.ceil((C.cooldown - (os.time() - D)) / 86400)}d left`
			const F = if type(y) == "table" and y[B] then "*" else " "
			aw(`  {F} {B} in {C.field}: {E}`)
		end
	end
	aw("timers file:", aA, "(deleting it resets monthly timers)")
end

local v = false
const function w()
	if v then
		return
	end
	v = true
	aD()
	
	
	ab.OnChange("planters_rewards_open", function()
		u()
	end)
	
	
	const x = (ae.Priorities.sprouts or 20) - 1
	ae.Add("planters", function()
		return not t()
	end, false, nil, x)
	ae.EnabledTasks.planters = true
	
	task.spawn(function()
		while true do
			task.wait(5)
			if not av"autofarm"then
				pcall(t)
			end
		end
	end)
	aw"loaded (Auto Planters / Monthly Rewards default off)"
end

return { Start = w }
end a.ct=function()local ab=a.cache.ct if not ab then ab={c=aa()}a.cache.ct=ab end return ab.c end end do local function aa()




























const ab = a.h()
const ac = ab.Values
const ad = a.f()
const ae = a.a()
const af = ae.LocalPlayer
const ag = ae.Lighting
const ah = a.d()
const ai = a.bm()
const aj = a.g()
const ak = a.x()
const al = a.bw()

const am = ae.ReplicatedStorage

local an = false
local ao = false
const ap= {}
const aq= {}

const function ar(...)
	print("[Toys]", ...)
end

const function as(at, au)
	ar(at, au)
	if ad.Notify then
		ad.Notify(at, au)
	end
end

const function at(au, ...)
	if aq[au] then
		return
	end
	aq[au] = true
	ar(...)
end

const function au(av)	
return ac[av]
end

const function av(aw)	
return ac[aw] == true
end

const function aw()	
const ax, ay = pcall(function()
		return ah.StatTools.CountBees()
	end)
	if ax and type(ay) == "number" and ay > 0 then
		ad.Bees = ay
		return ay
	end
	return ad.Bees or 0
end

const function ax()	
return af.CoreStats.Honey.Value
end

const function ay()	
return ah.Cache()
end

const function az(aA)	
const aB = ay().Eggs or {}
	return tonumber(aB[aA]) or 0
end


local aA
const function aB(aC)	
if not aA then
		aA = {}
		const aD, aE = pcall(function()
			return ah.SecureCall((am ).EggTypes.GetTypes, (am ).EggTypes)
		end)
		if aD and type(aE) == "table" then
			for aF, aG in pairs(aE) do
				if type(aG) == "table" and type(aG.DisplayName) == "string" then
					aA[aG.DisplayName] = aF
				end
			end
		end
	end
	const aD = aA[aC]
	if aD then
		return aD
	end
	return (string.gsub(aC, " ", ""))
end

const function aC(aD)	
const aE = ap[aD]
	return not aE or os.time() >= aE
end

const function aD(aE, aF)
	ap[aE] = os.time() + aF
end


const function aE(aF, aG)	
const aH = ac.movement_method
	ac.movement_method = "Walk"
	ad.Context.Cancelled = nil
	const aI, aJ = pcall(ai.Move, aF, aG)
	ac.movement_method = aH
	if not aI then
		ar("Move failed:", aG, aJ)
		return false
	end
	return aJ == true
end

const function aF(aG)	
const aH = workspace:FindFirstChild"Toys"	
const aI = if aH then aH:FindFirstChild(aG) else nil
	if not aI then
		return nil, nil
	end
	const aJ = aI:FindFirstChild"Platform"	
if aJ and aJ:IsA"BasePart"then
		return aI, aJ
	end
	return aI, nil
end


const aG= {
	{ "discover 3 mythic bee types", "meteor" },
	{ "discover 4 legendary bee types", "honeystorm" },
	{ "discover 5 bee types", "wealth_clock" },
	{ "discover 8 legendary bee types", "sprout_summoner" },
	{ "an empty plate", "beesmas_feast" },
	{ "the red bees are having trouble lighting the candles", "candles" },
	{ "this gingerbread house is far from complete", "gingerbread_house" },
	{ "this art is missing something", "onett_lid_art" },
	{ "this strange thing is looking a little rusty", "samovar" },
	{ "this mantle looks so barren without stockings on the hooks", "stockings" },
	{ "the snow machine is missing some integral parts", "snow_machine" },
	{ "this satellite dish isn't working", "gummy_beacon_activate" },
	{ "have 1 gifted bee", "dispenser_royaljelly" },
	{ "looks like you need a membership of some sort to play winter memory match", "memorymatch_winter" },
	{ "you need 100 snowflakes", "memorymatch_winter" },
	{ "earn 2 goo badges to use the glue dispenser", "dispenser_glue" },
}

const function aH(aI)	
const aJ = string.match(string.lower(aI), "%(([^)]+)%)")
	if not aJ then
		return nil
	end
	const aK, aL, aM = string.match(aJ, "(%d+):(%d+):(%d+)")
	if aK then
		return tonumber(aK) * 3600 + tonumber(aL) * 60 + tonumber(aM)
	end
	const b, c = string.match(aJ, "(%d+):(%d+)")
	if b then
		return tonumber(b) * 60 + tonumber(c)
	end
	const d = string.match(aJ, "(%d+)s")
	if d then
		return tonumber(d)
	end
	return nil
end



const function aI(aJ, aK)	
if not aC(aJ) then
		return "cooldown"
	end
	const aL, aM = aF(aJ)
	if not aL or not aM then
		aD(aJ, 600)
		return "missing"
	end

	const function b()		
const c, d, e = pcall(ah.Button, "Toys", true, af, aL)
		if not c or type(d) ~= "string" then
			return nil
		end
		if e ~= "Red" then
			return nil
		end
		const f = string.lower(d)
		if string.find(f, "a gummy siege is in progress", 1, true) then
			aD(aJ, 300)
			return "cooldown"
		end
		if string.find(f, "a meteor shower is in progress", 1, true) then
			aD(aJ, 180)
			return "cooldown"
		end
		if string.find(f, "you need pollen", 1, true) then
			aD(aJ, 30)
			return "cooldown"
		end
		for g, h in aG do
			if string.find(f, h[1], 1, true) then
				if av(h[2]) then
					ab.Set(h[2], false)
					as("Auto Toys", `{aJ} chưa mở khóa, đã tắt switch tương ứng`)
				end
				aD(aJ, 3600)
				return "locked"
			end
		end
		const g = aH(d)
		aD(aJ, g or 300)
		return "cooldown"
	end

	const c = b()
	if c then
		return c
	end

	ar("Doing", aJ)
	if not aE(aM.Position, aJ) then
		aD(aJ, 120)
		return "failed"
	end

	const d = b()
	if d then
		return d
	end

	ah.Button("Toys", nil, af, aL)
	task.wait(1)
	
	
	aD(aJ, 60)
	return "done"
end

const function aJ(aK, aL)
	if not av"autofarm"then
		return
	end
	if ac.field ~= aK then
		ar("Switching farm field to", aK, "(", aL, ")")
		ab.Set("field", aK)
	end
end


local aK
local aL = 0

const function aM()
	const b = af.PlayerGui:FindFirstChild"ScreenGui"	
const c = if b then b:FindFirstChild"Alerts"else nil
	if not c then
		return
	end
	c.ChildAdded:Connect(function(d)
		if not d:IsA"TextLabel"then
			return
		end
		task.defer(function()
			if not d.Parent then
				return
			end
			const e = d.Text
			if not string.find(e, "Sights set on", 1, true) then
				return
			end
			const f = workspace:FindFirstChild"FlowerZones"			
if not f then
				return
			end
			for g, h in f:GetChildren() do
				if string.find(e, h.Name, 1, true) then
					aK = h.Name
					aL = os.clock() + 62
					ar("Gummy Beacon sights set on", h.Name)
					break
				end
			end
		end)
	end)
end









const function b(c)	
for d, e in c do
		if not av(e.switch) then
			continue
		end
		if e.min_bees and aw() < e.min_bees then
			continue
		end
		if e.extra and not e.extra() then
			continue
		end
		if not aC(e.toy) then
			continue
		end
		const f = aI(e.toy, e.switch)
		if f == "done" then
			if e.after then
				e.after()
			end
			return true
		end
	end
	return false
end

const function c()	
const d= {
		{ switch = "dispenser_honey", toy = "Honey Dispenser" },
		{
			switch = "dispenser_antpass",
			toy = "Free Ant Pass Dispenser",
			min_bees = 20,
			extra = function()
				return az"AntPass"< 10
			end,
		},
		{
			switch = "dispenser_glue",
			toy = "Glue Dispenser",
			min_bees = 20,
			extra = function()
				return az"Gumdrops">= 1
			end,
		},
		{ switch = "dispenser_royaljelly", toy = "Free Royal Jelly Dispenser" },
		{ switch = "wealth_clock", toy = "Wealth Clock" },
		{ switch = "gingerbread_house", toy = "Gingerbread House" },
		{ switch = "stockings", toy = "Stockings" },
		{
			switch = "honeystorm",
			toy = "Honeystorm",
			after = function()
				aJ("Clover Field", "Honeystorm")
			end,
		},
		{
			switch = "snow_machine",
			toy = "Snow Machine",
			min_bees = 15,
			after = function()
				aJ("Blue Flower Field", "Snow Machine")
			end,
		},
		{ switch = "dispenser_blueberry", toy = "Blueberry Dispenser" },
		{ switch = "beesmas_feast", toy = "Beesmas Feast", min_bees = 15 },
		{ switch = "onett_lid_art", toy = "Onett's Lid Art", min_bees = 30 },
		{
			switch = "dispenser_robopass",
			toy = "Free Robo Pass Dispenser",
			min_bees = 30,
			extra = function()
				return az"RoboPass"< 10
			end,
		},
		{ switch = "dispenser_treat", toy = "Treat Dispenser", min_bees = 10 },
		{ switch = "samovar", toy = "Samovar", min_bees = 15 },
		{ switch = "candles", toy = "Honeyday Candles", min_bees = 15 },
		{ switch = "dispenser_strawberry", toy = "Strawberry Dispenser", min_bees = 15 },
		{ switch = "sprout_summoner", toy = "Sprout Summoner", min_bees = 15 },
		{
			switch = "dispenser_coconut",
			toy = "Coconut Dispenser",
			min_bees = 35,
			extra = function()
				
				return not ah.IsMobReady"CoconutCrab"			
end,
		},
		{ switch = "meteor", toy = "Mythic Meteor Shower", min_bees = 15 },
	}
	if b(d) then
		return true
	end

	
	
	if av"gummy_beacon"and aK and os.clock() < aL then
		const e = au"gummy_beacon_fields_bl"		
if not (type(e) == "table" and e[aK]) then
			aJ(aK, "Gummy Beacon")
		end
	end
	if av"gummy_beacon"and av"gummy_beacon_activate"and aC"Gummy Beacon"then
		if aI("Gummy Beacon", "gummy_beacon_activate") == "done" then
			return true
		end
	end
	return false
end

const function d()	
const e = ag.ClockTime >= 19 or ag.ClockTime <= 5
	const f= {
		{
			switch = "memorymatch_night",
			toy = "Night Memory Match",
			min_bees = 30,
			extra = function()
				return e and ax() > 5000000
			end,
		},
		{
			switch = "memorymatch_basic",
			toy = "Memory Match",
			min_bees = 10,
			extra = function()
				return ax() > 25000
			end,
		},
		{
			switch = "memorymatch_mega",
			toy = "Mega Memory Match",
			min_bees = 15,
			extra = function()
				return ax() > 500000
			end,
		},
		{ switch = "memorymatch_winter", toy = "Winter Memory Match", min_bees = 15 },
		{
			switch = "memorymatch_extreme",
			toy = "Extreme Memory Match",
			min_bees = 35,
			extra = function()
				return ax() > 25000000
			end,
		},
	}
	for g, h in f do
		if not av(h.switch) or not aC(h.toy) then
			continue
		end
		if h.min_bees and aw() < h.min_bees then
			continue
		end
		if h.extra and not h.extra() then
			continue
		end
		if aI(h.toy, h.switch) == "done" then
			task.wait(1)
			const i, j = pcall(ak)
			if not i then
				ar("Memory Match solver error:", j)
			end
			aD(h.toy, 300)
			return true
		end
	end
	return false
end



const e= {
	["rbxassetid://2908769047"] = "Dandelion Field",
	["rbxassetid://2908769405"] = "Sunflower Field",
	["rbxassetid://2908769124"] = "Mushroom Field",
	["rbxassetid://2908768973"] = "Clover Field",
	["rbxassetid://2908768899"] = "Blue Flower Field",
	["rbxassetid://2908768829"] = "Bamboo Field",
	["rbxassetid://2908769301"] = "Spider Field",
	["rbxassetid://2908769330"] = "Strawberry Field",
	["rbxassetid://2908769153"] = "Pineapple Patch",
	["rbxassetid://2908769372"] = "Stump Field",
	["rbxassetid://2908768937"] = "Cactus Field",
	["rbxassetid://2908769220"] = "Pumpkin Patch",
	["rbxassetid://2908769190"] = "Pine Tree Forest",
	["rbxassetid://2908818982"] = "Rose Field",
	["rbxassetid://2908769086"] = "Mountain Top Field",
	["rbxassetid://2908769010"] = "Coconut Field",
	["http://www.roblox.com/asset/?id=3835712489"] = "Pepper Patch",
}
const f= {
	["8137322789"] = "Comforting",
	["8137317537"] = "Motivating",
	["8137320184"] = "Satisfying",
	["8137318809"] = "Refreshing",
	["8137321630"] = "Invigorating",
}








const function g()	
const h= { fields = {}, winds = {}, nectar = {}, sticker_stacker = false }
	const i = af.PlayerGui:FindFirstChild"ScreenGui"	
if not i then
		return h
	end
	const j = {}
	for k, l in i:GetChildren() do
		if l.Name == "TileGrid" then
			table.insert(j, l)
		end
	end
	table.sort(j, function(k, l)
		return k.AbsolutePosition.Y < l.AbsolutePosition.Y
	end)
	const k = j[1]
	if not k then
		return h
	end
	for l, m in k:GetChildren() do
		const n = m:FindFirstChild"BG"		
if not n then
			continue
		end
		const o = n:FindFirstChild"Icon"		
const p = n:FindFirstChild"Bar"		
const q = n:FindFirstChild"Text"		
if not o or not p or not q then
			continue
		end
		const r = (o ).Image
		const s = string.match(r, "%d+")
		if s == "15943639398" then
			h.sticker_stacker = true
			continue
		end
		const t = if s then f[s] else nil
		if t then
			h.nectar[t] = (p ).Size.Y.Scale
			continue
		end
		const u = e[r]
		if not u then
			continue
		end
		const v = tonumber((string.gsub((q ).Text, "x", ""))) or 1
		const w = (p ).BackgroundColor3
		if w == Color3.fromRGB(255, 228, 81) then
			h.fields[u] = { amount = v, percent = (p ).Size.Y.Scale }
		elseif w == Color3.fromRGB(231, 248, 255) then
			h.winds[u] = v
		end
	end
	return h
end

const function h(i, j)	
const k = au(i)
	return type(k) == "table" and k[j] == true
end


const function i(j, k)	
local l	
local m = -1	
local n = 0
	local o = 0
	if av"boosters_enabled"then
		for p, q in j.fields do
			if q.amount < k or h("boosters_fields_bl", p) then
				continue
			end
			if p == "Coconut Field" and ah.IsMobReady"CoconutCrab"then
				continue
			end
			const r = q.amount + 10
			if r > m then
				l, m, n, o = p, r, q.amount, q.percent
			end
		end
	end
	if av"winds_farm"then
		for p, q in j.winds do
			if h("winds_fields_bl", p) then
				continue
			end
			if q > m then
				l, m, n, o = p, q, q, 0
			end
		end
	end
	return l, n, o
end

const function j(k)	
if az(aB(k)) <= 0 then
		return false
	end
	ar("Using", k)
	ah.Event.PlayerActivesCommand({ Name = k } )
	task.wait(0.5)
	return true
end

const function k()	
if not av"boosters_enabled"and not av"winds_farm"then
		return false
	end
	const l = g()
	const m = math.max(1, math.floor(tonumber(au"boosters_min") or 1))
	const n = math.max(1, math.floor(tonumber(au"boosters_wanted") or 1))
	const o, p, q = i(l, 1)

	if o and p >= m then
		aJ(o, "Field Boost/Wind")
	end

	if not av"boosters_enabled"then
		return false
	end
	const r = au"boosters_allowed"	
if type(r) ~= "table" or not next(r) then
		at("boosters_none", "Auto Boosters bật nhưng chưa chọn Allowed Boosters")
		return false
	end
	if p >= n then
		return false
	end

	
	for s, t in { "Blue Field Booster", "Field Booster", "Red Field Booster" } do
		if r[t] and aC(t) then
			if t == "Field Booster" and aw() < 25 then
				continue
			end
			if t == "Red Field Booster" and aw() < 15 then
				continue
			end
			const u = aI(t, "boosters_enabled")
			if u == "locked" then
				
				const v = table.clone(r)
				v[t] = nil
				ab.Set("boosters_allowed", v)
				as("Auto Boosters", `{t} chưa mở khóa, đã bỏ khỏi Allowed Boosters`)
			end
			if u == "done" then
				return true
			end
		end
	end

	
	
	if av"boosters_required"and p == 0 then
		return false
	end
	if p == 0 then
		return false
	end
	const s = tonumber(au"boosters_dice_time") or 90
	if q * 900 < s then
		return false
	end
	if not aC"booster_dice"then
		return false
	end
	const t = if n >= 4
		then { "Loaded Dice", "Field Dice", "Smooth Dice", "Glitter" }
		else { "Field Dice", "Smooth Dice", "Glitter", "Loaded Dice" }
	for u, v in t do
		if not r[v] then
			continue
		end
		if v == "Glitter" and ac.field ~= o then
			
			
			continue
		end
		if j(v) then
			aD("booster_dice", if v == "Glitter" then 900 else 120)
			return true
		end
	end
	return false
end

const function l()	
if not av"windshrine"or aw() < 35 or not aC"Wind Shrine"then
		return false
	end
	const m = ay().SystemTimes or {}
	const n = m.WindShrine
	if type(n) == "number" and workspace:GetServerTimeNow() - n < 3600 then
		aD("Wind Shrine", 3600 - (workspace:GetServerTimeNow() - n))
		return false
	end
	const o = au"windshrine_item"	
if type(o) ~= "string" or o == "" then
		at("shrine_item", "Wind Shrine: chưa nhập Item Name")
		aD("Wind Shrine", 300)
		return false
	end
	const p = az(aB(o))
	if p <= 0 then
		at("shrine_owned", "Wind Shrine: không có", o)
		aD("Wind Shrine", 300)
		return false
	end
	const q = math.clamp(math.floor(tonumber(au"windshrine_amount") or 1), 1, math.min(500, p))
	const r = workspace:FindFirstChild"NPCs"	
const s = if r then r:FindFirstChild"Wind Shrine"else nil
	const t = if s then s:FindFirstChild"Platform"else nil
	if not t or not t:IsA"BasePart"then
		aD("Wind Shrine", 300)
		return false
	end
	ar("Donating", q, o, "to Wind Shrine")
	if not aE(t.Position, "Wind Shrine") then
		aD("Wind Shrine", 120)
		return false
	end
	ah.Event.WindShrineDonation(aB(o), q)
	task.wait(0.5)
	ah.Event.WindShrineTrigger()
	task.wait(0.5)
	aD("Wind Shrine", 3600)
	return true
end

const function m(n)	
const o = au(n)
	if type(o) ~= "table" then
		return {}
	end
	const p = {}
	for q, r in pairs(o) do
		if r then
			p[q] = true
		end
	end
	return p
end

const function n()	
	
if av"stacker_discard"and aC"discard_stickers"then
		aD("discard_stickers", 120)
		const o = m"discard_stickers"		
if not next(o) then
			ab.Set("stacker_discard", false)
			as("Auto Discard Stickers", "Chưa chọn sticker để xóa (Configure Stickers)")
		else
			const p = ay().Stickers or {}
			local q = 0
			for r, s in { "Book", "Inbox" } do
				for t, u in ipairs(p[s] or {}) do
					if type(u) ~= "table" and type(u) ~= "userdata" then
						continue
					end
					const v = (u ).GetTypeName
					if type(v) ~= "function" then
						at("discard_shape", "Sticker entry không có GetTypeName, bỏ qua discard")
						continue
					end
					const w, x = pcall(ah.SecureCall, v, u)
					if
						w
						and type(x) == "string"
						and o[x]
						and not string.find(x, "Star Sign", 1, true)
						and not string.find(x, "Cub Skin", 1, true)
					then
						ar("Discarding sticker", x)
						ah.Event.StickerDiscard(u, false)
						q += 1
						task.wait(0.25)
					end
				end
			end
			if q > 0 then
				return true
			end
		end
	end

	
	if av"stacker"and aw() >= 15 and aC"Sticker Stack"then
		const o = g()
		if o.sticker_stacker then
			aD("Sticker Stack", 120)
		else
			const p = m"stacker_stickers"			
local q			
local r			
if next(p) then
				const s, t = pcall(function()
					return ah.SecureCall((am ).StickerStack.GetDonatableStickerFiles, ay())
				end)
				if s and type(t) == "table" then
					for u, v in t do
						const w = (v ).GetTypeName
						if type(w) ~= "function" then
							continue
						end
						const x, y = pcall(ah.SecureCall, w, v)
						if
							x
							and type(y) == "string"
							and p[y]
							and not string.find(y, "Star Sign", 1, true)
							and not string.find(y, "Cub Skin", 1, true)
						then
							q, r = v, y
							break
						end
					end
				end
			end
			if q then
local s, t =aF"Sticker Stack"				
if t and aE(t.Position, "Sticker Stack") then
					ar("Doing Sticker Stacker (" .. tostring(r) .. ")")
					ah.Event.StickerStackActivate(q)
					aD("Sticker Stack", 300)
					return true
				end
				aD("Sticker Stack", 120)
			elseif av"stacker_tickets"and az"Ticket">= 25 then
local s, t =aF"Sticker Stack"				
if t and aE(t.Position, "Sticker Stack") then
					ar"Doing Sticker Stacker (Tickets)"					
ah.Event.StickerStackActivate"Tickets"					
aD("Sticker Stack", 300)
					return true
				end
				aD("Sticker Stack", 120)
			elseif not next(p) and not av"stacker_tickets"then
				ab.Set("stacker", false)
				as("Auto Sticker Stacker", "Chưa chọn sticker và Use Tickets đang tắt")
			else
				aD("Sticker Stack", 300)
			end
		end
	end

	
	if av"printer"and aw() >= 25 and aC"Sticker Printer"then
		const o = ay().SystemTimes or {}
		const p = o.StickerPrinter
		if type(p) == "number" and workspace:GetServerTimeNow() - p < 3600 then
			aD("Sticker Printer", 3600 - (workspace:GetServerTimeNow() - p))
			return false
		end
		const q = m"printer_eggs"		
if not next(q) then
			ab.Set("printer", false)
			as("Auto Sticker Printer", "Chưa chọn Egg Types")
			return false
		end
		local r		
for s in q do
			if az(aB(s)) > 0 then
				r = s
				break
			end
		end
		if not r then
			aD("Sticker Printer", 300)
			return false
		end
local s, t =aF"Sticker Printer"		
if t and aE(t.Position, "Sticker Printer") then
			ar("Doing Sticker Printer (" .. r .. ")")
			ah.Event.StickerPrinterActivate(r)
			task.wait(3)
			aD("Sticker Printer", 3608)
			return true
		end
		aD("Sticker Printer", 120)
	end
	return false
end

const function o()	
if not av"condenser"or aw() < 35 or not aC"Nectar Condenser"then
		return false
	end
	const p = m"condenser_nectars"	
if not next(p) then
		ab.Set("condenser", false)
		as("Auto Nectar Condenser", "Chưa chọn nectar")
		return false
	end
	aD("Nectar Condenser", 60)
	const q = g()
	for r in p do
		const s = q.nectar[r]
		if s and s > 0.5 and az(r .. "Vial") < 10 then
local t, u =aF"Nectar Condenser"			
if not u then
				return false
			end
			ar("Condensing", r, "Nectar")
			if not aE(u.Position, "Nectar Condenser") then
				return false
			end
			ah.Event.NectarCondenser(r)
			task.wait(0.5)
			return true
		end
	end
	return false
end






const p = {
	"Supreme Star Amulet Generator",
	"Diamond Star Amulet Generator",
	"Gold Star Amulet Generator",
	"Silver Star Amulet Generator",
	"Bronze Star Amulet Generator",
}

const function q(r)
	if not r then
		return
	end
	if firesignal then
		pcall(firesignal, (r ).MouseButton1Click)
		return
	end
	for s, t in getconnections((r ).MouseButton1Click) do
		if t.Function then
			pcall(ah.SecureCall, t.Function, r)
		end
	end
end

const function r()	
for s, t in p do
		const u, v = aF(t)
		if not u or not v then
			continue
		end
		const w, x, y = pcall(ah.Button, "Toys", true, af, u)
		if w and y ~= "Red" then
			return t, u, v, if type(x) == "string" then x else nil
		end
	end
	return nil, nil, nil, nil
end

const function s()local
t, u, v, w =r()
	if not t or not w then
		return nil, t
	end
	local x	
for y in string.gmatch(w, "[%d,]+") do
		const z = tonumber((string.gsub(y, ",", "")))
		if z and z >= 1000000 and (not x or z > x) then
			x = z
		end
	end
	if not x then
		return nil, t
	end
	return math.floor(ax() / x), t
end

const function t()
	const v = ab.GetUpdateEvent"star_amulet_rolls"	
if not v then
		return
	end
	const w, x = s()
	if w then
		v(`Available Rolls: {w} ({x})`)
	else
		v"Available Rolls: ?"	
end
end

const function v()	
if not av"star_amulet"or not aC"Star Amulet"then
		return false
	end
	const w = af.PlayerGui:FindFirstChild"ScreenGui"	
const x = if w then w:FindFirstChild"RewardsPopUp"else nil
	if x and (x ).Visible then
		
		aD("Star Amulet", 60)
		return false
	end
	const y, z, A = r()
	if not y or not z or not A then
		as("Auto Star Amulet", "Không có generator nào mở khóa/đủ điều kiện")
		ab.Set("star_amulet", false)
		return false
	end
	ar("Rolling", y)
	if not aE(A.Position, y) then
		aD("Star Amulet", 120)
		return false
	end
	ah.Button("Toys", nil, af, z)

	
	const B = if w then w:FindFirstChild"QuestionBox"else nil
	const C = os.clock() + 6
	while os.clock() < C do
		if B and (B ).Visible then
			const D = B:FindFirstChild"Box"			
const E = if D
				then D:FindFirstChild(if av"star_amulet_double"then "YesButton" else "NoButton")
				else nil
			q(E)
			task.wait(0.5)
		end
		if x and (x ).Visible then
			break
		end
		task.wait(0.2)
	end

	ab.Set("star_amulet", false)
	if x and (x ).Visible then
		as(
			"Auto Star Amulet",
			"Đã roll 1 lần — kiểm tra popup và tự chọn giữ/bỏ (chưa có cấu hình mod để tự khớp)"
		)
	else
		as("Auto Star Amulet", "Đã bấm generator nhưng không thấy popup, đã tắt switch để tránh roll tiếp")
	end
	aD("Star Amulet", 60)
	t()
	return true
end



local w
local x = 0










const function y()	
const z= {}
	const A = ay().Honeycomb
	if type(A) ~= "table" then
		return z
	end
	for B, C in pairs(A) do
		const D = tonumber(string.match(tostring(B), "%d+"))
		if not D or type(C) ~= "table" then
			continue
		end
		for E, F in pairs(C) do
			const G = tonumber(string.match(tostring(E), "%d+"))
			if not G or type(F) ~= "table" or type(F.Type) ~= "string" then
				continue
			end
			
			
			
			local H = F.Type
			if string.sub(H, -3) == "Bee" and H ~= "Bee" then
				H = string.sub(H, 1, -4)
			end
			local I = F.Gifted == true
			if not I then
				const J = af:FindFirstChild"Honeycomb"				
const K = if J then (J ).Value else nil
				const L = if K then K:FindFirstChild"Cells"else nil
				const M = if L
					then L:FindFirstChild(`C{D},{G}`)
					else nil
				I = M ~= nil and M:FindFirstChild"GiftedCell"~= nil
			end
			table.insert(z, {
				x = D,
				y = G,
				type_name = H,
				level = tonumber(F.Lvl) or 1,
				bond = tonumber(F.Bond) or 0,
				gifted = I,
			})
		end
	end
	table.sort(z, function(B, C)
		if B.x ~= C.x then
			return B.x < C.x
		end
		return B.y < C.y
	end)
	return z
end

const function z()	
if not w then
		return nil
	end
	for A, B in y() do
		if B.x == w.x and B.y == w.y then
			return B
		end
	end
	return nil
end

const function A()
	const B = y()
	if #B == 0 then
		as("Hive", "Không đọc được tổ ong (Honeycomb trống)")
		return
	end
	x = x % #B + 1
	const C = B[x]
	w = { x = C.x, y = C.y }
	as(
		"Hive",
		`Đã chọn ô {C.x},{C.y}: {C.type_name} Lv{C.level}{if C.gifted then " (Gifted)" else ""} — bấm lại để chọn ô tiếp theo`
	)
end




const function B(C)
	ah.Event.PlayerSettingsEvent("RollToLegendary", false)
	ah.Event.PlayerSettingsEvent("RollToMythic", false)
	ah.Event.PlayerSettingsEvent("RollToGifted", false)
	ah.Event.PlayerSettingsEvent("RollToBeeType", false)
	ah.Event.PlayerSettingsEvent("RollToMutation", C)
end

const function C(D, E, F, G)	
if E <= 0 then
		return true
	end
	local H = E
	while H > 0 do
		const I = if F then H else math.min(G, H)
		ar("Buying", I, D)
		const J, K = pcall(function()
			return ah.Event.ItemPackageEvent("Purchase", {
				Category = "Eggs",
				Type = D,
				Amount = I,
			})
		end)
		if not J or K == false then
			ar("Purchase failed:", D, K)
			return false
		end
		H -= I
		task.wait(0.25)
	end
	return true
end

const function D()	
const E = af.SpawnPos.Value.Position
	if (ad.Root.Position - E).Magnitude <= 9 then
		return true
	end
	return aE(E, "Hive")
end

const function E(F, G, H)	
if not D() then
		return false
	end
local I, J, K =pcall(function()
		return ah.Event.ConstructHiveCellFromEgg(F.x, F.y, G, H, false)
	end)
	if not I or K == false then
		ar("Feed failed:", G, "at", F.x, F.y)
		return false
	end
	task.wait(0.3)
	return true
end

const function F(G)	
const H, I = pcall(function()
		const H = (am ).BeeTypes
		const I = ah.SecureCall(H.Get, H, G)
		return if type(I) == "table" then I.Rarity else nil
	end)
	return if H and type(I) == "string" then I else nil
end

const function G()	
	
if av"hive_gifted_basic"then
		const H = z()
		if not H then
			ab.Set("hive_gifted_basic", false)
			as("Auto Gifted Basic Bee", "Chưa chọn ô ong — bấm Select Position (Bee) trước")
			return false
		end
		if H.type_name == "Basic" and H.gifted then
			ab.Set("hive_gifted_basic", false)
			as("Auto Gifted Basic Bee", "Ô đã chọn đã là Gifted Basic Bee")
			return false
		end
		B(false)
		for I = 1, 20 do
			if not av"hive_gifted_basic"then
				break
			end
			const J = z()
			if not J or (J.type_name == "Basic" and J.gifted) then
				break
			end
			const K = if J.type_name == "Basic" then "RoyalJelly" else "Basic"
			if az(K) <= 0 then
				local L = false
				if K == "Basic" and av"hive_buy_eggs"then
					L = C(
						"Basic",
						math.floor(tonumber(au"hive_eggs_amount") or 10),
						av"hive_buy_all",
						1
					)
				elseif K == "RoyalJelly" and av"hive_buy_rj"then
					L = C(
						"RoyalJelly",
						math.floor(tonumber(au"hive_rj_amount") or 100),
						av"hive_buy_all",
						10
					)
				end
				if not L or az(K) <= 0 then
					ab.Set("hive_gifted_basic", false)
					as("Auto Gifted Basic Bee", `Hết {K} và không mua được, đã dừng`)
					break
				end
			end
			if not E(J, K, 1) then
				aD("hive_roll", 60)
				break
			end
		end
		return true
	end

	
	if av"hive_rj"then
		const H = m"hive_rj_bee_types"		
const I = m"hive_rj_rarity"		
if not next(H) and not next(I) then
			ab.Set("hive_rj", false)
			as("Auto Royal Jelly", "Chưa chọn Bee Types hoặc Stop On Bee Rarity")
			return false
		end
		const J = z()
		if not J then
			ab.Set("hive_rj", false)
			as("Auto Royal Jelly", "Chưa chọn ô ong — bấm Select Position (Bee) trước")
			return false
		end
		const function K(L)			
if av"hive_rj_stop_gifted"and L.gifted then
				return true
			end
			if H[L.type_name] then
				return true
			end
			const M = F(L.type_name)
			return M ~= nil and I["Any " .. M] == true
		end
		if K(J) then
			ab.Set("hive_rj", false)
			as("Auto Royal Jelly", `Ô đã chọn đã đạt điều kiện dừng ({J.type_name})`)
			return false
		end
		B(false)
		for L = 1, 20 do
			if not av"hive_rj"then
				break
			end
			const M = z()
			if not M or K(M) then
				ab.Set("hive_rj", false)
				as("Auto Royal Jelly", "Đã đạt điều kiện dừng")
				break
			end
			if az"RoyalJelly"<= 0 then
				local N = false
				if av"hive_buy_rj"then
					N = C(
						"RoyalJelly",
						math.floor(tonumber(au"hive_rj_amount") or 100),
						av"hive_buy_all",
						10
					)
				end
				if not N or az"RoyalJelly"<= 0 then
					ab.Set("hive_rj", false)
					as("Auto Royal Jelly", "Hết Royal Jelly và không mua được, đã dừng")
					break
				end
			end
			if not E(M, "RoyalJelly", 1) then
				aD("hive_roll", 60)
				break
			end
		end
		return true
	end
	return false
end

const H = {
	0, 10, 50, 250, 1000, 5000, 20000, 80000, 350000, 800000, 2000000, 4000000,
	8000000, 15000000, 30000000, 150000000, 600000000, 2500000000, 10000000000,
	25000000000, 500000000000, 5000000000000, 100000000000000, 1000000000000000, 1e16,
}

const function I(J)	
local K = 0
	local L	
local M = math.huge
	for N, O in y() do
		if O.level >= J then
			continue
		end
		const P = (H[J] or 0) - O.bond
		const Q = math.max(0, math.ceil(P / 10))
		K += Q
		if Q < M then
			L, M = O, Q
		end
	end
	return K, L, if L then M else 0
end

const function J(K)	
if K <= 0 then
		return 0
	end
	const L, M = pcall(function()
		return ah.SecureCall(
			(am ).ItemPackages.GetCost,
			{ Category = "Eggs", Type = "Treat", Amount = K },
			ay()
		)
	end)
	if not L or type(M) ~= "table" then
		return nil
	end
	local N = 0
	const O = if M[1] then M else { M }
	for P, Q in O do
		if type(Q) ~= "table" or Q.Category ~= "Honey" or type(Q.Amount) ~= "number" then
			return nil
		end
		N += Q.Amount
	end
	return N
end

const function K()
	const L = ab.GetUpdateEvent"hive_honey_needed"	
if not L then
		return
	end
	const M = math.clamp(math.floor(tonumber(au"hive_target_lvl") or 10), 2, #H)
	const N = I(M)
	const O = math.max(0, N - az"Treat")
	const P = J(O)
	if P then
		L(`Honey Needed: {al.FormatNum(P)} ({O} Treats, target Lv{M})`)
	else
		L(`Honey Needed: ? ({O} Treats, target Lv{M})`)
	end
end

const function L()	
if not av"hive_lvl_up"or not aC"hive_level"then
		return false
	end
	const M = math.clamp(math.floor(tonumber(au"hive_target_lvl") or 10), 2, #H)
	const N, O, P = I(M)
	if N <= 0 or not O then
		aD("hive_level", 300)
		at("hive_level_done", "Hive đã đạt target level", M)
		return false
	end
	if az"Treat"< P then
		if not av"hive_buy_treats"then
			aD("hive_level", 300)
			at("hive_level_treats", "Không đủ Treat để lên cấp, Auto Buy Treats đang tắt")
			return false
		end
		const Q = N - az"Treat"		
const R = J(Q)
		if R and R > ax() then
			aD("hive_level", 300)
			at("hive_level_honey", "Không đủ honey mua Treat:", al.FormatNum(R))
			return false
		end
		if not C("Treat", Q, av"hive_lvl_up_buy_all", 100) then
			aD("hive_level", 120)
			return false
		end
	end
	const Q = math.min(P, az"Treat")
	if Q <= 0 then
		aD("hive_level", 120)
		return false
	end
	ar("Feeding", Q, "Treats to", O.type_name, "at", O.x, O.y)
	if E(O, "Treat", Q) then
		K()
		return true
	end
	aD("hive_level", 60)
	return false
end



local M= {}

const function N(O)
	if not O then
		for P, Q in M do
			pcall(restorefunction, Q)
		end
		table.clear(M)
		return
	end
	if #M > 0 then
		return
	end
	const P, Q = pcall(function()
		const P = require((am ).Gui.BeequipMenus.BeequipRow)
		const Q = P.UpdateAppearance
		hookfunction(Q, newcclosure(function(R)
			Q(R)
			if R.Gui and R.Gui.Parent and R.File then
				R.Gui.TypeName.Text = R.File:GetTypeDef().DisplayName
					.. " [⭐"
					.. math.round(R.File.Q * 5 * 100) / 100
					.. "]"
			end
		end))
		table.insert(M, Q)

		const R = require((am ).Gui.BeequipMenus.BeequipInspector)
		const S = R.SetBeequipFile
		hookfunction(S, function(T, U)
			S(T, U)
			const V = T.GeneralInfoGuiBox.BoxQuality
			V.Text = " Potential: " .. math.round(U.Q * 5 * 100) / 100
			V.TextLabel.Text = ""
		end)
		table.insert(M, S)

		const T = require((am ).ItemPackages.Bundle)
		const U = T.Description
		hookfunction(U, newcclosure(function(V)
			const W = ah.SecureCall(
				(am ).ShopTools.CyclingShopTools.GetBundleInfo,
				V.Type
			)
			const X = U(V)
			if type(W) == "table" and W.Packs and W.Packs[1] then
				return (string.gsub(
					X,
					"Potential:[^\n]*",
					"Potential: " .. math.round(W.Packs[1].Quality * 5 * 100) / 100
				))
			end
			return X
		end))
		table.insert(M, U)
	end)
	if not P then
		as("Show Real Potential", "Không hook được: " .. tostring(Q))
		ab.Set("bq_real_pot", false)
	end
end

const O = {
	"honeystorm", "wealth_clock", "sprout_summoner", "meteor", "boosters_enabled",
	"beesmas_feast", "candles", "gingerbread_house", "onett_lid_art", "samovar",
	"stockings", "snow_machine", "gummy_beacon", "dispenser_blueberry",
	"dispenser_honey", "dispenser_strawberry", "dispenser_treat",
	"dispenser_coconut", "dispenser_antpass", "dispenser_robopass",
	"dispenser_royaljelly", "dispenser_glue", "memorymatch_basic",
	"memorymatch_mega", "memorymatch_night", "memorymatch_extreme",
	"memorymatch_winter", "windshrine", "winds_farm", "stacker",
	"stacker_discard", "printer", "condenser",
}

const function P()	
if an or ad.Humanoid.Health <= 0 then
		return false
	end
	an = true
	const Q, R = pcall(function()		
if v() then
			return true
		end
		if aC"hive_roll"and G() then
			return true
		end
		if L() then
			return true
		end
		if not av"toys_enabled"then
			for Q, R in O do
				if av(R) then
					at(
						"master_off",
						"Có switch Toys đang bật nhưng Auto Toys (master) đang tắt — bật Auto Toys để chạy"
					)
					break
				end
			end
			return false
		end
		if c() then
			return true
		end
		if d() then
			return true
		end
		if l() then
			return true
		end
		if n() then
			return true
		end
		if o() then
			return true
		end
		if k() then
			return true
		end
		return false
	end)
	an = false
	if not Q then
		ar("step error:", R)
		return false
	end
	return R == true
end

const function Q()
	if ao then
		return
	end
	ao = true
	aM()

	ab.OnChange("check_gingerbread_house", function()
		const R = aF"Gingerbread House"		
if not R then
			as("Gingerbread House", "Không thấy Gingerbread House (ngoài Beesmas?)")
			return
		end
		const S, T, U = pcall(ah.Button, "Toys", true, af, R)
		as("Gingerbread House", if S and type(T) == "string" then T else "Không đọc được trạng thái")
		ar("Gingerbread House:", T, U)
	end)

	ab.OnChange("windshrine_check_favour", function()
		const R = ay()
		const S = if type(R.WindShrine) == "table" then R.WindShrine.WindyFavor else nil
		as("Wind Shrine Favour", "Favour: " .. al.FormatNum(tonumber(S) or 0))
	end)

	ab.OnChange("star_amulet_refresh", function()
		t()
		const R, S = s()
		as(
			"Auto Star Amulet",
			if R
				then `Available Rolls: {R} ({S})`
				else "Không đọc được chi phí generator"
		)
	end)

	ab.OnChange("hive_bee_open", A)

	ab.OnChange("hive_refresh_honey", function()
		K()
		const R = math.clamp(math.floor(tonumber(au"hive_target_lvl") or 10), 2, #H)
		const S = I(R)
		const T = math.max(0, S - az"Treat")
		const U = J(T)
		as(
			"Hive",
			`Cần {T} Treats tới Lv{R}` .. (if U then ` (~{al.FormatNum(U)} honey)` else "")
		)
	end)

	ab.OnChange("bq_real_pot", function(R)
		N(R == true)
	end)
	if av"bq_real_pot"then
		N(true)
	end

	
	
	aj.Add("toys", function()
		const R = au"toys_int_wl"		
const S = type(R) == "table" and R.Toys == true
		if av"toys_interrupt"or S then
			P()
		end
		return true
	end)
	aj.EnabledTasks.toys = true

	
	task.spawn(function()
		local R = 0
		while true do
			task.wait(2)
			R += 1
			if R % 3 == 0 then
				pcall(t)
				pcall(K)
			end
			if not av"autofarm"then
				P()
			end
		end
	end)
	ar"loaded (mặc định tắt, bật Auto Toys + switch từng món)"
end

return { Start = Q }
end a.cu=function()local ab=a.cache.cu if not ab then ab={c=aa()}a.cache.cu=ab end return ab.c end end end



while not game:IsLoaded() do
	task.wait()
end

const aa = a.a()
const ab = aa.LocalPlayer

aa.WaitWhile(function()
	const ac = ab.PlayerGui:FindFirstChild"LoadingScreenGui"	
const ad = if ac then ac:FindFirstChild"LoadingMessage"else nil
	return not ad or ad:IsA"GuiObject"and ad.Visible
end, 10)


print"[T-Roblox Group Ver1.3] starting"


if type(_G.__troblox_flush_config) == "function" then
	pcall(_G.__troblox_flush_config)
end
_G.loading = nil
_G.loading = true

if not a.z()() then
	return
end


const ac = a.aB()
a.i().Load()

const ad = a.aN()
const ae = a.h()
ae.GenerateDefaults(ad)
ae.GenerateDefaults(a.az()
.Schemas)
a.U()
.LoadPlayerConfig(a.V()
.LoadConfig)
_G.__troblox_flush_config = function()
	return ae.SaveConfig(true)
end

const af = a.aO()
const ag = a.a3()(af)
ag:Load(ad)
ac(ag)
_G.loading = nil

const ah = a.bn()
ah()
a.bv()
a.cj()
a.bA().Start()
a.ck().Start()
a.cl().Start()
a.cm().Start()
a.cn().Start()
a.co().Start()
a.cp().Start()
a.cq().Start()
a.cr().Start()
a.cs().Start()
a.ct().Start()
a.cu().Start()
print"[T-Roblox Group Ver1.3] loaded"