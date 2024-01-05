From: "Diti" <Diti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages_10_1.cudatoolkit: postFixup broken
Date: Fri, 05 Jan 2024 21:38:10 +0000
Message-ID: <244429.c1879285451@nixpkgs.nixlore.dev>
In-Reply-To: <244429@nixpkgs.nixlore.dev>
References: <244429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244429#issuecomment-1879285451
X-GitHub-Login: Diti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`(export export NIXPKGS_ALLOW_UNFREE=1 ; nix shell --impure github:edolstra/nix-warez\?dir=blender\#blender_3_6 nixpkgs\#cudaPackages_10.cudatoolkit nixpkgs\#cudaPackages_10.cudnn_8_3)`

I am currently trying to find a derivation that would make the [BlenderLuxCore](/LuxCoreRender/BlendLuxCore) add-on work with GPU acceleration in Blender. This combination of `cudaPackages_10` tools is successfully building Blender, but CUDA renders immediately fail.

The error in the terminal (while `blender` is still running) is of the same kind as @SomeoneSerge described.
```
[LuxCore][77.433] CUDA devices used:
[LuxCore][77.433] [NVIDIA GeForce RTX 3090 CUDAIntersect (Optix enabled: 1)]
. . .
. . .
. . .
[LuxRays][77.437] [OptixAccel] Compiler options: -D LUXRAYS_OPENCL_KERNEL -D PARAM_RAY_EPSILON_MIN=1e-05f -D PARAM_RAY_EPSILON_MAX=0.1f -D LUXRAYS_CUDA_DEVICE -D LUXRAYS_OS_LINUX --use_fast_math
[LuxRays][77.437] [OptixAccel] CUDA program compilation error: 
nvrtc: error: failed to open libnvrtc-builtins.so.
  Make sure that libnvrtc-builtins.so is installed correctly.
```

Just so you know, LuxCoreRender _only_ runs on old versions of Blender –  so fixing this issue would be helpful. (And [the package for that project was removed](/NixOS/nixpkgs/commit/c8935386b3b7b8fbd48c82045d6a0af8106b509a) a few months ago.)
