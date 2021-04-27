From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: 2021.03 -> 2021.04
Date: Tue, 27 Apr 2021 05:23:14 +0000
Message-ID: <120816.c827320931@nixpkgs.nixlore.dev>
In-Reply-To: <120816@nixpkgs.nixlore.dev>
References: <120816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120816#issuecomment-827320931
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Crashed on my machine. It seems upstream introduced some new c library dependencies.
```shell
nix-review pr 120816
./results/koreader/bin/koreader
```
```
---------------------------------------------
                launching...
  _  _____  ____                _
 | |/ / _ \|  _ \ ___  __ _  __| | ___ _ __
 | ' / | | | |_) / _ \/ _` |/ _` |/ _ \ '__|
 | . \ |_| |  _ <  __/ (_| | (_| |  __/ |
 |_|\_\___/|_| \_\___|\__,_|\__,_|\___|_|

 It's a scroll... It's a codex... It's KOReader!

 [*] Current time: 04/27/21-13:20:18
 [*] Version: v2021.04

ffi.load: blitbuffer
ffi.load: SDL2
ffi.load: SDL2
04/27/21-13:20:18 INFO  platform thirdparty apps
-> Goldendict (goldendict), role: dict, available: true

Starting SDL in /nix/store/q70jl8py9bxvd8c7inkfjb1wscx7fppv-luajit-2.1.0-2020-12-28/bin/
SDL: no gamecontrollers connected
ffi.load: libs/liblodepng.so
04/27/21-13:20:19 INFO  initializing for device Linux
04/27/21-13:20:19 INFO  framebuffer resolution: {
    ["w"] = 600,
    ["h"] = 800,
}
ffi.load: libs/libmupdf.so
ffi.load: libs/libwrap-mupdf.so
04/27/21-13:20:19 INFO  Performing one-time migration for 20191129
04/27/21-13:20:19 INFO  Performing one-time migration for 20200421
ffi.load: libs/libfreetype.so.6
ffi.load: libs/libharfbuzz.so.0
/nix/store/q70jl8py9bxvd8c7inkfjb1wscx7fppv-luajit-2.1.0-2020-12-28/bin/luajit: frontend/persist.lua:2: module 'string.buffer' not found:
	no field package.preload['string.buffer']
	no file 'common/string/buffer.lua'
	no file 'rocks/share/lua/5.1/string/buffer.lua'
	no file 'frontend/string/buffer.lua'
	no file './string/buffer.lua'
	no file '/nix/store/q70jl8py9bxvd8c7inkfjb1wscx7fppv-luajit-2.1.0-2020-12-28/share/luajit-2.1.0-beta3/string/buffer.lua'
	no file '/usr/local/share/lua/5.1/string/buffer.lua'
	no file '/usr/local/share/lua/5.1/string/buffer/init.lua'
	no file '/nix/store/q70jl8py9bxvd8c7inkfjb1wscx7fppv-luajit-2.1.0-2020-12-28/share/lua/5.1/string/buffer.lua'
	no file '/nix/store/q70jl8py9bxvd8c7inkfjb1wscx7fppv-luajit-2.1.0-2020-12-28/share/lua/5.1/string/buffer/init.lua'
	no file 'common/string/buffer.so'
	no file 'common/string/buffer.dll'
	no file '/usr/lib/lua/string/buffer.so'
	no file 'rocks/lib/lua/5.1/string/buffer.so'
	no file './string/buffer.so'
	no file '/usr/local/lib/lua/5.1/string/buffer.so'
	no file '/nix/store/q70jl8py9bxvd8c7inkfjb1wscx7fppv-luajit-2.1.0-2020-12-28/lib/lua/5.1/string/buffer.so'
	no file '/usr/local/lib/lua/5.1/loadall.so'
	no file 'common/string.so'
	no file 'common/string.dll'
	no file '/usr/lib/lua/string.so'
	no file 'rocks/lib/lua/5.1/string.so'
	no file './string.so'
	no file '/usr/local/lib/lua/5.1/string.so'
	no file '/nix/store/q70jl8py9bxvd8c7inkfjb1wscx7fppv-luajit-2.1.0-2020-12-28/lib/lua/5.1/string.so'
	no file '/usr/local/lib/lua/5.1/loadall.so'
stack traceback:
	[C]: in function 'require'
	frontend/persist.lua:2: in main chunk
	[C]: in function 'require'
	frontend/fontlist.lua:5: in main chunk
	[C]: in function 'require'
	frontend/ui/font.lua:5: in main chunk
	[C]: in function 'require'
	frontend/ui/widget/infomessage.lua:28: in main chunk
	[C]: in function 'require'
	frontend/apps/reader/modules/readertypography.lua:4: in main chunk
	[C]: in function 'require'
	frontend/ui/data/onetime_migration.lua:35: in main chunk
	[C]: in function 'require'
	./reader.lua:180: in main chunk
	[C]: at 0x004062c0
```
