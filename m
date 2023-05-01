From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darling: init at unstable-2023-05-02
Date: Mon, 01 May 2023 23:48:04 +0000
Message-ID: <227765.c1530593464@nixpkgs.nixlore.dev>
In-Reply-To: <227765@nixpkgs.nixlore.dev>
References: <227765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227765#issuecomment-1530593464
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During the build, Darling produces a source-built SDK which is now installed into a separate output. This SDK can be used to cross-compile from Linux to macOS (see the NixOS test). I tried the resulting executable and it worked fine on a real M1 Mac mini under Rosetta 2.

Very hacky cross stdenv
```nix
let
  lib = import ./lib;

  pkgs = import ./. {
    crossSystem = lib.systems.elaborate (lib.systems.examples.x86_64-darwin // {
      darwinSdkVersion = "10.15";
      darwinMinVersion = "10.15";
    });

    overlays = [ (final: prev: {
      stdenv =
        if (prev.stdenv.hostPlatform == prev.stdenv.buildPlatform) then prev.stdenv
        else prev.stdenv.override {
          overrides = overrideStdenv;
        };
    }) ];
  };

  overrideStdenv = final: prev: let
    nativePkgs = prev.pkgsBuildBuild;

    llvm = nativePkgs.llvmPackages_latest;
    sdk = "${nativePkgs.darling.sdk}/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk";

    nativeStuff = {
      nativeTools = false;
      nativeLibc = false;
      nativePrefix = "";
      shell = nativePkgs.stdenvNoCC.shell;
      inherit (nativePkgs) coreutils gnugrep;
    };

    mergedBintools = nativePkgs.symlinkJoin {
      name = "bintools-unwrapped";
      paths = [ llvm.bintools-unwrapped ];
      postBuild = ''
        ln -sf ${nativePkgs.darling.sdk}/bin/x86_64-apple-darwin19-ld $out/bin/ld
      '';
    };

    bintools = prev.wrapBintoolsWith ({
      bintools = mergedBintools;
      libc = "${sdk}/usr";
    } // nativeStuff);

    cc = prev.wrapCCWith (rec {
      cc = llvm.clang-unwrapped;
      inherit bintools;
      libc = "${sdk}/usr";
      libcxx = null;

      isClang = true;

      gccForLibs = null;
      extraBuildCommands = ''
        echo "--sysroot=${sdk}" >> $out/nix-support/cc-cflags

        rsrc="$out/resource-root"
        mkdir "$rsrc"
        ln -s "${cc.lib or cc}/lib/clang/${cc.version}/include" "$rsrc"
        echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
      '';
    } // nativeStuff);

    stdenv = prev.stdenv.override {
      inherit cc;
      extraBuildInputs = [];
    };
  in {
    inherit stdenv;
  };
in pkgs
```
