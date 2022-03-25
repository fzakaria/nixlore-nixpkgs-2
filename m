From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsLLVM.llvmPackages.stdenv does not work: fatal error: 'cstdio' file not found
Date: Fri, 25 Mar 2022 15:06:19 +0000
Message-ID: <153759.c1079120358@nixpkgs.nixlore.dev>
In-Reply-To: <153759@nixpkgs.nixlore.dev>
References: <153759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153759#issuecomment-1079120358
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same for pkgsCross, reproducible with
```nix
{ nixpkgs ? builtins.getFlake "github:NixOS/nixpkgs/master" }:
let
  pkgs = import nixpkgs { system = "x86_64-linux"; };
in
# pkgs.stdenv.mkDerivation {
pkgs.pkgsCross.aarch64-multiplatform.llvmPackages.stdenv.mkDerivation {
  name = "test";
  src = builtins.toFile "test.cc" ''
    #include <cstdio>
    int main() {
      return 0;
    }
  '';
  dontUnpack = true;
  dontInstall = true;
  buildPhase = ''
    $CXX $src -o $out
  '';
}
```
