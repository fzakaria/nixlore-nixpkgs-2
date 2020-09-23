From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] suitesparse: 5.7.2 -> 5.8.1
Date: Wed, 23 Sep 2020 06:03:31 +0000
Message-ID: <98485.rc493217330@nixpkgs.nixlore.dev>
In-Reply-To: <98485.rc493032207@nixpkgs.nixlore.dev>
References: <98485@nixpkgs.nixlore.dev> <98485.rc493032207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98485#discussion_r493217330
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

I think that on Darwin it will try to link against `Accelerate` unless `BLAS`/`LAPACK` are set.

https://github.com/DrTimothyAldenDavis/SuiteSparse/blob/1869379f464f0f8dac471edb4e6d010b2b0e639d/SuiteSparse_config/SuiteSparse_config.mk#L368
