From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-burn: unstable-2021-04-29 -> unstable-2023-04-13
Date: Wed, 16 Aug 2023 19:26:40 +0000
Message-ID: <249554.rc1296339056@nixpkgs.nixlore.dev>
In-Reply-To: <249554.rc1296233497@nixpkgs.nixlore.dev>
References: <249554@nixpkgs.nixlore.dev> <249554.rc1296233497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249554#discussion_r1296339056
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpu-burn/default.nix b/pkgs/applications/misc/gpu-burn/default.nix
> @@ -1,45 +1,64 @@
> [...]
> +  cudapath = symlinkJoin {
> +    name = "cuda-deps";
> +    paths = with cudaPackages; [
> +      cuda_cudart
> +      cuda_nvcc
> +      libcublas
> +    ];
> +  };

I've tried this but `gpu_burn` is failing with:

```
Couldn't init a GPU test: Error in load module (gpu_burn-drv.cpp:234): PTX JIT compiler library not found
```

I'm doing this:

```nix
  makeFlags = [
    "CUDAPATH=/does-not-exist"
    "NVCC=${cuda_nvcc}/bin/nvcc"
    "NVCCFLAGS=-I${cuda_cudart}/include"
  ];

  CFLAGS = [
    "-I${cuda_cudart}/include"
    "-I${cuda_nvcc}/include"
    "-I${libcublas}/include"
  ];

  LDFLAGS = [
    "-L${cuda_cudart}/lib"
    "-L${cuda_cudart}/lib/stubs"
    "-L${libcublas}/lib"
  ];
```

If you have any tips, let me know. When I `strace` the working version, there is no mention of a "ptx jit" compiler so I'm not sure what's missing.
