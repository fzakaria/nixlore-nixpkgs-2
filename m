From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Sun, 03 Apr 2022 23:43:11 +0000
Message-ID: <167016.rc841295602@nixpkgs.nixlore.dev>
In-Reply-To: <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r841295602
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -0,0 +1,142 @@
> [...]
> +  cutensor = buildCuTensorPackage rec {
> +    version = if cudaMajorMinorVersion == "10.1" then "1.2.2.5" else "1.3.1.3";
> +    inherit (cuTensorVersions.${version}) sha256;
> +    # This can go into generic.nix
> +    libPath = "lib/${if cudaMajorVersion == "10" then cudaMajoMinorVersion else cudaMajorVersion}";
> +  };
> +
> +  magma = pkgs.magma.override { inherit cudatoolkit; };

Does this mean that `magma` would be included in `cudaPackages`? If so, why include it? In that case I fear that we will just end up with a bit of everything in here -- pytorch, tensorflow, blender, jax, etc etc -- instead of NVIDIA-specific libraries. I guess this opens up the question: exactly which packages belong in the `cudaPackages` package set? I've been assuming that it would be [CUDA Toolkit](https://developer.nvidia.com/cuda-toolkit) packages and [CUDA-X packages](https://developer.nvidia.com/gpu-accelerated-libraries), but I suppose it's worth establishing exactly what belongs and what does not.
