From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Wed, 29 Nov 2023 21:51:31 +0000
Message-ID: <259068.c1832757189@nixpkgs.nixlore.dev>
In-Reply-To: <259068@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#issuecomment-1832757189
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python311Packages.torchWithCuda` now fails with

```
-- Current compiler supports avx512f extension. Will build fbgemm.
-- Performing Test COMPILER_SUPPORTS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_SUPPORTS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_SUPPORTS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_SUPPORTS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_SUPPORTS_RDYNAMIC
-- Performing Test COMPILER_SUPPORTS_RDYNAMIC - Success
-- Found CUDA: /nix/store/p8058x6fpdlw7hy72qsqn41qhllqncgm-cuda_nvcc-11.8.89 (found version "11.8") 
-- The CUDA compiler identification is NVIDIA 11.8.89
-- Detecting CUDA compiler ABI info
-- Detecting CUDA compiler ABI info - done
-- Check for working CUDA compiler: /nix/store/p8058x6fpdlw7hy72qsqn41qhllqncgm-cuda_nvcc-11.8.89/bin/nvcc - skipped
-- Detecting CUDA compile features
-- Detecting CUDA compile features - done
-- Unable to find cuda_runtime.h in "/nix/store/p8058x6fpdlw7hy72qsqn41qhllqncgm-cuda_nvcc-11.8.89/include" for CUDAToolkit_INCLUDE_DIR.
-- Unable to find cublas_v2.h in either "/nix/store/s12rgwmsywzvd5ffcvzv6fnch3ir4p51-cuda_cccl-11.8.89-dev/include;/nix/store/fgcyghd5l1l5wrnlcq4cfilb9m2znqfj-cuda_cudart-11.8.89/include;/nix/store/nchsy9azjyqk6qw2qas3mb957nd0y2cw-cuda_cupti-11.8.87-dev/include;/nix/store/w55dv5zdri3qp3jfxi524k5pwc9718dj-cuda_nvcc-11.8.89-dev/include;/nix/store/vdx8fbws3dgl02rkx4mhl4j4jdjh938s-cuda_nvml_dev-11.8.86-dev/include;/nix/store/gbjb5bnkf8yka23chdynkx19g82bhja6-cuda_nvrtc-11.8.89-dev/include;/nix/store/pscnizjfb041sb70qyrc15n7mlw63i9j-cuda_nvtx-11.8.86-dev/include;/nix/store/zyly6hzsmipg4fb85wczzgrgwslpq70k-libcublas-11.11.3.6-dev/include;/nix/store/jjpb1f3l5gmpimwqsj6rf73azk6a66al-libcufft-10.9.0.58-dev/include;/nix/store/jprgrf4fj3zd8ll5nh9cc9nw2my77q8z-libcurand-10.3.0.86-dev/include;/nix/store/w598a3sx3cjpgfq0vhqcip1rjjzjnn66-libcusolver-11.4.1.48-dev/include;/nix/store/aa0v9v0k8mvm5nb4m5c1lhj118ygdx5c-libcusparse-11.7.5.86-dev/include;/nix/store/laycw9nykgih4np86pljkrkfjhh4kkiz-cuda_profiler_api-11.8.86-dev/include" or "/nix/math_libs/include"
-- Found CUDAToolkit: /nix/store/s12rgwmsywzvd5ffcvzv6fnch3ir4p51-cuda_cccl-11.8.89-dev/include;/nix/store/fgcyghd5l1l5wrnlcq4cfilb9m2znqfj-cuda_cudart-11.8.89/include;/nix/store/nchsy9azjyqk6qw2qas3mb957nd0y2cw-cuda_cupti-11.8.87-dev/include;/nix/store/w55dv5zdri3qp3jfxi524k5pwc9718dj-cuda_nvcc-11.8.89-dev/include;/nix/store/vdx8fbws3dgl02rkx4mhl4j4jdjh938s-cuda_nvml_dev-11.8.86-dev/include;/nix/store/gbjb5bnkf8yka23chdynkx19g82bhja6-cuda_nvrtc-11.8.89-dev/include;/nix/store/pscnizjfb041sb70qyrc15n7mlw63i9j-cuda_nvtx-11.8.86-dev/include;/nix/store/zyly6hzsmipg4fb85wczzgrgwslpq70k-libcublas-11.11.3.6-dev/include;/nix/store/jjpb1f3l5gmpimwqsj6rf73azk6a66al-libcufft-10.9.0.58-dev/include;/nix/store/jprgrf4fj3zd8ll5nh9cc9nw2my77q8z-libcurand-10.3.0.86-dev/include;/nix/store/w598a3sx3cjpgfq0vhqcip1rjjzjnn66-libcusolver-11.4.1.48-dev/include;/nix/store/aa0v9v0k8mvm5nb4m5c1lhj118ygdx5c-libcusparse-11.7.5.86-dev/include;/nix/store/laycw9nykgih4np86pljkrkfjhh4kkiz-cuda_profiler_api-11.8.86-dev/include (found version "11.8.89") 
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE  
-- CUDA_INCLUDE_DIRS is a substring of CUDAToolkit_INCLUDE_DIR. Setting CUDA_INCLUDE_DIRS to CUDAToolkit_INCLUDE_DIR.
CMake Error at cmake/public/cuda.cmake:77 (message):
  Failed to find nvToolsExt
Call Stack (most recent call first):
  cmake/Dependencies.cmake:44 (include)
  CMakeLists.txt:722 (include)


-- Configuring incomplete, errors occurred!
```
