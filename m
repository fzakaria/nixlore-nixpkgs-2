From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_mixer: add "dev" output
Date: Tue, 20 Sep 2022 18:59:33 +0000
Message-ID: <191779.rc975715100@nixpkgs.nixlore.dev>
In-Reply-To: <191779.rc975133133@nixpkgs.nixlore.dev>
References: <191779@nixpkgs.nixlore.dev> <191779.rc975133133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191779#discussion_r975715100
X-GitHub-Login: trofi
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

That's a good question. `lib.get*` are probably best to use when you are not sure of interface stability (like some libcs provide `.dev`, some don't). This example is arguably similar if we have to ever roll it back (if some packages can't survive `lib`/`out` split across different prefix). For some more established cases it's probably ok to use output directly.

I'll convert to `lib.getDev`.
