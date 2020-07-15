From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routino: enable on darwin
Date: Wed, 15 Jul 2020 10:19:05 +0000
Message-ID: <93085.rc454946667@nixpkgs.nixlore.dev>
In-Reply-To: <93085.rc454190656@nixpkgs.nixlore.dev>
References: <93085@nixpkgs.nixlore.dev> <93085.rc454190656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93085#discussion_r454946667
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/routino/default.nix b/pkgs/tools/misc/routino/default.nix
> @@ -9,19 +9,33 @@ stdenv.mkDerivation rec {
> [...]
> +
>    nativeBuildInputs = [ perl ];
>  
>    buildInputs = [ zlib bzip2 ];
>  
>    outputs = [ "out" "doc" ];
>  
> +  preConfigure = "LD=$CC";

1. `stdenv.cc.isClang` is more correct here.
2. Looking into original `routino-3.3.2/Makefile.conf`:
```makefile
# Compilation programs
CC=gcc
CXX=g++
LD=gcc

ifdef CLANG
  ifeq ($(CLANG),1)
    CC=clang
    CXX=clang++
    LD=clang
  endif
endif
```
So, I guess `LD=gcc` would be more align with upstream rather than `LD=ld`. What do you think?
