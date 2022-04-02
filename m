From: "freemagma" <freemagma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fix `pytorchWithCuda`, fix `cupy`, upgrade `cudnn`
Date: Sat, 02 Apr 2022 02:29:34 +0000
Message-ID: <166784.c1086502253@nixpkgs.nixlore.dev>
In-Reply-To: <166784@nixpkgs.nixlore.dev>
References: <166784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166784#issuecomment-1086502253
X-GitHub-Login: freemagma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if I'm doing something wrong or if this is an issue with the PR, but when I try to build pytorch with CUDA 11 on this PR I still get the error with "EmbeddingBag.cu."

```nix
{
  description = "my project description";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/2a0acdbe9f36e3dbf4e4cbcf867f2c1e990f781f";
  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      with (import nixpkgs {
        config = {
          allowUnfree = true;
          cudaSupport = true;
          overlays = [
            (final: super: {
              cudatoolkit = super.cudatoolkit_11;
              cudnn = super.cudnn_8_3_cudatoolkit_11;
            })
          ];
        };
        inherit system;
      }); {
        devShell =
          let
            python = python39.override
              {
                packageOverrides = self: super: {
                  pytorch = super.pytorch.override {
                    cudatoolkit = pkgs.cudatoolkit_11;
                    cudnn = pkgs.cudnn_8_3_cudatoolkit_11;
                    magma = pkgs.magma.override { cudatoolkit = pkgs.cudatoolkit_11; };
                    nccl = pkgs.nccl.override { cudatoolkit = pkgs.cudatoolkit_11; };
                  };
                };
              };
          in
          mkShell rec {
            buildInputs = with python.pkgs; [
              pytorch
            ];
          };
      });
}
```

```
$ nix develop
...
error: builder for '/nix/store/wmf91pja41azq6mbnpfh55lvbsbscy8p-python3.9-pytorch-1.10.2.drv' failed with exit code 1;
       last 10 log lines:
       > /build/source/aten/src/ATen/native/cuda/EmbeddingBag.cu(178): here
       >
       > 41 errors detected in the compilation of "/build/source/aten/src/ATen/native/cuda/EmbeddingBag.cu".
       > CMake Error at torch_cuda_generated_EmbeddingBag.cu.o.Release.cmake:281 (message):
       >   Error generating file
       >   /build/source/build/caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/cuda/./torch_cuda_generated_EmbeddingBag.cu.o
       >
       >
       > [5588/6183] Building NVCC (Device) object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/cuda/torch_cuda_generated_TensorModeKernel.cu.o.o[KK
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/wmf91pja41azq6mbnpfh55lvbsbscy8p-python3.9-pytorch-1.10.2.drv'.
error: 1 dependencies of derivation '/nix/store/173gfp0vxwan4ihh88dh1k8rc7n99d4z-nix-shell-env.drv' failed to build
```
