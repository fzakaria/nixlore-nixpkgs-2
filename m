From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Tue, 05 Apr 2022 18:26:17 +0000
Message-ID: <167016.rc843136926@nixpkgs.nixlore.dev>
In-Reply-To: <167016.rc841762099@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.rc841762099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r843136926
X-GitHub-Login: SomeoneSerge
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

So, wouldn't `cudaPackages` from top-level be automatically passed with `callPackage`?
Another reason I'm asking this, is that we we don't do any error handling when inheriting attributes from `cudaPackages` down below. I'd rather just not allow not passing `cudaPackages`
