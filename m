From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_10: cross-compilation support
Date: Fri, 11 Dec 2020 02:53:24 +0000
Message-ID: <100574.rc540652158@nixpkgs.nixlore.dev>
In-Reply-To: <100574.rc538906702@nixpkgs.nixlore.dev>
References: <100574@nixpkgs.nixlore.dev> <100574.rc538906702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100574#discussion_r540652158
X-GitHub-Login: thefloweringash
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

I needed the tools that provide `ar`, `strip` and `ranlib`. The wrapped tools only provide the tools that are actually wrapped:
```
$ ls $(nix-build --no-out-link -A stdenv.cc.bintools)/bin
as  ld  ld.bfd  ld.gold

$ ls $(nix-build --no-out-link -A stdenv.cc.bintools.bintools)/bin
addr2line  as       dwp      gprof  ld.bfd   nm       objdump  readelf  strings
ar         c++filt  elfedit  ld     ld.gold  objcopy  ranlib   size     strip
```
