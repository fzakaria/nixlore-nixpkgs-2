From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Tue, 05 Apr 2022 20:02:05 +0000
Message-ID: <167016.rc843211619@nixpkgs.nixlore.dev>
In-Reply-To: <167016.rc841762099@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.rc841762099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r843211619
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

> even when you're not building with cuda support

But this is how people have been handling `cudatoolkit` and apple sdk `frameworks` all this time. The attribute (`darwin.apple_sdk.frameworks` or `cudatoolkit`) is there, but it's never evaluated unless `cudaSupport` is `true`.

I'm not saying it's good, but I can see some... consistency
