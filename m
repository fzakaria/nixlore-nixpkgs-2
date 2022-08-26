From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lua-packages.nix: use makeScopeWithSplicing
Date: Fri, 26 Aug 2022 18:09:17 +0000
Message-ID: <187934.rc956297437@nixpkgs.nixlore.dev>
In-Reply-To: <187934.rc952016404@nixpkgs.nixlore.dev>
References: <187934@nixpkgs.nixlore.dev> <187934.rc952016404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187934#discussion_r956297437
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
> @@ -43,12 +52,15 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ lua curl which ];
> +  buildInputs = [ curl which ];
>  
>    postInstall = ''
>      sed -e "1s@.*@#! ${lua}/bin/lua$LUA_SUFFIX@" -i "$out"/bin/*
> +
> +    substituteInPlace $out/etc/luarocks/* \
> +      --replace '${buildPackages.lua}' '${lua}'

fixed by using `lua.luaOnBuild`
