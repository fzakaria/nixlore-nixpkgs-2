From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensycl: init at 0.9.4
Date: Mon, 10 Jul 2023 00:23:27 +0000
Message-ID: <236274.rc1257581732@nixpkgs.nixlore.dev>
In-Reply-To: <236274.patch.925cfb87a335@nixpkgs.nixlore.dev>
References: <236274@nixpkgs.nixlore.dev> <236274.patch.925cfb87a335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236274#discussion_r1257581732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensycl/default.nix b/pkgs/development/compilers/opensycl/default.nix
> @@ -0,0 +1,54 @@
> +{ lib, clang15Stdenv, fetchFromGitHub, llvmPackages_15, llvmPackages_rocm, rocm-device-libs, python3, rocm-runtime, cmake, boost, libxml2, libffi, makeWrapper, hip, rocmSupport ? false }:
> +let
> +  # depending on whether rocm support is enabled or not, we choose a different mkDerivation, postFixup routine and add an extra buildInput
> +  mkDerivation = if rocmSupport then llvmPackages_rocm.rocmClangStdenv.mkDerivation else clang15Stdenv.mkDerivation;
> +
> +  # one could add --hipsycl-targets='omp;hip' here, but I guess this is best left to the user

Why? Does this work without this?
