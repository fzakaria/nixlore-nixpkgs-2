From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Sat, 13 Jan 2024 06:53:31 +0000
Message-ID: <260745.rc1451350434@nixpkgs.nixlore.dev>
In-Reply-To: <260745.rc1449208545@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.rc1449208545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1451350434
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -19,10 +19,17 @@
>  , gtest
>  , protobuf3_21
>  , pythonSupport ? true
> +, cudaSupport
> +, cudaPackages
> +, cudaCapabilities ? cudaPackages.cudaFlags.cudaCapabilities

Speaking hypothetically? I suppose you could at the cost of even more complexity:

A dirty PoC, definitely not a recommendation:
```
callPackage ({ lib, stdenv, cudaPackages ? null, cudaPackages_default, cudaCapabilities ? null, ... }@args:
let
  userSuppliedCuda = args.cudaPackages != null;
  userSuppliedCaps = args.cudaCapabilities != null;
  cudaPackages = if userSuppliedCuda then args.cudaPackages else args._cudaPackages_default;
  cudaCapabilities = assert userSuppliedCuda -> !userSuppliedCaps; if userSuppliedCuda then args.cudaCapabilities else cudaPackages.flags.cudaCapabilities;
in stdenv.mkDerivation { /* ... */ })
  { cudaPackages = null; cudaCapabilities = null; cudaPackages_default = cudaPackages; }
```
