From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: relax ld purity check for checkPhase
Date: Tue, 08 Sep 2020 14:48:47 +0000
Message-ID: <97453.rc484980261@nixpkgs.nixlore.dev>
In-Reply-To: <97453.patch.5e8e75a0c6ff@nixpkgs.nixlore.dev>
References: <97453@nixpkgs.nixlore.dev> <97453.patch.5e8e75a0c6ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97453#discussion_r484980261
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -117,11 +117,17 @@ stdenv.mkDerivation rec {
>  
>    checkPhase = ''
>      cd dmd
> -    make -j$NIX_BUILD_CORES -C test -f Makefile PIC=1 CC=$CXX DMD=${pathToDmd} BUILD=release SHELL=$SHELL
> +    NIX_ENFORCE_PURITY= \

is it possible to just to an `unset` or an `export`?
