From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.lgi fails to find cairo
Date: Sun, 26 Sep 2021 22:33:06 +0000
Message-ID: <139159.c927383589@nixpkgs.nixlore.dev>
In-Reply-To: <139159@nixpkgs.nixlore.dev>
References: <139159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139159#issuecomment-927383589
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bumped the flake and tried nix run:
```
       at /nix/store/1y8fdj2a951by77n3vfpi6jyhmj2fvyg-source/pkgs/top-level/lua-packages.nix:56:22:

           55|   getLuaPath = drv: luaLib.getPath drv (luaLib.luaPathList lua.luaversion) ;
           56|   getLuaCPath = drv: luaLib.getPath drv (luaLib.luaCPathList lua.luaversion) ;
             |                      ^
 ```
 Indeed there is an error in nixpkgs but no package is using this function so the issue was not detected.
 
Regarding the flake, you should move cairo/gobject-introspection to buildInputs and `wrapLuaProgram` should automatically wrap the executable in $out/bin with the correct LUA_PATH / LUA_CPATH. but it is not used in nixpkgs so I am not sure how well that works :/  I have some local changes to lua I want to upstream, I can probably have a look at this later this week if you still can't make it work.
