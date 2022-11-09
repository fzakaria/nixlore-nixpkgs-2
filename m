From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudaPackages_11_8: fix missing manifest
Date: Wed, 09 Nov 2022 20:01:05 +0000
Message-ID: <200426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200426
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A follow-up on https://github.com/NixOS/nixpkgs/pull/194705/
...fixes missing attributes, like `cudaPackages_11_8.libcublas`

P.S. I thought we had decided to update `cudaPackages` to `cudaPackages_11_8` in a separate commit, but it seems we didn't - in the end?

###### Description of changes

Before:
```console
❯ nix eval --impure --expr 'builtins.attrNames (import ./. { config.allowUnfree = true; }).cudaPackages_11_8'
[ "addBuildInputs" "autoAddOpenGLRunpathHook" "callPackage" "cuda-library-samples" "cuda-samples" "cudaMajorMinorVersion" "cudaMajorVersion" "cudaVersion" "cudatoolkit" "cudnn" "cudnn_8_6_0" "cutensor" "lib" "nccl" "newScope" "override" "overrideDerivation" "overrideSco
pe" "overrideScope'" "packages" "pkgs" "tensorrt" ]
```

Now:
```console
❯ nix eval --impure --expr 'builtins.attrNames (import ./. { config.allowUnfree = true; }).cudaPackages_11_8'
[ "addBuildInputs" "autoAddOpenGLRunpathHook" "callPackage" "cuda-library-samples" "cuda-samples" "cudaMajorMinorVersion" "cudaMajorVersion" "cudaVersion" "cuda_cccl" "cuda_compat" "cuda_cudart" "cuda_cuobjdump" "cuda_cupti" "cuda_cuxxfilt" "cuda_demo_suite" "cuda_documentation" "cuda_gdb" "cuda_memcheck" "cuda_nsight" "cuda_nvcc" "cuda_nvdisasm" "cuda_nvml_dev" "cuda_nvprof" "cuda_nvprune" "cuda_nvrtc" "cuda_nvtx" "cuda_nvvp" "cuda_profiler_api" "cuda_sanitizer_api" "cudatoolkit" "cudnn" "cudnn_8_6_0" "cutensor" "fabricmanager" "lib" "libcublas" "libcudla" "libcufft" "libcufile" "libcurand" "libcusolver" "libcusparse" "libnpp" "libnvidia_nscq" "libnvjpeg" "nccl" "newScope" "nsight_compute" "nsight_nvtx" "nsight_systems" "nsight_vse" "nvidia_driver" "nvidia_fs" "override" "overrideDerivation" "overrideScope" "overrideScope'" "packages" "pkgs" "tensorrt" "visual_studio_integration" ]
```


@NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/200426
base-commit: 550202ecdfc4ed721b7ec49267c16553e05103b0
