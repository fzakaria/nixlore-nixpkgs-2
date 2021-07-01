From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Thu, 01 Jul 2021 11:11:08 +0000
Message-ID: <128856.rc662196959@nixpkgs.nixlore.dev>
In-Reply-To: <128856.patch.cf4b4bdbeafd@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev> <128856.patch.cf4b4bdbeafd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#discussion_r662196959
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
> @@ -9,7 +27,12 @@ stdenv.mkDerivation rec {
>      sha256 = "04vy3qyakikslc58qyv8c9qrwlivix3w6znc993i37cvfg99dch9";
>    };
>  
> -  nativeBuildInputs = [ blas gfortran gfortran.cc.lib lapack python ];
> +  nativeBuildInputs = [ python gfortran gfortran.cc.lib ];
> +  buildInputs = [ blas lapack ]
> +    ++ lib.optional mpiSupport mpi
> +    ++ lib.optional (mpiSupport && mpi == openmpi) openssh

```suggestion
    ++ lib.optional (mpiSupport && mpi.pname == "openmpi") openssh
```
Your version compares paths, which could potentially be different if `mpi` and `openmpi` are different variants of `openmpi` (e.g. due to an overlay).
