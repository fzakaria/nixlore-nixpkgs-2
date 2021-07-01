From: "jedbrown" <jedbrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Thu, 01 Jul 2021 15:59:58 +0000
Message-ID: <128856.rc662415034@nixpkgs.nixlore.dev>
In-Reply-To: <128856.patch.cf4b4bdbeafd@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev> <128856.patch.cf4b4bdbeafd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#discussion_r662415034
X-GitHub-Login: jedbrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
> @@ -30,23 +53,35 @@ stdenv.mkDerivation rec {
> [...]
> +      ''}
> +      ${if withp4est then ''
> +        "--with-p4est=1"
> +        "--with-zlib-include=${zlib.dev}/include"
> +        "--with-zlib-lib=-L${zlib}/lib -lz"
> +      '' else ""}
>        "--with-blas-lib=[${blas}/lib/libblas.so,${gfortran.cc.lib}/lib/libgfortran.a]"
>        "--with-lapack-lib=[${lapack}/lib/liblapack.so,${gfortran.cc.lib}/lib/libgfortran.a]"

I know this predates the PR, but it seems odd to me since not all BLAS implementations depend on Fortran or are even called `libblas.so` (or would go with a statically linked Fortran). BLIS, for example, provides `libblis.{a,so}` purely in C (and is the fastest implementation on many platforms).
