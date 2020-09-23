From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] suitesparse: 5.7.2 -> 5.8.1
Date: Wed, 23 Sep 2020 07:39:10 +0000
Message-ID: <98485.rc493263334@nixpkgs.nixlore.dev>
In-Reply-To: <98485.rc493032207@nixpkgs.nixlore.dev>
References: <98485@nixpkgs.nixlore.dev> <98485.rc493032207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98485#discussion_r493263334
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
> @@ -41,8 +44,6 @@ stdenv.mkDerivation rec {
>      "INSTALL=${placeholder "out"}"
>      "INSTALL_INCLUDE=${placeholder "dev"}/include"
>      "JOBS=$(NIX_BUILD_CORES)"
> -    "BLAS=-lblas"
> -    "LAPACK=-llapack"
>      "MY_METIS_LIB=-lmetis"
>    ] ++ stdenv.lib.optionals blas.isILP64 [

The goal of the new alternatives mechanism is to be able to set a BLAS/LAPACK implementation system-wide. If we'd use `Accelerate` in specific derivations, then it would not be possible anymore to override them anymore with the same mechanism for those derivations. Being able to override BLAS/LAPACK is very useful, even on Darwin, because MKL generally beats them all (also OpenBLAS is incompatible with multithreaded applications).

I guess the BLAS/LAPACK provider for Darwin could be set to Accelerate. But I am not sure if this is currently possible, since the package should provide the right library names/symlinks. Also, I don't think Accelerate currently implements LAPACKE, so you'd need a library that implements the LAPACKE interface on top of Accelerate.
