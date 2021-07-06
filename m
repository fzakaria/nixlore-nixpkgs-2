From: "cburstedde" <cburstedde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Tue, 06 Jul 2021 05:52:52 +0000
Message-ID: <128856.rc664253935@nixpkgs.nixlore.dev>
In-Reply-To: <128856.rc662415034@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev> <128856.rc662415034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#discussion_r664253935
X-GitHub-Login: cburstedde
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

Just tested with blis 32, builds and checks ok on my home box.
