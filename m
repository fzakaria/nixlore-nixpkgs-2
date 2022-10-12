From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minetest: fix build on darwin
Date: Wed, 12 Oct 2022 06:40:14 +0000
Message-ID: <195486.rc993052550@nixpkgs.nixlore.dev>
In-Reply-To: <195486.patch.1ae824346234@nixpkgs.nixlore.dev>
References: <195486@nixpkgs.nixlore.dev> <195486.patch.1ae824346234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195486#discussion_r993052550
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minetest/default.nix b/pkgs/games/minetest/default.nix
> @@ -105,9 +105,11 @@ let
> [...]
>      postPatch = ''
>        substituteInPlace src/filesys.cpp --replace "/bin/rm" "${coreutils}/bin/rm"
> +    '' + lib.optionalString stdenv.isDarwin ''
> +      sed -i '/pagezero_size/d;/fixup_bundle/d' src/CMakeLists.txt
>      '';
>  
> -    postInstall = ''
> +    postInstall = lib.optionalString stdenv.isLinux ''

Shouldn't this be `!stdenv.isDarwin`? It's effectively the same, but the postInstall is not there because of linux, but because there isn't a darwin bundle
