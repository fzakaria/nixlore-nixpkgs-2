From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TensorRT packages
Date: Wed, 22 Jun 2022 18:15:39 +0000
Message-ID: <178397.rc904095155@nixpkgs.nixlore.dev>
In-Reply-To: <178397.patch.d70b4df686a7@nixpkgs.nixlore.dev>
References: <178397@nixpkgs.nixlore.dev> <178397.patch.d70b4df686a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178397#discussion_r904095155
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorrt/default.nix b/pkgs/development/python-modules/tensorrt/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    cudatoolkit
> +    cudaPackages.cudnn
> +    cudaPackages.tensorrt
> +  ];
> +
> +  checkPhase = ''
> +    # tensorrt.Builder may fail into an infinite loop, hence the timeout.
> +    timeout 3 python3 -c 'import tensorrt; assert tensorrt.Builder(tensorrt.Logger())'

I see.

This gives `[06/22/2022-17:53:03] [TRT] [E] 1: [checkMacros.cpp::catchCudaError::271] Error Code 1: Cuda Runtime (CUDA driver version is insufficient for CUDA runtime version)`.

If you use the `cudaStub` expression from pytorch like so: `${cudaStubEnv} timeout 3 python3 -c 'import tensorrt; assert tensorrt.Builder(tensorrt.Logger())'`, you'll get a different error:
`[06/22/2022-18:00:52] [TRT] [E] 1: [checkMacros.cpp::catchCudaError::271] Error Code 1: Cuda Runtime (CUDA driver is a stub library)`

The former happens because trt cannot locate `libcuda.so`, the userspace cuda driver.The userspace driver in nixos is deployed in `/run/opengl-driver/lib`. This path is not available in nix sandbox, nor would the actual gpu be accessible either.

In the latter case we set up `LD_LIBRARY_PATH` to point at a directory with a fake `libcuda.so`, but it would seem one simply cannot construct `tensorrt.Builder` with that.

Unless there are some bits in trt that could be tested without a gpu, we'll have to limit ourselves to simply verifying that `tensorrt` is importable. By the way, this could be abbreviated as follows:

```nix
  pythonCheckImports = [
    "tensorrt"
  ];
```

You'll have to test the actual functionality manually, outside the sandbox
