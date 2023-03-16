From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucx: 1.13.1 -> 1.14.0 and optional ROCm support
Date: Thu, 16 Mar 2023 16:09:17 +0000
Message-ID: <221347.rc1138955286@nixpkgs.nixlore.dev>
In-Reply-To: <221347.patch.8f1c68db169b@nixpkgs.nixlore.dev>
References: <221347@nixpkgs.nixlore.dev> <221347.patch.8f1c68db169b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221347#discussion_r1138955286
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ucx/default.nix b/pkgs/development/libraries/ucx/default.nix
> @@ -1,7 +1,8 @@
> -{ lib, stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, doxygen
> -, numactl, rdma-core, libbfd, libiberty, perl, zlib, symlinkJoin
> +{ lib, stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, doxygen, numactl
> +, rdma-core, libbfd, libiberty, perl, zlib, symlinkJoin, pkgconfig
> +, cudatoolkit, rocm-core, rocm-runtime, rocm-device-libs, hip
>  , enableCuda ? false

The optional switches should be grouped with their dependencies like this:
```suggestion
, enableCuda ? false
, cudatoolkit
, enableRocm ? false
, rocm-core, rocm-runtime, rocm-device-libs, hip
```
