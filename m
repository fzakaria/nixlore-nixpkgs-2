From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Tue, 05 Apr 2022 18:41:08 +0000
Message-ID: <167016.rc843148180@nixpkgs.nixlore.dev>
In-Reply-To: <167016.rc841762099@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.rc841762099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r843148180
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mxnet/default.nix b/pkgs/applications/science/math/mxnet/default.nix
> @@ -1,9 +1,13 @@
>  { config, stdenv, lib, fetchurl, fetchpatch, bash, cmake
>  , opencv3, gtest, blas, gomp, llvmPackages, perl
> -, cudaSupport ? config.cudaSupport or false, cudatoolkit, nvidia_x11
> -, cudnnSupport ? cudaSupport, cudnn
> +, cudaSupport ? config.cudaSupport or false, cudaPackages ? {}, nvidia_x11

Yes, here, in the package set where you have that attribute. But the attribute doesn't always have to be there. Granted, it won't happen quickly here. The expression is simply incorrect if it always requires `cudaPackages`, *even* when you're not building with cuda support. You are correct the handling further down is not good. That I leave up to the maintainers of the expressions.
