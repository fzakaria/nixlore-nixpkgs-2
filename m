From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Mon, 15 Jun 2026 18:16:11 +0000
Message-ID: <205690.c4710988930@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-4710988930
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What are the `unset` packages? Is there any commonality between them?

Yes, these are mostly `stdenv`s (https://github.com/NixOS/nixpkgs/issues/27178) and `minimal-bootstrap` stuff.

Package list
```
nix-repl> lib.map (lib.concatStringsSep ".") partitioned.strictDeps.unset
[
  "pkgsLLVM.stdenv"
  "pkgsArocc.stdenv"
  "pkgsZig.stdenv"
  "pkgsStatic.stdenv"
  "pkgsMusl.stdenv"
  "aroccStdenv"
  "azure-sdk-for-cpp.stdenv"
  "ccacheStdenv"
  "clangMultiStdenv"
  "clangStdenv"
  "clangStdenvNoLibs"
  "cudaPackages.backendStdenv"
  "darwin.bootstrapStdenv"
  "distccStdenv"
  "emscriptenStdenv"
  "fastStdenv"
  "gcc13Stdenv"
  "gcc14Stdenv"
  "gcc15Stdenv"
  "gcc16Stdenv"
  "gccCrossLibcStdenv"
  "gccMultiStdenv"
  "gccNGPackages_15.stdenv"
  "gccStdenv"
  "gccStdenvNoLibs"
  "gnuStdenv"
  "intelLlvmStdenv"
  "jsonSchemaCatalogs.json-patch-schemastore"
  "jsonSchemaCatalogs.json-schema"
  "libcxxStdenv"
  "linuxKernel.packages.linux_5_10.stdenv"
  "linuxKernel.packages.linux_5_15.stdenv"
  "linuxKernel.packages.linux_6_1.stdenv"
  "linuxKernel.packages.linux_6_12.stdenv"
  "linuxKernel.packages.linux_6_18.stdenv"
  "linuxKernel.packages.linux_6_6.stdenv"
  "linuxKernel.packages.linux_7_0.stdenv"
  "linuxKernel.packages.linux_7_1.stdenv"
  "linuxKernel.packages.linux_xanmod.stdenv"
  "linuxKernel.packages.linux_xanmod_latest.stdenv"
  "linuxKernel.packages.linux_xanmod_stable.stdenv"
  "linuxKernel.packages.linux_zen.stdenv"
  "linuxPackages.stdenv"
  "linuxPackages_latest.stdenv"
  "linuxPackages_xanmod.stdenv"
  "linuxPackages_xanmod_latest.stdenv"
  "linuxPackages_xanmod_stable.stdenv"
  "linuxPackages_zen.stdenv"
  "llvmPackages.libcxxStdenv"
  "llvmPackages.stdenv"
  "llvmPackages_18.libcxxStdenv"
  "llvmPackages_18.stdenv"
  "llvmPackages_19.libcxxStdenv"
  "llvmPackages_19.stdenv"
  "llvmPackages_20.libcxxStdenv"
  "llvmPackages_20.stdenv"
  "llvmPackages_21.libcxxStdenv"
  "llvmPackages_21.stdenv"
  "llvmPackages_22.libcxxStdenv"
  "llvmPackages_22.stdenv"
  "minimal-bootstrap.bash"
  "minimal-bootstrap.bash-static"
  "minimal-bootstrap.bash_2_05"
  "minimal-bootstrap.binutils"
  "minimal-bootstrap.binutils-static"
  "minimal-bootstrap.bison"
  "minimal-bootstrap.bzip2"
  "minimal-bootstrap.bzip2-static"
  "minimal-bootstrap.coreutils"
  "minimal-bootstrap.coreutils-musl"
  "minimal-bootstrap.coreutils-static"
  "minimal-bootstrap.diffutils"
  "minimal-bootstrap.diffutils-static"
  "minimal-bootstrap.findutils"
  "minimal-bootstrap.findutils-static"
  "minimal-bootstrap.gawk"
  "minimal-bootstrap.gawk-mes"
  "minimal-bootstrap.gawk-static"
  "minimal-bootstrap.gcc-glibc"
  "minimal-bootstrap.gcc-latest"
  "minimal-bootstrap.gcc10"
  "minimal-bootstrap.gcc46"
  "minimal-bootstrap.gcc46-cxx"
  "minimal-bootstrap.glibc"
  "minimal-bootstrap.gnugrep"
  "minimal-bootstrap.gnugrep-static"
  "minimal-bootstrap.gnum4"
  "minimal-bootstrap.gnumake"
  "minimal-bootstrap.gnumake-musl"
  "minimal-bootstrap.gnumake-static"
  "minimal-bootstrap.gnupatch"
  "minimal-bootstrap.gnupatch-static"
  "minimal-bootstrap.gnused"
  "minimal-bootstrap.gnused-mes"
  "minimal-bootstrap.gnused-static"
  "minimal-bootstrap.gnutar"
  "minimal-bootstrap.gnutar-latest"
  "minimal-bootstrap.gnutar-musl"
  "minimal-bootstrap.gnutar-static"
  "minimal-bootstrap.gzip"
  "minimal-bootstrap.gzip-static"
  "minimal-bootstrap.heirloom"
  "minimal-bootstrap.heirloom-devtools"
  "minimal-bootstrap.kaem"
  "minimal-bootstrap.linux-headers"
  "minimal-bootstrap.ln-boot"
  "minimal-bootstrap.mes-libc"
  "minimal-bootstrap.mescc-tools"
  "minimal-bootstrap.mescc-tools-extra"
  "minimal-bootstrap.musl"
  "minimal-bootstrap.musl-static"
  "minimal-bootstrap.musl-tcc"
  "minimal-bootstrap.musl-tcc-intermediate"
  "minimal-bootstrap.patchelf-static"
  "minimal-bootstrap.python"
  "minimal-bootstrap.test"
  "minimal-bootstrap.tinycc-bootstrappable.compiler"
  "minimal-bootstrap.tinycc-bootstrappable.libs"
  "minimal-bootstrap.tinycc-mes.compiler"
  "minimal-bootstrap.tinycc-mes.libs"
  "minimal-bootstrap.tinycc-musl.compiler"
  "minimal-bootstrap.tinycc-musl.libs"
  "minimal-bootstrap.tinycc-musl-intermediate.compiler"
  "minimal-bootstrap.tinycc-musl-intermediate.libs"
  "minimal-bootstrap.xz"
  "minimal-bootstrap.xz-static"
  "minimal-bootstrap.zlib"
  "multiStdenv"
  "nixops_unstable_full"
  "nixops_unstable_minimal"
  "nixosTests.simple-container"
  "nixosTests.simple-vm"
  "python313Packages.stdenv"
  "python314Packages.stdenv"
  "rocmPackages.llvm.rocmClangStdenv"
  "rocmPackages.rocmClangStdenv"
  "rocmPackages.stdenv"
  "stdenv"
  "stdenvNoCC"
  "stdenvNoLibc"
  "stdenvNoLibs"
  "stdenv_32bit"
  "swiftPackages.stdenv"
  "tests.devShellTools.nixos"
  "tests.hooks.default-stdenv-hooks.make-symlinks-relative"
  "tests.stdenv.ensure-no-execve-in-setup-sh"
  "tests.stdenv.hooks.make-symlinks-relative"
  "tests.stdenv.structuredAttrsByDefault.hooks.make-symlinks-relative"
  "tests.testers.lycheeLinkCheck.network"
  "tests.testers.nixosTest-example"
  "tests.testers.runNixOSTest-example"
  "tests.testers.runNixOSTest-extendNixOS"
  "tests.trivial-builders.references"
  "windows.crossThreadsStdenv"
  "zigStdenv"
]
```
The list is identical for `strictDeps` and `__structuredAttrs`.

___

I've since expanded the stats collection to include `enableParallel*` attributes (I don't think there's a tracking issue for those, but there *is* an `enableParallelBuildingByDefault` config option, similarly to `strictDepsByDefault` & `structuredAttrsByDefault`). While `strictDeps` and `__structuredAttrs` are about getting them from `false` to `true`, these are about getting them from `unset` to either `false` or `true`.

The following is as of 85446c002be20d5d35b3738354942936d3f86a03:
```nix
{
  __structuredAttrs = {
    false = 95676;
    true = 11842;
    unset = 155;
  };
  enableParallelBuilding = {
    false = 4063;
    true = 16562;
    unset = 87048;
  };
  enableParallelChecking = {
    false = 97;
    true = 16534;
    unset = 91042;
  };
  enableParallelInstalling = {
    false = 39;
    true = 16525;
    unset = 91109;
  };
  strictDeps = {
    false = 66000;
    true = 41518;
    unset = 155;
  };
}
```
___

See also:
- #530162
- #531835
