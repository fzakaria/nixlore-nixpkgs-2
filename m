From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] xmrig-cuda: init at 6.17.0; add CUDA options to xmrig
Date: Wed, 05 Apr 2023 19:09:44 +0000
Message-ID: <224848.rc1158913352@nixpkgs.nixlore.dev>
In-Reply-To: <224848.patch.6b7ccec01cd0@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev> <224848.patch.6b7ccec01cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848#discussion_r1158913352
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xmrig/xmrig-cuda.nix b/pkgs/applications/misc/xmrig/xmrig-cuda.nix
> @@ -0,0 +1,46 @@
> [...]
> +, cudaArch ? 61
> +}:
> +
> +let
> +  libcudaDir = "/run/opengl-driver/lib";
> +in
> +stdenv.mkDerivation rec {
> +  inherit (pkgs.cudaPackages) cudatoolkit cuda_cudart;

We're trying not to use `cudaPackages.cudatoolkit` if we can avoid it. It's the old `.run`-file based distribution of cudatoolkit. What we try to use now is the redistributable packages that nvidia publishes at https://developer.download.nvidia.com/compute/cuda/redist/

For example, `cuda_cudart` corresponds to https://developer.download.nvidia.com/compute/cuda/redist/cuda_cudart/

All of the attributes in `cudaPackages` that begin with `cuda_` or `lib` are redist packages, e.g.: `cuda_nvcc`, `cuda_nvrtc`, `libcublas`, etc.

And there's another copy of `libcudart.so` in the old `cudatoolkit`, which we don't want to mix.

Also we would normally move this `inherit` up into the `let ... in` expression, because otherwise these attributes get propagated into the derivation as environment variables, and we just don't need that


TLDR: Let's try and remove `cudatoolkit`
