From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.jaxlib: refactor to support Nix-based builds
Date: Fri, 24 Dec 2021 13:14:03 +0000
Message-ID: <151909.rc775011420@nixpkgs.nixlore.dev>
In-Reply-To: <151909.rc774891888@nixpkgs.nixlore.dev>
References: <151909@nixpkgs.nixlore.dev> <151909.rc774891888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151909#discussion_r775011420
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4019,7 +4019,16 @@ in {
> [...]
>  
> -  jaxlib = callPackage ../development/python-modules/jaxlib { };
> +  jaxlib-bin = callPackage ../development/python-modules/jaxlib/bin.nix { };
> +
> +  jaxlib-build = callPackage ../development/python-modules/jaxlib {
> +    cudaSupport = pkgs.config.cudaSupport or false;
> +    cudatoolkit = pkgs.cudatoolkit_11_2;
> +    cudnn = pkgs.cudnn_cudatoolkit_11_2;

This is also copy-paste from `tensorflow` build. Officially current TF version supports specifically CUDA 11.2 (see https://www.tensorflow.org/install/gpu). JAX re-uses TF sources and while it doesn't use the same GPU kernels => might not have the same restrictions (https://github.com/google/jax/blob/main/README.md says CUDA 11.x?), I haven't checked this + given JAX is arguably often used together with TF, it's better to avoid pulling in two different CUDA versions in the same program to avoid hard-to-debug issues, so I'd rather stick with the TF-required version?
