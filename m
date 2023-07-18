From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.magick: init at 1.6.0
Date: Tue, 18 Jul 2023 08:51:27 +0000
Message-ID: <243687.rc1266455776@nixpkgs.nixlore.dev>
In-Reply-To: <243687.patch.6bee0ef57d4a@nixpkgs.nixlore.dev>
References: <243687@nixpkgs.nixlore.dev> <243687.patch.6bee0ef57d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243687#discussion_r1266455776
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -2416,6 +2416,37 @@ buildLuarocksPackage {
> [...]
> +  "fetchLFS": false,
> +  "fetchSubmodules": true,
> +  "deepClone": false,
> +  "leaveDotGit": false
> +}
> + '') ["date" "path"]) ;
> +
> +  disabled = (lua.luaversion != "5.1");

I've tested with `pkgs.lua5_1.withPackages(p: [ p.magick ]);` and ofc it required ffi
➜ result/bin/lua
Lua 5.1.5  Copyright (C) 1994-2012 Lua.org, PUC-Rio
(ins)> require 'magick'
...bd7j-lua-5.1.5-env/share/lua/5.1/magick/wand/lib.lua:1: module 'ffi' not found:
	no field package.preload['ffi']
	no file './share/lua/5.1/ffi.lua'
```

`pkgs.luajit.withPackages(p: [ p.magick ]);` worked so the disabled should check for luajit instead. This can be overriden in overrides.nix
