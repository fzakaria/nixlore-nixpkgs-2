From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_mixer: add "dev" output
Date: Tue, 20 Sep 2022 12:55:15 +0000
Message-ID: <191779.rc975325771@nixpkgs.nixlore.dev>
In-Reply-To: <191779.rc975133133@nixpkgs.nixlore.dev>
References: <191779@nixpkgs.nixlore.dev> <191779.rc975133133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191779#discussion_r975325771
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/eduke32/default.nix b/pkgs/games/eduke32/default.nix
> @@ -58,7 +58,7 @@ in stdenv.mkDerivation rec {
>      done
>    '';
>  
> -  NIX_CFLAGS_COMPILE = "-I${SDL2.dev}/include/SDL2 -I${SDL2_mixer}/include/SDL2";
> +  NIX_CFLAGS_COMPILE = "-I${SDL2.dev}/include/SDL2 -I${SDL2_mixer.dev}/include/SDL2";

Just to be sure - it's always recommended to go with `lib.getDev` instead of referencing dependency directly in such scenarios (`-I`)?

And perhaps same applies for libraries - `lib.getLib` & `-L`?
