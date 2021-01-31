From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_10: cross-compilation support
Date: Sun, 31 Jan 2021 15:41:20 +0000
Message-ID: <100574.rc567443713@nixpkgs.nixlore.dev>
In-Reply-To: <100574.rc538906388@nixpkgs.nixlore.dev>
References: <100574@nixpkgs.nixlore.dev> <100574.rc538906388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100574#discussion_r567443713
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/llvm.nix b/pkgs/development/compilers/llvm/10/llvm.nix
> @@ -121,6 +122,19 @@ in stdenv.mkDerivation (rec {
>    ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
>      "-DCMAKE_CROSSCOMPILING=True"
>      "-DLLVM_TABLEGEN=${buildPackages.llvm_10}/bin/llvm-tblgen"
> +    (
> +      let
> +        nativeCC = pkgsBuildBuild.stdenv.cc;

`stdenv` takes tools from the previous stage, so:

1. `pkgsBuildBuild`: `(?1, x, x)`
2. `pkgsBuildBuild.stdenv.cc`: `(?0, ?1, x)`
 
while:

1. `pkgsBuildBuild`: `(?1, x, x)`
2. `pkgsBuildBuild.targetPackages`: `(x, x, ?2)`
3. `pkgsBuildBuild.targetPackages.stdenv.cc`: `(?1, x, x)`
