From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_mixer: add "dev" output
Date: Wed, 21 Sep 2022 01:28:17 +0000
Message-ID: <191779.rc975954077@nixpkgs.nixlore.dev>
In-Reply-To: <191779.patch.83b01dd4ecc3@nixpkgs.nixlore.dev>
References: <191779@nixpkgs.nixlore.dev> <191779.patch.83b01dd4ecc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191779#discussion_r975954077
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/eduke32/default.nix b/pkgs/games/eduke32/default.nix
> @@ -58,7 +58,7 @@ in stdenv.mkDerivation rec {
>      done
>    '';
>  
> -  NIX_CFLAGS_COMPILE = "-I${SDL2.dev}/include/SDL2 -I${SDL2_mixer}/include/SDL2";
> +  NIX_CFLAGS_COMPILE = "-I${SDL2.dev}/include/SDL2 -I${lib.getDev SDL2_mixer}/include/SDL2";

Maybe use lib.getDev for SDL2 too for consistency? Feels weird to have two ways of doing the same thing on the same line :)
