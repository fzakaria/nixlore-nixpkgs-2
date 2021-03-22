From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit: set cmake flag CUDA_HOST_COMPILER to gcc
Date: Mon, 22 Mar 2021 06:43:51 +0000
Message-ID: <109838.rc598457744@nixpkgs.nixlore.dev>
In-Reply-To: <109838.patch.fe42dee0300e@nixpkgs.nixlore.dev>
References: <109838@nixpkgs.nixlore.dev> <109838.patch.fe42dee0300e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109838#discussion_r598457744
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -147,6 +147,9 @@ stdenv.mkDerivation rec {
>      mkdir -p $out/nix-support
>      echo "cmakeFlags+=' -DCUDA_TOOLKIT_ROOT_DIR=$out'" >> $out/nix-support/setup-hook
>  
> +    # Force cmake to build with our gcc version for nvcc

```suggestion
    # Set the host compiler to be used by nvcc for CMake-based projects:
    # https://cmake.org/cmake/help/latest/module/FindCUDA.html#input-variables
```
