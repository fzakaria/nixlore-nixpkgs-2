From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 13:53:29 +0000
Message-ID: <167016.rc841763976@nixpkgs.nixlore.dev>
In-Reply-To: <167016.rc841762099@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.rc841762099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r841763976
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

The function needs to be called with a `cudaPackages` parameter otherwise, even when `cudaSupport` is false. This is similar to the `foo ? null` that you can see in expressions.
