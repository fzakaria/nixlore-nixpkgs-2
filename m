From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Thu, 01 Jul 2021 11:22:28 +0000
Message-ID: <128856.rc662203582@nixpkgs.nixlore.dev>
In-Reply-To: <128856.rc662196959@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev> <128856.rc662196959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#discussion_r662203582
X-GitHub-Login: wucke13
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

Very good catch!
