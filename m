From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Fri, 08 Apr 2022 06:49:06 +0000
Message-ID: <167016.rc845787657@nixpkgs.nixlore.dev>
In-Reply-To: <167016.rc845594448@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.rc845594448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r845787657
X-GitHub-Login: FRidh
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

Right, but being it a list it would make sense to have the default here be a list. We can fix the final list.
