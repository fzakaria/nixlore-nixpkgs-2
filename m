From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14.{mlir,flang}: init
Date: Thu, 22 Sep 2022 15:41:51 +0000
Message-ID: <163878.c1255212745@nixpkgs.nixlore.dev>
In-Reply-To: <163878@nixpkgs.nixlore.dev>
References: <163878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163878#issuecomment-1255212745
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use MLIR at $dayjob, but found the way llvmPackages does multi-derivation and multi-output to cause too much trouble. I ended up making a simple LLVM "monobuild" expression which has working MLIR cmake files:

```nix
# Build a full LLVM in one derivation with one output -- in contrast to nixpkgs
# llvmPackages which splits the package into multiple derivations (and multiple
# outputs).
#
# Pros:
# * Easier to match upstream builds / make MLIR CMake files work.
# * No patching required.
#
# Cons:
# * Slower to build / iterate on.
# * Larger closure sizes.
# * Not useable as stdenv component as $CC etc. doesn't get wrapped.

{ lib, stdenv, fetchFromGitHub, cmake, python3, ncurses, zlib, libffi, libxml2 }:

stdenv.mkDerivation rec {
  pname = "llvm";
  version = "15.0.0";

  src = fetchFromGitHub {
    owner = "llvm";
    repo = "llvm-project";
    rev = "llvmorg-${version}";
    sha256 = "sha256-4yviNtiJJLE6JPNqwPwRBk9fZ9vXqsVIaNOucrePmy8=";
  };

  nativeBuildInputs = [
    cmake python3
  ];

  buildInputs = [
    libffi
    libxml2
  ];

  propagatedBuildInputs = [
    ncurses
    zlib
  ];

  sourceRoot = "source/llvm";

  cmakeFlags = [
    "-DLLVM_ENABLE_PROJECTS=mlir"
    "-DLLVM_ENABLE_RTTI=ON"
  ];

  requiredSystemFeatures = [ "big-parallel" ];

  meta = {
    description = "A collection of modular and reusable compiler and toolchain technologies";
    homepage = "https://llvm.org/";
    license = lib.licenses.ncsa;
  };
}
```
