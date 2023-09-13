From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: migrate to CUDA redist from CUDA Toolkit
Date: Wed, 13 Sep 2023 04:19:05 +0000
Message-ID: <249259.rc1323937499@nixpkgs.nixlore.dev>
In-Reply-To: <249259.rc1323636035@nixpkgs.nixlore.dev>
References: <249259@nixpkgs.nixlore.dev> <249259.rc1323636035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249259#discussion_r1323937499
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -192,12 +188,17 @@ in buildPythonPackage rec {
> [...]
> +  # For more, see https://github.com/open-mpi/ompi/issues/7733#issuecomment-629806195.
>    preConfigure = lib.optionalString cudaSupport ''
>      export TORCH_CUDA_ARCH_LIST="${gpuTargetString}"
> -    export CC=${cudatoolkit.cc}/bin/gcc CXX=${cudatoolkit.cc}/bin/g++
> -  '' + lib.optionalString (cudaSupport && cudnn != null) ''
>      export CUDNN_INCLUDE_DIR=${cudnn.dev}/include
>      export CUDNN_LIB_DIR=${cudnn.lib}/lib
> +    # Exports for Kineto to find CUPTI

Fixed in latest
