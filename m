From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luarocks: 3.8.0 -> 3.9.0
Date: Mon, 13 Jun 2022 09:14:27 +0000
Message-ID: <176375.rc895501602@nixpkgs.nixlore.dev>
In-Reply-To: <176375.rc891945103@nixpkgs.nixlore.dev>
References: <176375@nixpkgs.nixlore.dev> <176375.rc891945103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176375#discussion_r895501602
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -332,15 +332,23 @@ with prev;
> [...]
>  
> -      buildInputs = [ pkgs.libuv ];
> +      # to make sure we dont use bundled deps
> +      postUnpack = ''
> +        rm -rf deps/lua deps/libuv
> +      '';
> +
> +      buildInputs = [ pkgs.libuv final.lua ];

I get a
```
       > -- Could NOT find Lua (missing: LUA_LIBRARIES LUA_INCLUDE_DIR)
       > CMake Error at CMakeLists.txt:146 (message):
       >   Failed to find Lua headers.  Variable `LUA_INCLUDE_DIR' expected to be
       >   defined.
```
without it. I think it used to work because it was using the bundled lua or they changed something in their build: for instance I had to add    "-DLUA_BUILD_TYPE=System"  that didn't seem to exist before
