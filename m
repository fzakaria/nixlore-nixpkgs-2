From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] arrayfire: 3.7.3 -> 3.9.0
Date: Thu, 24 Aug 2023 17:02:46 +0000
Message-ID: <250753.rc1304627134@nixpkgs.nixlore.dev>
In-Reply-To: <250753.patch.12eb3a5731af@nixpkgs.nixlore.dev>
References: <250753@nixpkgs.nixlore.dev> <250753.patch.12eb3a5731af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250753#discussion_r1304627134
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
> @@ -1,91 +1,177 @@
> [...]
> -    doxygen
> -  ] ++ lib.optionals stdenv.isDarwin [
> -    darwin.apple_sdk_11_0.frameworks.Accelerate
> +    opencl-clhpp
> +    span-lite
> +  ]
> +  ++ lib.optionals withCuda [
> +    cudaPackages.cudatoolkit

We're trying to deprecate `cudaPackages.cudatoolkit` in favour of more granular and maintainable `cudaPackages.cuda_nvcc`, `cudaPackages.cuda_cudart`, etc.

You probably will have to keep `cudatoolkit` for now because, it'd seem, upstream uses `FindCUDA.cmake` which nvidia considers [deprecated](https://docs.nvidia.com/cuda/cuda-installation-guide-linux/#importing-tarballs-into-cmake): https://github.com/arrayfire/arrayfire/blob/23ee0650e034e33a70015d98f71deb350238189d/CMakeLists.txt#L64

Maybe we should consider opening an issue upstream concerning migration to the newer `FindCUDAToolkit.cmake`
