From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create an environment with clang, libc++ with support of clangd
Date: Tue, 15 Jun 2021 07:19:01 +0000
Message-ID: <92739.c861248463@nixpkgs.nixlore.dev>
In-Reply-To: <92739@nixpkgs.nixlore.dev>
References: <92739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92739#issuecomment-861248463
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fakedrake yes indeed. Sorry for not posting it.
This is what I came with at some point. It might require some cleaning :sweat_smile:
```
{ pkgs ? import <nixpkgs> {}, buildInputs ? [], shellHook ? "", ... }@attrs:

let
  llvmPackage = pkgs.llvmPackages_11;
  stdenv = llvmPackage.libcxxStdenv;
  libcxx = llvmPackage.libraries.libcxx;
  libcxxabi = llvmPackage.libraries.libcxxabi;
  clang-python = llvmPackage.clang-unwrapped.python;

  rest = builtins.removeAttrs attrs ["pkgs" "buildInputs" "shellHook"];

  extraBuildInputs = buildInputs;
  localBuildInputs = [libcxx libcxxabi clang-python llvmPackage.lldb];
  extraShellHook = shellHook;

in stdenv.mkDerivation (rec {
  name = "libcxxStdenv";
  buildInputs = localBuildInputs ++ extraBuildInputs;
  shellHook = ''
    export CPATH=$CPATH:${llvmPackage.libcxx}/include/c++/v1:${stdenv.glibc.dev}/include
    export CPLUS_INCLUDE_PATH=$CPATH
    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:${libcxx}/lib:${libcxxabi}/lib
    export PATH=$PATH:${clang-python}/share/clang
  '' + extraShellHook;
  CPATH = pkgs.lib.makeSearchPathOutput "dev" "include" (localBuildInputs ++ extraBuildInputs);
} // rest)
```
