From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torch: Fix performance problem on darwin
Date: Wed, 08 Mar 2023 21:59:29 +0000
Message-ID: <220017.rc1130082853@nixpkgs.nixlore.dev>
In-Reply-To: <220017.rc1129270195@nixpkgs.nixlore.dev>
References: <220017@nixpkgs.nixlore.dev> <220017.rc1129270195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220017#discussion_r1130082853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv, lib, fetchFromGitHub, fetchpatch, buildPythonPackage, python,
>    cudaSupport ? false, cudaPackages, magma,
> -  mklDnnSupport ? true, useSystemNccl ? true,
> +  mklDnnSupport ? stdenv.isLinux, useSystemNccl ? true,

Yes, please add a comment otherwise this gets forgotten again
