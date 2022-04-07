From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Thu, 07 Apr 2022 22:05:48 +0000
Message-ID: <167016.rc845594448@nixpkgs.nixlore.dev>
In-Reply-To: <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r845594448
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -1,9 +1,9 @@
>  { stdenv, lib, fetchFromGitHub, fetchpatch, buildPythonPackage, python,
> -  cudaSupport ? false, cudatoolkit, cudnn, nccl, magma,
> +  cudaSupport ? false, cudaPackages, magma,
>    mklDnnSupport ? true, useSystemNccl ? true,
>    MPISupport ? false, mpi,
>    buildDocs ? false,
> -  cudaArchList ? null,
> +  cudaArchList ? [],

Ah, here it is: `final_cudaArchList` used to be assigned some defaults, conditioned on `cudaArchList` being `null`
