From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 16:54:30 +0000
Message-ID: <109461.rc558435896@nixpkgs.nixlore.dev>
In-Reply-To: <109461.rc558430605@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev> <109461.rc558430605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#discussion_r558435896
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/default.nix b/pkgs/development/compilers/yosys/default.nix
> @@ -43,23 +43,18 @@ stdenv.mkDerivation rec {
> [...]
> 
>    patchPhase = ''
>      patch -p1 < ${./plugin-search-dirs.patch}
>      substituteInPlace ./Makefile \
> -      --replace 'CXX = clang' "" \
> -      --replace 'LD = clang++' 'LD = $(CXX)' \
> -      --replace 'CXX = gcc' "" \
> -      --replace 'LD = gcc' 'LD = $(CXX)' \

The makefile was re-written at some point to make all of these changes obsolete; the Makefile now 1) attempts `clang` by default and 2) if that fails, falls back to `CONFIG := gcc`. Later on, iff `$(CONFIG) == gcc`, then `LD = gcc` (just grep `CONFIG` in the Makefile.)

So this all works out, as it should.
