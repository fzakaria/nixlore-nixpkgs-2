From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Thu, 12 Oct 2023 20:37:07 +0000
Message-ID: <259068.rc1357390836@nixpkgs.nixlore.dev>
In-Reply-To: <259068.rc1357277736@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.rc1357277736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1357390836
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -307,6 +308,7 @@ in buildPythonPackage rec {
>        cuda_nvrtc.lib
>        cuda_nvtx.dev
>        cuda_nvtx.lib # -llibNVToolsExt
> +      cudatoolkit

Ok I see. However, the build fails as following:
```
-- Found CUDA: /nix/store/6v23vkbm2c9c3hihzlj3d2jkgsxrl8rm-cuda_nvcc-11.8.89 (found version "11.8")
-- The CUDA compiler identification is NVIDIA 11.8.89
-- Detecting CUDA compiler ABI info
-- Detecting CUDA compiler ABI info - done
-- Check for working CUDA compiler: /nix/store/6v23vkbm2c9c3hihzlj3d2jkgsxrl8rm-cuda_nvcc-11.8.89/bin/nvcc - skipped
-- Detecting CUDA compile features
-- Detecting CUDA compile features - done
-- Unable to find cuda_runtime.h in "/nix/store/6v23vkbm2c9c3hihzlj3d2jkgsxrl8rm-cuda_nvcc-11.8.89/include" for CUDAToolkit_INCLUDE_DIR.
-- Unable to find cublas_v2.h in either "" or "/nix/math_libs/include"
CMake Error at /nix/store/yi235g10sp8jx939zpfli0s74154ph3v-cmake-3.26.4/share/cmake-3.26/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find CUDAToolkit (missing: CUDAToolkit_INCLUDE_DIR) (found
  version "11.8.89")
Call Stack (most recent call first):
  /nix/store/yi235g10sp8jx939zpfli0s74154ph3v-cmake-3.26.4/share/cmake-3.26/Modules/FindPackageHandleStandardArgs.cmake:600 (_FPHSA_FAILURE_MESSAGE)
  cmake/Modules/FindCUDAToolkit.cmake:837 (find_package_handle_standard_args)
  cmake/public/cuda.cmake:59 (find_package)
  cmake/Dependencies.cmake:44 (include)
  CMakeLists.txt:722 (include)
```

It is not clear which specific library is missing...
