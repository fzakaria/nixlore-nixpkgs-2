From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: 0.5.5 -> 1.0.0, fix issues
Date: Wed, 16 Nov 2022 19:43:07 +0000
Message-ID: <199892.rc1024437222@nixpkgs.nixlore.dev>
In-Reply-To: <199892.patch.7fa3b71b3c6c@nixpkgs.nixlore.dev>
References: <199892@nixpkgs.nixlore.dev> <199892.patch.7fa3b71b3c6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199892#discussion_r1024437222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zfp/default.nix b/pkgs/tools/compression/zfp/default.nix
> @@ -25,27 +24,24 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  # compile CUDA code for all extant GPUs so the binary will work with any GPU
> +  # and driver combination. to be ultimately solved upstream:
> +  # https://github.com/LLNL/zfp/issues/178
> +  # NB: not in cmakeFlags due to https://github.com/NixOS/nixpkgs/issues/114044
> +  preConfigure = lib.optionalString enableCuda ''
> +    cmakeFlagsArray+=(
> +      "-DCMAKE_CUDA_FLAGS=-gencode=arch=compute_52,code=sm_52 -gencode=arch=compute_60,code=sm_60 -gencode=arch=compute_61,code=sm_61 -gencode=arch=compute_70,code=sm_70 -gencode=arch=compute_75,code=sm_75 -gencode=arch=compute_80,code=sm_80 -gencode=arch=compute_86,code=sm_86 -gencode=arch=compute_87,code=sm_87 -gencode=arch=compute_86,code=compute_86"

This should have been split into multiple lines
