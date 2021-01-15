From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 22:00:05 +0000
Message-ID: <109461.rc558615216@nixpkgs.nixlore.dev>
In-Reply-To: <109461.rc558430605@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev> <109461.rc558430605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#discussion_r558615216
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

You can specify whatever variables you want with a custom `Makefile.conf`, but again, in this case the build is fine (I think the actual reason is because the `LDFLAGS` in yosys specifies `stdc++` anyway so the implicit inclusion it gets with the `g++/clang++` commands is matched, even if you only use `gcc/clang` to compile/link.)
