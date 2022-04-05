From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cudatoolkit: 10.2 -> 11.5
Date: Tue, 05 Apr 2022 16:28:57 +0000
Message-ID: <167250.rc843022940@nixpkgs.nixlore.dev>
In-Reply-To: <167250.patch.c007910a4402@nixpkgs.nixlore.dev>
References: <167250@nixpkgs.nixlore.dev> <167250.patch.c007910a4402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167250#discussion_r843022940
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opensubdiv/default.nix b/pkgs/development/libraries/opensubdiv/default.nix
> @@ -37,15 +41,18 @@ stdenv.mkDerivation rec {
>        "-DGLEW_INCLUDE_DIR=${glew.dev}/include"
>        "-DGLEW_LIBRARY=${glew.dev}/lib"
>      ] ++ lib.optionals cudaSupport [
> -      "-DOSD_CUDA_NVCC_FLAGS=--gpu-architecture=compute_30"
> +      "-DOSD_CUDA_NVCC_FLAGS=--gpu-architecture=${cudaArch}"
>        "-DCUDA_HOST_COMPILER=${cudatoolkit.cc}/bin/cc"
> +    ] ++ lib.optionals (!openclSupport) [
> +      "-DNO_OPENCL=1"

This appears to unbreak cuda-blender with less effort than https://github.com/NixOS/nixpkgs/pull/167259
