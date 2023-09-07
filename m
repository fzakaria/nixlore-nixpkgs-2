From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: migrate to CUDA redist from CUDA Toolkit
Date: Thu, 07 Sep 2023 18:54:55 +0000
Message-ID: <249259.c1710628126@nixpkgs.nixlore.dev>
In-Reply-To: <249259@nixpkgs.nixlore.dev>
References: <249259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249259#issuecomment-1710628126
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Re kineto: does `CUPTI_INCLUDE_DIR` not work?
> 
> https://github.com/pytorch/kineto/blob/6da7e1799e387d3ed3b003f013c05f377227042c/libkineto/CMakeLists.txt#L135-L137

It does not :(

The current PyTorch build extracts certain environment variables and passes those to its CMake build. That's not one of the variables it looks for, so nothing happens as a result of setting it because Kineto doesn't try to retrieve it from the environment.

Because we're not invoking Kineto's CMake directly, we can't pass variables to it. As such, it uses the default path, which is set here: https://github.com/pytorch/kineto/blob/6da7e1799e387d3ed3b003f013c05f377227042c/libkineto/CMakeLists.txt#L136. That's also why using `symlinkJoin` with NVCC and CUPTI works in this instance -- the default expects them to be in the same tree.

AFAICT, the only way to fix this would be to update the way PyTorch's CMake builds that dependency.

EDIT: I believe that would be this part: https://github.com/pytorch/pytorch/blob/774c8229795f5fc9f8cc1ea39011fa6468b638a3/cmake/Dependencies.cmake#L1907-L1919

EDIT 2: Success! Will be in latest update.

```console
torch> -- Using Kineto with CUPTI support
torch> -- Configuring Kineto dependency:
torch> --   KINETO_SOURCE_DIR = /build/source/third_party/kineto/libkineto
torch> --   KINETO_BUILD_TESTS = OFF
torch> --   KINETO_LIBRARY_TYPE = static
torch> --   CUDA_SOURCE_DIR = /nix/store/mr3zd7dhyxdwr9y9gf6l74fah1rkjkji-cuda_nvcc-11.8.89
torch> --   CUDA_INCLUDE_DIRS = /nix/store/fpj21gi5qx1x2q3l30krbgj91c5s17vq-cuda_cudart-11.8.89/include
torch> --   CUPTI_INCLUDE_DIR = /nix/store/f7bapg6c07i186k94iki59gr896wsxpb-cuda_cupti-11.8.87-dev/include
torch> --   CUDA_cupti_LIBRARY = /nix/store/31lxlw0m5by4zi5y9a8xydkgip0icqm6-cuda_cupti-11.8.87-lib/lib/libcupti.so
torch> -- Found CUPTI
torch> -- Found PythonInterp: /nix/store/vagb0sjv83ybi435i6iiv10hjrdghph9-python3-3.10.12/bin/python3.10 (found version "3.10.12") 
torch> INFO ROCM_SOURCE_DIR = 
torch> -- Kineto: FMT_SOURCE_DIR = /build/source/third_party/fmt
torch> -- Kineto: FMT_INCLUDE_DIR = /build/source/third_party/fmt/include
torch> INFO CUPTI_INCLUDE_DIR = /nix/store/f7bapg6c07i186k94iki59gr896wsxpb-cuda_cupti-11.8.87-dev/include
torch> INFO ROCTRACER_INCLUDE_DIR = /include/roctracer
torch> INFO DYNOLOG_INCLUDE_DIR = /build/source/third_party/kineto/libkineto/third_party/dynolog/
torch> INFO IPCFABRIC_INCLUDE_DIR = /build/source/third_party/kineto/libkineto/third_party/dynolog//dynolog/src/ipcfabric/
torch> -- Configured Kineto
```
