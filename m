From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_10: cross-compilation support
Date: Wed, 09 Dec 2020 00:15:14 +0000
Message-ID: <100574.rc538906702@nixpkgs.nixlore.dev>
In-Reply-To: <100574.patch.a9f3aa88d7f7@nixpkgs.nixlore.dev>
References: <100574@nixpkgs.nixlore.dev> <100574.patch.a9f3aa88d7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100574#discussion_r538906702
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
> +        nativeBintools = nativeCC.bintools.bintools;

Did you mean to use the unwrapped tools?
