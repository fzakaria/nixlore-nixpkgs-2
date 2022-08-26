From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lua-packages.nix: use makeScopeWithSplicing
Date: Fri, 26 Aug 2022 03:20:54 +0000
Message-ID: <187934.rc955615570@nixpkgs.nixlore.dev>
In-Reply-To: <187934.rc954793459@nixpkgs.nixlore.dev>
References: <187934@nixpkgs.nixlore.dev> <187934.rc954793459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187934#discussion_r955615570
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/openrussian-cli/default.nix b/pkgs/misc/openrussian-cli/default.nix
> @@ -37,8 +37,8 @@ stdenv.mkDerivation rec {
>      cp openrussian $out/bin
>  
>      wrapProgram $out/bin/openrussian \
> -      --prefix LUA_PATH ';' '${lua.pkgs.lib.genLuaPathAbsStr luaEnv}' \
> -      --prefix LUA_CPATH ';' '${lua.pkgs.lib.genLuaCPathAbsStr luaEnv}'
> +      --prefix LUA_PATH ';' '${lua.pkgs.luaLib.genLuaPathAbsStr luaEnv}' \
> +      --prefix LUA_CPATH ';' '${lua.pkgs.luaLib.genLuaCPathAbsStr luaEnv}'

`luaLib` isn't in the pkgs scope so it would have to be inherit (which I don't like)
