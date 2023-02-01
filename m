From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] stdenv: external gcc bootstrap
Date: Wed, 01 Feb 2023 08:11:54 +0000
Message-ID: <213931.patch.04037e4d21ae@nixpkgs.nixlore.dev>
In-Reply-To: <213931@nixpkgs.nixlore.dev>
References: <213931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213931/commits/04037e4d21ae99d7644857bc03d81f54f79e69ad
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 #### Immediate Benefits

- Allow `gcc11` on `aarch64`
- No more copying `libgcc_s` out of the bootstrap-files or other
  derivations
- No more [static `lib{mpfr,mpc,gmp,isl}.a`
  hack](https://github.com/NixOS/nixpkgs/blob/2f1948af9c984ebb82dfd618e67dc949755823e2/pkgs/stdenv/linux/default.nix#L380)
- *Zero* additional `gcc` builds (stage1+stage2+stageCompare)
  - The `gcc` derivation builds `gcc` once instead of three times.
  - The libraries that are linked into the final `pkgs.gcc` (`mpfr`,
    `mpc`, `gmp`, `isl`, `glibc`) are built by
    `stdenv.__bootPkgs.gcc` rather than by the `bootstrapFiles`.  No
    more Frankenstein compiler!
  - stageCompare runs **concurrently** with (not in series with)
    with `stdenv`'s dependees.
- Many other `stdenv` hacks eliminated.
  - `gcc` and `clang` share the same codepath for more of
    `cc-wrapper`.
  - Makes the cross and native codepaths much more similar --
    another step towards "cross by default".

Note that *all* the changes in this PR are controlled by flags; no
old codepaths need to be removed until/if we're completely certain
that this is the right way to go.

 #### Future Benefits

- This should allow using a [foreign] `bootstrap-files` so long as
  `hostPlatform.canExecute bootstrapFiles`.
- There will be an "avalanche of simplification" when we set
  `enableGccExternalBootstrap=true` and run dead code elimination.
  It's really quite a huge amount of code that goes away.
  Native-gcc has its own special codepath in so many places, while
  cross-gcc and clang work the same way (and are much simpler).
- This should allow each of the libraries that ship with `gcc`
  (`lib{backtrace,atomic,cc1,decnumber,ffi,gomp,iberty,offloadatomic,quadmath,sanitizer,ssp,stdc++-v3,vtv}`)
  to be built in separate (one-liner) derivations which `inherit
  src;` from `gcc`.
  - Building `libstdc++-v3` in a separate derivation will eliminate
    a lot of accidental-reference-to-the-`bootstrapFiles` landmines.

 #### Incorporates

- https://github.com/NixOS/nixpkgs/pull/209054
- https://github.com/NixOS/nixpkgs/pull/210004
- https://github.com/NixOS/nixpkgs/pull/36948 (unreverted)
- https://github.com/NixOS/nixpkgs/pull/210325
- https://github.com/NixOS/nixpkgs/pull/210118
- https://github.com/NixOS/nixpkgs/pull/210132
- https://github.com/NixOS/nixpkgs/pull/210109

 #### Closes

- Closes https://github.com/NixOS/nixpkgs/issues/208412
- Closes https://github.com/NixOS/nixpkgs/issues/108111
- Closes https://github.com/NixOS/nixpkgs/issues/108305
- Closes https://github.com/NixOS/nixpkgs/issues/201254

 #### Build history

- First successful builds (stage1/stage2):
  - powerpc64le-linux at 9c7e9ef256714455914180c0bcb434e014e5b75a
  - x86_64-linux at 9c7e9ef256714455914180c0bcb434e014e5b75a
  - aarch64-linux at 4d5bc7dabfbe1f8758559390e373b91dda9d401e

- First successful comparisons (stageCompare):
  - at 81949cffa3272f8f9bdc8cfda8effb34be517d2f
  - [aarch64-linux][aarch64-compare-ofborg]
  - [x86\_64-linux][amd64-compare-ofborg]

 #### Credits

This project was made possible by three important insights, none of
which were mine:

1. @ericson2314 was the first to advocate for this change, and
   probably the first to appreciate its advantages.  External
   bootstrap is "cross by default".

2. @trofi has figured out a lot about how to get gcc to not mix up
   the copy of `libstdc++` that it depends on with the copy that it
   builds.  Now that gcc is written in C++, it depends on
   `libstdc++`, builds a copy of `libstdc++`, and builds auxiliary
   products (like `libplugin`) which depend on `libstdc++`.  @trofi
   developed two important techniques for keeping this straight: the
   use of a [nonexistent sysroot] and moving the `bootstrapFiles`'
   `libstdc++` into a [versioned directory].  Without these two
   discoveries, external bootstrap would be impossible, because the
   final gcc would still have references to the `bootstrapFiles`.

3. Using the undocumented variable [`user-defined-trusted-dirs`]
   when building glibc.  When glibc `dlopen()`s `libgcc_s.so`, it
   uses a completely different and totally special set of rules for
   finding `libgcc_s.so`.  This trick is the only way we can put
   `libgcc_s.so` in its own separate outpath without creating
   circular dependencies or dependencies on the bootstrapFiles.  I
   would never have guessed to use this (or that it existed!) if it
   were not for a [comment in guix] which @Mic92 [mentioned].

My own role in this PR was basically: being available to go on a
coding binge at an opportune moment, so we wouldn't waste a
[crisis].

[aarch64-compare-ofborg]: https://github.com/NixOS/nixpkgs/pull/209870/checks?check_run_id=10662822938
[amd64-compare-ofborg]: https://github.com/NixOS/nixpkgs/pull/209870/checks?check_run_id=10662825857
[nonexistent sysroot]: https://github.com/NixOS/nixpkgs/pull/210004
[versioned directory]: https://github.com/NixOS/nixpkgs/pull/209054
[`user-defined-trusted-dirs`]: https://sourceware.org/legacy-ml/libc-help/2013-11/msg00026.html
[comment in guix]: https://github.com/guix-mirror/guix/blob/5e4ec8218142eee8e6e148e787381a5ef891c5b1/gnu/packages/gcc.scm#L253
[mentioned]: https://github.com/NixOS/nixpkgs/pull/210112#issuecomment-1379608483
[crisis]: https://github.com/NixOS/nixpkgs/issues/108305
[foreign]: https://github.com/NixOS/nixpkgs/pull/170857#issuecomment-1170558348
---
 pkgs/applications/editors/emacs/generic.nix   |  19 +-
 .../bintools-wrapper/default.nix              |   1 +
 pkgs/build-support/cc-wrapper/default.nix     |   6 +-
 pkgs/build-support/emacs/wrapper.nix          |   6 +-
 .../setup-hooks/reproducible-builds.sh        |   3 +-
 pkgs/development/compilers/gcc/11/default.nix | 158 +++++++++-
 pkgs/development/compilers/gcc/9/default.nix  |   1 +
 .../compilers/gcc/common/configure-flags.nix  |  15 +-
 pkgs/development/libraries/glibc/common.nix   |   6 +-
 pkgs/development/libraries/glibc/default.nix  |  70 ++++-
 pkgs/development/libraries/gmp/6.x.nix        |   5 +-
 pkgs/development/libraries/isl/generic.nix    |   1 +
 pkgs/development/libraries/libmpc/default.nix |   1 +
 pkgs/development/libraries/mpfr/default.nix   |   1 +
 .../tools/misc/binutils/default.nix           |   1 +
 pkgs/stdenv/linux/default.nix                 | 274 +++++++++++++-----
 pkgs/test/stdenv/default.nix                  |  51 +++-
 pkgs/tools/misc/coreutils/default.nix         |   2 +
 pkgs/tools/text/gnugrep/default.nix           |   5 +-
 pkgs/top-level/all-packages.nix               |   2 +-
 20 files changed, 518 insertions(+), 110 deletions(-)

diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index feed7ba5b41e..6da5164e9c0f 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -60,9 +60,16 @@ assert withPgtk -> withGTK3 && !withX && gtk3 != null;
 assert withXwidgets -> withGTK3 && webkitgtk != null;
 
 
-let emacs = (if withMacport then llvmPackages_6.stdenv else stdenv).mkDerivation (lib.optionalAttrs nativeComp {
+let
+  libGccJitLibraryPaths = [
+    "${lib.getLib libgccjit}/lib/gcc"
+    "${lib.getLib stdenv.cc.libc}/lib"
+  ] ++ lib.optionals (stdenv.cc?cc.libgcc) [
+    "${lib.getLib stdenv.cc.cc.libgcc}/lib"
+  ];
+  emacs = (if withMacport then llvmPackages_6.stdenv else stdenv).mkDerivation (lib.optionalAttrs nativeComp {
   NATIVE_FULL_AOT = "1";
-  LIBRARY_PATH = "${lib.getLib stdenv.cc.libc}/lib";
+  LIBRARY_PATH = lib.concatStringsSep ":" libGccJitLibraryPaths;
 } // {
   pname = pname + lib.optionalString ( !withX && !withNS && !withMacport && !withGTK2 && !withGTK3 ) "-nox";
   inherit version;
@@ -73,17 +80,15 @@ let emacs = (if withMacport then llvmPackages_6.stdenv else stdenv).mkDerivation
             then ./native-comp-driver-options-28.patch
             else ./native-comp-driver-options.patch;
       backendPath = (lib.concatStringsSep " "
-        (builtins.map (x: ''"-B${x}"'') [
+        (builtins.map (x: ''"-B${x}"'') ([
           # Paths necessary so the JIT compiler finds its libraries:
           "${lib.getLib libgccjit}/lib"
-          "${lib.getLib libgccjit}/lib/gcc"
-          "${lib.getLib stdenv.cc.libc}/lib"
-
+        ] ++ libGccJitLibraryPaths ++ [
           # Executable paths necessary for compilation (ld, as):
           "${lib.getBin stdenv.cc.cc}/bin"
           "${lib.getBin stdenv.cc.bintools}/bin"
           "${lib.getBin stdenv.cc.bintools.bintools}/bin"
-        ]));
+        ])));
     })
   ];
 
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 45ae3eba9b44..a3de0d8c0ce2 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -108,6 +108,7 @@ stdenv.mkDerivation {
   outputs = [ "out" ] ++ optionals propagateDoc ([ "man" ] ++ optional (bintools ? info) "info");
 
   passthru = {
+    inherit (bintools.passthru) isFromBootstrapFiles;
     inherit targetPrefix suffixSalt;
     inherit bintools libc nativeTools nativeLibc nativePrefix isGNU isLLVM;
 
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 2f3b2d8e3788..ea9a51d8085a 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -9,7 +9,7 @@
 , lib
 , stdenvNoCC
 , cc ? null, libc ? null, bintools, coreutils ? null, shell ? stdenvNoCC.shell
-, gccForLibs ? null
+, gccForLibs ? if useCcForLibs then cc else null
 , zlib ? null
 , nativeTools, noLibc ? false, nativeLibc, nativePrefix ? ""
 , propagateDoc ? cc != null && cc ? man
@@ -18,6 +18,7 @@
 , isGNU ? false, isClang ? cc.isClang or false, gnugrep ? null
 , buildPackages ? {}
 , libcxx ? null
+, useCcForLibs ? isClang || (cc.passthru.enableExternalBootstrap or false)
 }:
 
 with lib;
@@ -63,7 +64,7 @@ let
     then import ../expand-response-params { inherit (buildPackages) stdenv; }
     else "";
 
-  useGccForLibs = isClang
+  useGccForLibs = useCcForLibs
     && libcxx == null
     && !stdenv.targetPlatform.isDarwin
     && !(stdenv.targetPlatform.useLLVM or false)
@@ -155,6 +156,7 @@ stdenv.mkDerivation {
     inherit expand-response-params;
 
     inherit nixSupport;
+    inherit (cc.passthru) isFromBootstrapFiles;
   };
 
   dontBuild = true;
diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
index edbe3ed97173..1cde4daf8c51 100644
--- a/pkgs/build-support/emacs/wrapper.nix
+++ b/pkgs/build-support/emacs/wrapper.nix
@@ -65,10 +65,12 @@ runCommand
     # Store all paths we want to add to emacs here, so that we only need to add
     # one path to the load lists
     deps = runCommand "emacs-packages-deps"
-      {
+      ({
         inherit explicitRequires lndir emacs;
         nativeBuildInputs = lib.optional nativeComp gcc;
-      }
+      } // lib.optionalAttrs nativeComp {
+        inherit (emacs) LIBRARY_PATH;
+      })
       ''
         findInputsOld() {
           local pkg="$1"; shift
diff --git a/pkgs/build-support/setup-hooks/reproducible-builds.sh b/pkgs/build-support/setup-hooks/reproducible-builds.sh
index 7b52f84df67b..5e27ce8a25fe 100644
--- a/pkgs/build-support/setup-hooks/reproducible-builds.sh
+++ b/pkgs/build-support/setup-hooks/reproducible-builds.sh
@@ -3,7 +3,8 @@
 # derivation and not easily collide with other builds.
 # We also truncate the hash so that it cannot cause reference cycles.
 NIX_CFLAGS_COMPILE="${NIX_CFLAGS_COMPILE:-} -frandom-seed=$(
-    outbase="${out##*/}"
+    randSeed=${NIX_OUTPATH_USED_AS_RANDOM_SEED:-$out}
+    outbase="${randSeed##*/}"
     randomseed="${outbase:0:10}"
     echo $randomseed
 )"
diff --git a/pkgs/development/compilers/gcc/11/default.nix b/pkgs/development/compilers/gcc/11/default.nix
index 20da9a97aa5c..3b5666ca6bba 100644
--- a/pkgs/development/compilers/gcc/11/default.nix
+++ b/pkgs/development/compilers/gcc/11/default.nix
@@ -19,6 +19,7 @@
 , gnatboot ? null
 , enableMultilib ? false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
+, enableGdbPlugin ? enablePlugin
 , name ? "gcc"
 , libcCross ? null
 , threadsCross ? null # for MinGW
@@ -27,8 +28,17 @@
 , cloog # unused; just for compat with gcc4, as we override the parameter on some places
 , buildPackages
 , libxcrypt
+, nukeReferences
+, enableExternalBootstrap
+  ? (with stdenv; targetPlatform == hostPlatform && hostPlatform == buildPlatform)
+    && stdenv.enableGccExternalBootstrapForStdenv or false
+, enableLibGccOutput
+  ? (with stdenv; targetPlatform == hostPlatform)
 }:
 
+# libgccjit.so must be built separately
+assert langJit -> !enableLibGccOutput;
+
 # Make sure we get GNU sed.
 assert stdenv.buildPlatform.isDarwin -> gnused != null;
 
@@ -89,9 +99,10 @@ let majorVersion = "11";
     stageNameAddon = if crossStageStatic then "stage-static" else "stage-final";
     crossNameAddon = optionalString (targetPlatform != hostPlatform) "${targetPlatform.config}-${stageNameAddon}-";
 
+    enableChecksum = enableExternalBootstrap && langC && langCC;
 in
 
-stdenv.mkDerivation ({
+lib.pipe (stdenv.mkDerivation ({
   pname = "${crossNameAddon}${name}";
   inherit version;
 
@@ -104,7 +115,10 @@ stdenv.mkDerivation ({
 
   inherit patches;
 
-  outputs = [ "out" "man" "info" ] ++ lib.optional (!langJit) "lib";
+  outputs = [ "out" "man" "info" ]
+  ++ lib.optional (!langJit) "lib"
+  ++ lib.optionals enableLibGccOutput [ "libgcc" ]
+  ++ lib.optionals enableChecksum [ "checksum" ];
   setOutputFlags = false;
   NIX_NO_SELF_RPATH = true;
 
@@ -165,7 +179,7 @@ stdenv.mkDerivation ({
     libcCross crossMingw;
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [ texinfo which gettext ]
+  nativeBuildInputs = [ texinfo which gettext nukeReferences ]
     ++ (optional (perl != null) perl)
     ++ (optional langAda gnatboot)
     # The builder relies on GNU sed (for instance, Darwin's `sed' fails with
@@ -207,6 +221,7 @@ stdenv.mkDerivation ({
   configurePlatforms = [ "build" "host" "target" ];
 
   configureFlags = import ../common/configure-flags.nix {
+    enableInternalBootstrap = targetPlatform == hostPlatform && hostPlatform == buildPlatform && !enableExternalBootstrap;
     inherit
       lib
       stdenv
@@ -219,6 +234,7 @@ stdenv.mkDerivation ({
       enableLTO
       enableMultilib
       enablePlugin
+      enableGdbPlugin
       enableShared
 
       langC
@@ -238,7 +254,10 @@ stdenv.mkDerivation ({
 
   buildFlags = optional
     (targetPlatform == hostPlatform && hostPlatform == buildPlatform)
-    (if profiledCompiler then "profiledbootstrap" else "bootstrap");
+    (let
+      bootstrap = lib.optionalString (!enableExternalBootstrap) "bootstrap";
+      profiled  = lib.optionalString profiledCompiler "profiled";
+    in "${profiled}${bootstrap}");
 
   inherit
     (import ../common/strip-attributes.nix { inherit lib stdenv langJit; })
@@ -275,6 +294,8 @@ stdenv.mkDerivation ({
   passthru = {
     inherit langC langCC langObjC langObjCpp langAda langFortran langGo langD version;
     isGNU = true;
+    isFromBootstrapFiles = false;
+    inherit enableExternalBootstrap;
   };
 
   enableParallelBuilding = true;
@@ -305,5 +326,132 @@ stdenv.mkDerivation ({
   installTargets = "install-gcc install-target-libgcc";
 }
 
-// optionalAttrs (enableMultilib) { dontMoveLib64 = true; }
+// optionalAttrs (enableMultilib) { dontMoveLib64 = true; })
 )
+  [
+    (pkg: pkg.overrideAttrs (previousAttrs: optionalAttrs ((!langC) || langJit || enableLibGccOutput) {
+      # This is a separate phase because gcc assembles its phase scripts
+      # in bash instead of nix (we should fix that).
+      preFixupPhases = (previousAttrs.preFixupPhases or []) ++ [ "postPostInstallPhase" ];
+      postPostInstallPhase = lib.optionalString langJit ''
+        # this is to keep clang happy
+        mv $out/lib/gcc/${targetPlatform.config}/${version}/* $out/lib/gcc/
+        rmdir $out/lib/gcc/${targetPlatform.config}/${version}
+        rmdir $out/lib/gcc/${targetPlatform.config}
+      '' + lib.optionalString enableLibGccOutput ''
+        # eliminate false lib->out references
+        find $lib/lib/ -name \*.so\* -exec patchelf --shrink-rpath {} \; || true
+      '' + lib.optionalString (!langC) ''
+        # delete extra/unused builds of libgcc_s to avoid potential confusion:
+        rm -f $out/lib/libgcc_s.so*
+      '' + lib.optionalString enableLibGccOutput (''
+        # move libgcc from lib to its own output (libgcc)
+        mkdir -p $libgcc/lib
+        mv    $lib/lib/libgcc_s.so       $libgcc/lib/
+        mv    $lib/lib/libgcc_s.so.1     $libgcc/lib/
+        ln -s $libgcc/lib/libgcc_s.so   $lib/lib/
+        ln -s $libgcc/lib/libgcc_s.so.1 $lib/lib/
+      ''
+      #
+      # Nixpkgs ordinarily turns dynamic linking into pseudo-static linking:
+      # libraries are still loaded dynamically, exactly which copy of each
+      # library is loaded is permanently fixed at compile time (via RUNPATH).
+      # For libgcc_s we must revert to the "impure dynamic linking" style found
+      # in imperative software distributions for `libgcc_s`.  This is because
+      # `libgcc_s` calls `malloc()` and therefore has a `DT_NEEDED` for `libc`,
+      # which creates two problems:
+      #
+      #  1. A circular package dependency `glibc`<-`libgcc`<-`glibc`
+      #
+      #  2. According to the `-Wl,-rpath` flags added by Nixpkgs' `ld-wrapper`,
+      #     the two versions of `glibc` in the cycle above are actually
+      #     different packages.  The later one is compiled by this `gcc`, but
+      #     the earlier one was compiled by the compiler *that compiled* this
+      #     `gcc` (usually the bootstrapFiles).  In any event, the `glibc`
+      #     dynamic loader won't honor that specificity without namespaced
+      #     manual loads (`dlmopen()`).  Once a `libc` is present in the address
+      #     space of a process, that `libc` will be used to satisfy all
+      #     `DT_NEEDED`s for `libc`, regardless of `RUNPATH`s.
+      #
+      # So we wipe the RUNPATH:
+      #
+      + ''
+        patchelf --set-rpath "" $libgcc/lib/libgcc_s.so.1
+      '');
+      #
+      # Note: `patchelf --remove-rpath` up through (and possibly after) version
+      # 0.15.0 will leave the old RUNPATH string in the file where the reference
+      # scanner can still find it:
+      #
+      #   https://github.com/NixOS/patchelf/issues/453
+      #
+      # ...so we use `--set-rpath ""` instead.  We'll have to keep doing it this
+      # way even after that issue is fixed because we might be using the
+      # bootstrapFiles' copy of patchelf.
+      #
+      # That the patchelfing above is *not* effectively equivalent to copying
+      # `libgcc_s` into `glibc`'s outpath.  There is one minor and one major
+      # difference:
+      #
+      # 1. (Minor): multiple builds of `glibc` (say, with different
+      #    overrides or parameters) will all reference a single store
+      #    path:
+      #
+      #      /nix/store/xxx...xxx-gcc-libgcc/lib/libgcc_s.so.1
+      #
+      #    This many-to-one referrer relationship will be visible in the store's
+      #    dependency graph, and will be available to `nix-store -q` queries.
+      #    Copying `libgcc_s` into each of its referrers would lose that
+      #    information.
+      #
+      # 2. (Major): by referencing `libgcc_s.so.1`, rather than copying it, we
+      #    are still able to run `nix-store -qd` on it to find out how it got
+      #    built!  Most importantly, we can see from that deriver which compiler
+      #    was used to build it (or if it is part of the unpacked
+      #    bootstrap-files).  Copying `libgcc_s.so.1` from one outpath to
+      #    another eliminates the ability to make these queries.
+      #
+    }))
+
+    (pkg: pkg.overrideAttrs (previousAttrs: lib.optionalAttrs enableChecksum {
+      # This is a separate phase because gcc assembles its phase scripts
+      # in bash instead of nix (we should fix that).
+      preFixupPhases = (previousAttrs.preFixupPhases or []) ++ [ "postInstallSaveChecksumPhase" ];
+      #
+      # gcc uses an auxiliary utility `genchecksum` to md5-hash (most of) its
+      # `.o` and `.a` files prior to linking (in case the linker is
+      # nondeterministic).  Since we want to compare across gccs built from two
+      # separate derivations, we wrap `genchecksum` with a `nuke-references`
+      # call.  We also stash copies of the inputs to `genchecksum` in
+      # `$checksum/inputs/` -- this is extremely helpful for debugging since
+      # it's hard to get Nix to not delete the $NIX_BUILD_TOP of a successful
+      # build.
+      #
+      postInstallSaveChecksumPhase = ''
+        mv gcc/build/genchecksum gcc/build/.genchecksum-wrapped
+        cat > gcc/build/genchecksum <<\EOF
+        #!/bin/sh
+        ${nukeReferences}/bin/nuke-refs $@
+        for INPUT in "$@"; do install -Dt $INPUT $checksum/inputs/; done
+        exec build/.genchecksum-wrapped $@
+        EOF
+        chmod +x gcc/build/genchecksum
+        rm gcc/*-checksum.*
+        make -C gcc cc1-checksum.o cc1plus-checksum.o
+        install -Dt $checksum/checksums/ gcc/cc*-checksum.o
+      '';
+    }))
+    # the plugins reference $out, so we can't put them in $lib
+    (pkg: pkg.overrideAttrs (previousAttrs: lib.optionalAttrs (enableExternalBootstrap && enablePlugin) {
+      # This is a separate phase because gcc assembles its phase scripts
+      # in bash instead of nix (we should fix that).
+      preFixupPhases = (previousAttrs.preFixupPhases or []) ++ [ "postInstallPluginPhase" ];
+      postInstallPluginPhase =
+        let path = "lib/gcc/${targetPlatform.config}/${previousAttrs.version}/"; in ''
+          if [ -e "$lib/${path}/plugin" ]; then
+            mkdir -p $out/${path}
+            mv $lib/${path}/plugin $out/${path}/plugin
+          fi
+        '';
+    }))
+  ]
diff --git a/pkgs/development/compilers/gcc/9/default.nix b/pkgs/development/compilers/gcc/9/default.nix
index 248a92a2965a..0aef025587ea 100644
--- a/pkgs/development/compilers/gcc/9/default.nix
+++ b/pkgs/development/compilers/gcc/9/default.nix
@@ -267,6 +267,7 @@ stdenv.mkDerivation ({
   passthru = {
     inherit langC langCC langObjC langObjCpp langAda langFortran langGo langD version;
     isGNU = true;
+    isFromBootstrapFiles = false;
   };
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index 25e59148440a..478c22f165de 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -11,6 +11,7 @@
 , enableLTO
 , enableMultilib
 , enablePlugin
+, enableGdbPlugin ? enablePlugin  # "Libcc1 is the GCC cc1 plugin for the GDB debugger"
 , enableShared
 
 , langC
@@ -23,8 +24,12 @@
 , langObjC
 , langObjCpp
 , langJit
+, enableInternalBootstrap
+  ? (with stdenv; targetPlatform == hostPlatform && hostPlatform == buildPlatform)
+    && throw "please specify enableInternalBootstrap explicitly for native builds"
 }:
 
+assert enableGdbPlugin -> enablePlugin;
 assert cloog != null -> lib.versionOlder version "5";
 assert langJava -> lib.versionOlder version "7";
 
@@ -172,9 +177,8 @@ let
       then ["--enable-multilib" "--disable-libquadmath"]
       else ["--disable-multilib"])
     ++ lib.optional (!enableShared) "--disable-shared"
-    ++ [
-      (lib.enableFeature enablePlugin "plugin")
-    ]
+    ++ [ (lib.enableFeature enablePlugin "plugin") ]
+    ++ [ (lib.enableFeature enableGdbPlugin "libcc1") ]
 
     # Support -m32 on powerpc64le/be
     ++ lib.optional (targetPlatform.system == "powerpc64le-linux")
@@ -215,7 +219,7 @@ let
     # TODO: aarch64-darwin has clang stdenv and its arch and cpu flag values are incompatible with gcc
     ++ lib.optionals (!(stdenv.isDarwin && stdenv.isAarch64)) (import ../common/platform-flags.nix { inherit (stdenv)  targetPlatform; inherit lib; })
     ++ lib.optionals (targetPlatform != hostPlatform) crossConfigureFlags
-    ++ lib.optional (targetPlatform != hostPlatform) "--disable-bootstrap"
+    ++ lib.optional (!enableInternalBootstrap) "--disable-bootstrap"
 
     # Platform-specific flags
     ++ lib.optional (targetPlatform == hostPlatform && targetPlatform.isx86_32) "--with-arch=${stdenv.hostPlatform.parsed.cpu.name}"
@@ -240,6 +244,9 @@ let
     ++ lib.optionals (langD) [
       "--with-target-system-zlib=yes"
     ]
+    # stdenv's setOutputFlags puts libexec in $lib; we need it in
+    # $out to prevent circular references between $lib and $out
+    ++ [ "--libexecdir=${builtins.placeholder "out"}/libexec" ]
   ;
 
 in configureFlags
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 780a3e091daf..3f84ac2be5d1 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -178,7 +178,11 @@ stdenv.mkDerivation ({
   };
 
   # Used by libgcc, elf-header, and others to determine ABI
-  passthru = { inherit version; minorRelease = version; };
+  passthru = {
+    inherit version;
+    minorRelease = version;
+    isFromBootstrapFiles = false;
+  };
 }
 
 // (removeAttrs args [ "withLinuxHeaders" "withGd" ]) //
diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
index 9193404d0123..3e7e33fb39fd 100644
--- a/pkgs/development/libraries/glibc/default.nix
+++ b/pkgs/development/libraries/glibc/default.nix
@@ -4,6 +4,7 @@
 , withGd ? false
 , withLibcrypt? false
 , buildPackages
+, enableCopyLibGccHack ? !stdenv.enableGccExternalBootstrapForStdenv or false
 }:
 
 let
@@ -14,10 +15,12 @@ let
   ];
 in
 
+lib.pipe
 (callPackage ./common.nix { inherit stdenv; } {
   inherit withLinuxHeaders withGd profilingLibraries withLibcrypt;
   pname = "glibc" + lib.optionalString withGd "-gd";
-}).overrideAttrs(previousAttrs: {
+}) [
+  (pkg: pkg.overrideAttrs(previousAttrs: {
 
     # Note:
     # Things you write here override, and do not add to,
@@ -64,18 +67,46 @@ in
         ])
       ]);
 
-    # When building glibc from bootstrap-tools, we need libgcc_s at RPATH for
-    # any program we run, because the gcc will have been placed at a new
-    # store path than that determined when built (as a source for the
-    # bootstrap-tools tarball)
-    # Building from a proper gcc staying in the path where it was installed,
-    # libgcc_s will now be at {gcc}/lib, and gcc's libgcc will be found without
-    # any special hack.
-    # TODO: remove this hack. Things that rely on this hack today:
-    # - dejagnu: during linux bootstrap tcl SIGSEGVs
-    # - clang-wrapper in cross-compilation
-    # Last attempt: https://github.com/NixOS/nixpkgs/pull/36948
-    preInstall = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
+    # glibc needs to `dlopen()` `libgcc_s.so` (see `preInstall` phase below for
+    # why) but does not link against it.  Furthermore, glibc doesn't use the
+    # ordinary `dlopen()` call to do this; instead it uses one which ignores
+    # most paths:
+    #
+    #   https://sourceware.org/legacy-ml/libc-help/2013-11/msg00026.html
+    #
+    # In order to get it to not ignore `libgcc_s.so`, we have to add its path to
+    # `user-defined-trusted-dirs`:
+    #
+    #   https://sourceware.org/git/?p=glibc.git;a=blob;f=elf/Makefile;h=b509b3eada1fb77bf81e2a0ca5740b94ad185764#l1355
+    #
+    # Conveniently, this will also inform Nix of the fact that glibc depends on
+    # gcc.libgcc, since the path will be embedded in the resulting binary.
+    #
+    makeFlags =
+      (previousAttrs.makeFlags or [])
+      ++ lib.optionals (!enableCopyLibGccHack && stdenv.cc.cc?libgcc) [
+        "user-defined-trusted-dirs=${stdenv.cc.cc.libgcc}/lib"
+      ];
+
+    # Since glibc commit 9d79e0377b08773ec4f7ec38479b1563606f7ef7, Any program
+    # which calls `pthread_cancel()` or `pthread_exit()` must be able to
+    # `dlopen("libgcc_s.so")`.  If it cannot, `glibc` will abort the process.
+    # Earlier versions of `glibc` did not require `libgcc_s.so`.  These two
+    # functions are used very infrequently -- the most notable user is `libtcl`
+    # via `expect`.
+    #
+    # Why does `glibc` need `libgcc_s.so` in order to do this?
+    #
+    # Thread cancellation can be either deferred (the default) or asynchronous.
+    # Implementing asynchronous thread cancellation requires cooperation from the
+    # compiler that go beyond the C ABI -- usually stack-unwinding capabilities.
+    # I was unable to find any software in nixpkgs that uses asynchronous thread
+    # cancellation.  From `man 3 pthread_setcanceltype`: "Setting the
+    # cancelability type to PTHREAD_CANCEL_ASYNCHRONOUS is rarely useful".  In
+    # spite of this, `glibc` chose to remove the existing compiler-independent
+    # routine for deferred thread cancellation.
+    #
+    preInstall = lib.optionalString (enableCopyLibGccHack && stdenv.hostPlatform == stdenv.buildPlatform) ''
       if [ -f ${lib.getLib stdenv.cc.cc}/lib/libgcc_s.so.1 ]; then
           mkdir -p $out/lib
           cp ${lib.getLib stdenv.cc.cc}/lib/libgcc_s.so.1 $out/lib/libgcc_s.so.1
@@ -162,6 +193,15 @@ in
 
     separateDebugInfo = true;
 
-  meta = (previousAttrs.meta or {}) // { description = "The GNU C Library"; };
-})
+    meta = (previousAttrs.meta or {}) // { description = "The GNU C Library"; };
+  }))
+
+  (pkg: pkg.overrideAttrs (previousAttrs: {
+    passthru = (previousAttrs.passthru or {}) // {
+      isFromBootstrapTools = false;
+    } // lib.optionalAttrs (!enableCopyLibGccHack && stdenv.cc.cc?libgcc) {
+      inherit (stdenv.cc.cc) libgcc;
+    };
+  }))
+]
 
diff --git a/pkgs/development/libraries/gmp/6.x.nix b/pkgs/development/libraries/gmp/6.x.nix
index 7857bfa0e355..5c1ad9df4769 100644
--- a/pkgs/development/libraries/gmp/6.x.nix
+++ b/pkgs/development/libraries/gmp/6.x.nix
@@ -26,7 +26,10 @@ let self = stdenv.mkDerivation rec {
   # maybe let ghc use a version with *.so shared with rest of nixpkgs and *.a added
   # - see #5855 for related discussion
   outputs = [ "out" "dev" "info" ];
-  passthru.static = self.out;
+  passthru = {
+    static = self.out;
+    isFromBootstrapFiles = false;
+  };
 
   strictDeps = true;
   depsBuildBuild = [ buildPackages.stdenv.cc ];
diff --git a/pkgs/development/libraries/isl/generic.nix b/pkgs/development/libraries/isl/generic.nix
index 039d7138278b..67836c527f5d 100644
--- a/pkgs/development/libraries/isl/generic.nix
+++ b/pkgs/development/libraries/isl/generic.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation {
 
   enableParallelBuilding = true;
 
+  passthru.isFromBootstrapFiles = false;
   meta = {
     homepage = "https://libisl.sourceforge.io/";
     license = lib.licenses.lgpl21;
diff --git a/pkgs/development/libraries/libmpc/default.nix b/pkgs/development/libraries/libmpc/default.nix
index 481f12e17526..23126cf2db3c 100644
--- a/pkgs/development/libraries/libmpc/default.nix
+++ b/pkgs/development/libraries/libmpc/default.nix
@@ -38,4 +38,5 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.all;
     maintainers = [ ];
   };
+  passthru.isFromBootstrapFiles = false;
 }
diff --git a/pkgs/development/libraries/mpfr/default.nix b/pkgs/development/libraries/mpfr/default.nix
index e0a33e27c12c..6dc8cf095fcb 100644
--- a/pkgs/development/libraries/mpfr/default.nix
+++ b/pkgs/development/libraries/mpfr/default.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation rec {
           pcregrep -o1 '<title>GNU MPFR version ([0-9.]+)</title>')"
       update-source-version ${pname} "$new_version"
     '';
+    isFromBootstrapFiles = false;
   };
 
   meta = {
diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index 0d7e12a51fb1..8c669a0ac8d1 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -248,6 +248,7 @@ stdenv.mkDerivation (finalAttrs: {
     # (around PLUGINS) for cases that support or not support plugins.
     # No platform specific filters yet here.
     hasPluginAPI = enableGold;
+    isFromBootstrapFiles = false;
   };
 
   meta = with lib; {
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 5c7dfcceec64..85381de701b9 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -93,6 +93,7 @@
   files = archLookupTable.${localSystem.system} or (if getCompatibleTools != null then getCompatibleTools
     else (abort "unsupported platform for the pure Linux stdenv"));
   in files
+, enableGccExternalBootstrapForStdenv ? true
 }:
 
 assert crossSystem == localSystem;
@@ -100,6 +101,23 @@ assert crossSystem == localSystem;
 let
   inherit (localSystem) system;
 
+  isFromNixpkgs = pkg: !(isFromBootstrapFiles pkg);
+  isFromBootstrapFiles =
+    pkg: pkg.passthru.isFromBootstrapFiles
+      or (throw "${pkg.name} from ${pkg.stdenv.name} is missing passthru.isFromBootstrapFiles attribute");
+  isBuiltByNixpkgsCompiler =
+    pkg: isFromNixpkgs pkg && isFromNixpkgs pkg.stdenv.cc;
+  isBuiltByBootstrapFilesCompiler =
+    pkg: isFromNixpkgs pkg && isFromBootstrapFiles pkg.stdenv.cc;
+
+  commonGccOverrides = {
+    enableExternalBootstrap = enableGccExternalBootstrapForStdenv;
+    # Use a deterministically built compiler
+    # see https://github.com/NixOS/nixpkgs/issues/108475 for context
+    reproducibleBuild = true;
+    profiledCompiler = false;
+  };
+
   commonPreHook =
     ''
       export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
@@ -117,16 +135,14 @@ let
 
 
   # Download and unpack the bootstrap tools (coreutils, GCC, Glibc, ...).
-  bootstrapTools = import (if localSystem.libc == "musl" then ./bootstrap-tools-musl else ./bootstrap-tools) {
+  bootstrapTools = (import (if localSystem.libc == "musl" then ./bootstrap-tools-musl else ./bootstrap-tools) {
     inherit system bootstrapFiles;
-    extraAttrs = lib.optionalAttrs
-      config.contentAddressedByDefault
-      {
-        __contentAddressed = true;
-        outputHashAlgo = "sha256";
-        outputHashMode = "recursive";
-      };
-  };
+    extraAttrs = lib.optionalAttrs config.contentAddressedByDefault {
+      __contentAddressed = true;
+      outputHashAlgo = "sha256";
+      outputHashMode = "recursive";
+    };
+  }) // { passthru.isFromBootstrapFiles = true; };
 
   getLibc = stage: stage.${localSystem.libc};
 
@@ -177,7 +193,12 @@ let
           stdenvNoCC = prevStage.ccWrapperStdenv;
         };
 
-        overrides = self: super: (overrides self super) // { fetchurl = thisStdenv.fetchurlBoot; };
+        overrides = self: super: {
+          inherit (prevStage) perl;  # only build perl *once*
+        } // (overrides self super) // {
+          fetchurl = thisStdenv.fetchurlBoot;
+        };
+        extraAttrs = { inherit enableGccExternalBootstrapForStdenv; };
       };
 
     in {
@@ -186,12 +207,13 @@ let
     };
 
 in
-
+  assert bootstrapTools.passthru.isFromBootstrapFiles;  # sanity check
 [
 
   ({}: {
     __raw = true;
 
+    stdenv = { inherit enableGccExternalBootstrapForStdenv; };
     gcc-unwrapped = null;
     binutils = null;
     coreutils = null;
@@ -201,8 +223,6 @@ in
   # Build a dummy stdenv with no GCC or working fetchurl.  This is
   # because we need a stdenv to build the GCC wrapper and fetchurl.
   #
-  # resulting stage0 stdenv:
-  # - coreutils, binutils, glibc, gcc: from bootstrapFiles
   (prevStage: stageFun prevStage {
     name = "bootstrap-stage0";
 
@@ -220,7 +240,7 @@ in
       ${localSystem.libc} = self.stdenv.mkDerivation {
         pname = "bootstrap-stage0-${localSystem.libc}";
         strictDeps = true;
-        version = "bootstrap";
+        version = "bootstrapFiles";
         enableParallelBuilding = true;
         buildCommand = ''
           mkdir -p $out
@@ -230,6 +250,7 @@ in
         '' + lib.optionalString (localSystem.libc == "musl") ''
           ln -s ${bootstrapTools}/include-libc $out/include
         '';
+        passthru.isFromBootstrapFiles = true;
       };
       gcc-unwrapped = bootstrapTools;
       binutils = import ../../build-support/bintools-wrapper {
@@ -258,10 +279,14 @@ in
   # If we ever need to use a package from more than one stage back, we
   # simply re-export those packages in the middle stage(s) using the
   # overrides attribute and the inherit syntax.
-  #
-  # resulting stage1 stdenv:
-  # - coreutils, binutils, glibc, gcc: from bootstrapFiles
-  (prevStage: stageFun prevStage {
+  (prevStage:
+    # previous stage0 stdenv:
+    assert isFromBootstrapFiles prevStage.binutils;
+    assert isFromBootstrapFiles prevStage."${localSystem.libc}";
+    assert isFromBootstrapFiles prevStage.gcc-unwrapped;
+    assert isFromBootstrapFiles prevStage.coreutils;
+    assert isFromBootstrapFiles prevStage.gnugrep;
+    stageFun prevStage {
     name = "bootstrap-stage1";
 
     # Rebuild binutils to use from stage2 onwards.
@@ -281,17 +306,61 @@ in
       # won't be included in the final stdenv and won't be exported to
       # top-level pkgs as an override either.
       perl = super.perl.override { enableThreading = false; enableCrypt = false; };
+    } // lib.optionalAttrs (enableGccExternalBootstrapForStdenv) {
+      inherit (prevStage) binutils;
     };
   })
 
+] ++ lib.optionals enableGccExternalBootstrapForStdenv [
+
+  # First rebuild of gcc; this is linked against all sorts of junk
+  # from the bootstrap-files, but we only care about the code that
+  # this compiler *emits*.  The `gcc` binary produced in this stage
+  # is not part of the final stdenv.
+  (prevStage:
+    assert isBuiltByBootstrapFilesCompiler prevStage.binutils-unwrapped;
+    assert            isFromBootstrapFiles prevStage."${localSystem.libc}";
+    assert            isFromBootstrapFiles prevStage.gcc-unwrapped;
+    assert            isFromBootstrapFiles prevStage.coreutils;
+    assert            isFromBootstrapFiles prevStage.gnugrep;
+    stageFun prevStage {
+      name = "bootstrap-stage-xgcc";
+      overrides = final: prev: lib.optionalAttrs enableGccExternalBootstrapForStdenv {
+        inherit (prevStage) ccWrapperStdenv coreutils gnugrep gettext bison texinfo zlib gnum4;
+        patchelf = bootstrapTools;
+        ${localSystem.libc} = getLibc prevStage;
+        gmp      = prev.gmp.override { cxx = false; };
+        gcc-unwrapped =
+          (prev.gcc-unwrapped.override (commonGccOverrides // {
+            enablePlugin = false;
+          })).overrideAttrs (a: {
+            # The most logical name for this package would be something like
+            # "gcc-stage1".  Unfortunately "stage" is already reserved for the
+            # layers of stdenv, so using "stage" in the name of this package
+            # would cause massive confusion.
+            #
+            # Gcc calls its "stage1" compiler `xgcc` (--disable-bootstrap results
+            # in `xgcc` being copied to $prefix/bin/gcc).  So we imitate that.
+            #
+            pname = "x${a.pname}";
+          });
+      };
+    })
+
+] ++ [
 
   # 2nd stdenv that contains our own rebuilt binutils and is used for
   # compiling our own Glibc.
   #
-  # resulting stage2 stdenv:
-  # - coreutils, glibc, gcc: from bootstrapFiles
-  # - binutils: from nixpkgs, built by bootstrapFiles toolchain
-  (prevStage: stageFun prevStage {
+  (prevStage:
+    # previous stage1 stdenv:
+    assert                                         isBuiltByBootstrapFilesCompiler prevStage.binutils-unwrapped;
+    assert                                                    isFromBootstrapFiles prevStage."${localSystem.libc}";
+    assert !enableGccExternalBootstrapForStdenv ->            isFromBootstrapFiles prevStage.gcc-unwrapped;
+    assert  enableGccExternalBootstrapForStdenv -> isBuiltByBootstrapFilesCompiler prevStage.gcc-unwrapped;
+    assert                                                    isFromBootstrapFiles prevStage.coreutils;
+    assert                                                    isFromBootstrapFiles prevStage.gnugrep;
+    stageFun prevStage {
     name = "bootstrap-stage2";
 
     overrides = self: super: {
@@ -334,6 +403,7 @@ in
         bintools = self.stdenvNoCC.mkDerivation {
           pname = prevStage.bintools.bintools.pname + "-patchelfed-ld";
           inherit (prevStage.bintools.bintools) version;
+          passthru = { inherit (prevStage.bintools.passthru) isFromBootstrapFiles; };
           enableParallelBuilding = true;
           dontUnpack = true;
           dontBuild = true;
@@ -349,6 +419,8 @@ in
           '';
         };
       };
+    } // lib.optionals enableGccExternalBootstrapForStdenv {
+      inherit (prevStage) gettext texinfo which;
     };
 
     # `libtool` comes with obsolete config.sub/config.guess that don't recognize Risc-V.
@@ -360,36 +432,70 @@ in
   # Construct a third stdenv identical to the 2nd, except that this
   # one uses the rebuilt Glibc from stage2.  It still uses the recent
   # binutils and rest of the bootstrap tools, including GCC.
-  #
-  # resulting stage3 stdenv:
-  # - coreutils, gcc: from bootstrapFiles
-  # - glibc, binutils: from nixpkgs, built by bootstrapFiles toolchain
-  (prevStage: stageFun prevStage {
+  (prevStage:
+    # previous stage2 stdenv:
+    assert !enableGccExternalBootstrapForStdenv -> isBuiltByBootstrapFilesCompiler prevStage.binutils-unwrapped;
+    assert  enableGccExternalBootstrapForStdenv ->        isBuiltByNixpkgsCompiler prevStage.binutils-unwrapped;
+    assert !enableGccExternalBootstrapForStdenv -> isBuiltByBootstrapFilesCompiler prevStage.${localSystem.libc};
+    assert  enableGccExternalBootstrapForStdenv ->        isBuiltByNixpkgsCompiler prevStage.${localSystem.libc};
+    assert !enableGccExternalBootstrapForStdenv ->            isFromBootstrapFiles prevStage.gcc-unwrapped;
+    assert  enableGccExternalBootstrapForStdenv -> isBuiltByBootstrapFilesCompiler prevStage.gcc-unwrapped;
+    assert                                                    isFromBootstrapFiles prevStage.coreutils;
+    assert                                                    isFromBootstrapFiles prevStage.gnugrep;
+    assert  enableGccExternalBootstrapForStdenv -> lib.all isBuiltByNixpkgsCompiler (with prevStage; [ gmp isl_0_20 libmpc mpfr ]);
+    stageFun prevStage {
     name = "bootstrap-stage3";
 
     overrides = self: super: rec {
       inherit (prevStage)
         ccWrapperStdenv
-        binutils coreutils gnugrep gettext
-        perl patchelf linuxHeaders gnum4 bison libidn2 libunistring;
+        binutils coreutils gnugrep patchelf
+        perl linuxHeaders gnum4 bison libidn2 libunistring;
+      } // lib.optionalAttrs (enableGccExternalBootstrapForStdenv) {
+        inherit (prevStage) gettext libxcrypt;
+        # We build a special copy of libgmp which doesn't use libstdc++, because
+        # xgcc++'s libstdc++ references the bootstrap-files (which is what
+        # compiles xgcc++).
+        gmp = super.gmp.override { cxx = false; };
+      } // {
       ${localSystem.libc} = getLibc prevStage;
-      gcc-unwrapped =
+      gcc-unwrapped = (super.gcc-unwrapped.override (commonGccOverrides // {
+        enableLibGccOutput = enableGccExternalBootstrapForStdenv;
+      } // lib.optionalAttrs enableGccExternalBootstrapForStdenv {
+        inherit (prevStage) which;
+        # It appears that the g++ build process links libcc1
+        # (which is not a g++ plugin; it is a gdb plugin)
+        # against the libstdc++ from the compiler that *built*
+        # g++, not the libstdc++ which was just built.  This
+        # causes a reference:
+        #
+        #   stdenv <- gcc-lib <- xgcc-lib <- bootstrap-files
+        #
+        # For now, anybody who is using the libcc1 plugin for
+        # gdb will need to build an extra compiler.  The
+        # long-term solution is to make libcc1 a separate
+        # derivation from gcc, rather than part of gcc's lib
+        # output (I want to do this for quite a few of
+        # gcc-lib's bits and pieces).
+        #
+        enableGdbPlugin = false;
+      } // lib.optionalAttrs (!enableGccExternalBootstrapForStdenv) (
         let makeStaticLibrariesAndMark = pkg:
               lib.makeOverridable (pkg.override { stdenv = self.makeStaticLibraries self.stdenv; })
                 .overrideAttrs (a: { pname = "${a.pname}-stage3"; });
-        in super.gcc-unwrapped.override {
-        # Link GCC statically against GMP etc.  This makes sense because
-        # these builds of the libraries are only used by GCC, so it
-        # reduces the size of the stdenv closure.
-        gmp = makeStaticLibrariesAndMark super.gmp;
-        mpfr = makeStaticLibrariesAndMark super.mpfr;
-        libmpc = makeStaticLibrariesAndMark super.libmpc;
-        isl = makeStaticLibrariesAndMark super.isl_0_20;
-        # Use a deterministically built compiler
-        # see https://github.com/NixOS/nixpkgs/issues/108475 for context
-        reproducibleBuild = true;
-        profiledCompiler = false;
-      };
+        in {
+          # Link GCC statically against GMP etc.  This makes sense because
+          # these builds of the libraries are only used by GCC, so it
+          # reduces the size of the stdenv closure.
+          gmp = makeStaticLibrariesAndMark super.gmp;
+          mpfr = makeStaticLibrariesAndMark super.mpfr;
+          libmpc = makeStaticLibrariesAndMark super.libmpc;
+          isl = makeStaticLibrariesAndMark super.isl_0_20;
+        })
+      )).overrideAttrs (a: {
+        # so we can add them to allowedRequisites below
+        passthru = a.passthru // { inherit (self) gmp mpfr libmpc isl; };
+      });
     };
     extraNativeBuildInputs = [ prevStage.patchelf ] ++
       # Many tarballs come with obsolete config.sub/config.guess that don't recognize aarch64.
@@ -401,17 +507,25 @@ in
   # Construct a fourth stdenv that uses the new GCC.  But coreutils is
   # still from the bootstrap tools.
   #
-  # resulting stage4 stdenv:
-  # - coreutils: from bootstrapFiles
-  # - glibc, binutils: from nixpkgs, built by bootstrapFiles toolchain
-  # - gcc: from nixpkgs, built by bootstrapFiles toolchain. Can assume
-  #        it has almost no code from bootstrapTools as gcc bootstraps
-  #        internally. The only exceptions are crt files from glibc
-  #        built by bootstrapTools used to link executables and libraries,
-  #        and the bootstrapTools-built, statically-linked
-  #        lib{mpfr,mpc,gmp,isl}.a which are linked into the final gcc
-  #        (see commit cfde88976ba4cddd01b1bb28b40afd12ea93a11d).
-  (prevStage: stageFun prevStage {
+  (prevStage:
+    # previous stage3 stdenv:
+    assert !enableGccExternalBootstrapForStdenv -> isBuiltByBootstrapFilesCompiler prevStage.binutils-unwrapped;
+    assert  enableGccExternalBootstrapForStdenv ->        isBuiltByNixpkgsCompiler prevStage.binutils-unwrapped;
+    assert !enableGccExternalBootstrapForStdenv -> isBuiltByBootstrapFilesCompiler prevStage.${localSystem.libc};
+    assert  enableGccExternalBootstrapForStdenv ->        isBuiltByNixpkgsCompiler prevStage.${localSystem.libc};
+    assert !enableGccExternalBootstrapForStdenv -> isBuiltByBootstrapFilesCompiler prevStage.gcc-unwrapped;
+    assert  enableGccExternalBootstrapForStdenv ->        isBuiltByNixpkgsCompiler prevStage.gcc-unwrapped;
+    assert                                                    isFromBootstrapFiles prevStage.coreutils;
+    assert                                                    isFromBootstrapFiles prevStage.gnugrep;
+    # If !enableGccExternalBootstrapForStdenv:
+    # Can assume prevStage.gcc-unwrapped has almost no code from
+    # bootstrapTools as gcc bootstraps internally. The only
+    # exceptions are crt files from glibc built bybootstrapTools
+    # used to link executables and libraries, and the
+    # bootstrapTools-built, statically-linked
+    # lib{mpfr,mpc,gmp,isl}.a which are linked into the final gcc
+    # (see commit cfde88976ba4cddd01b1bb28b40afd12ea93a11d).
+    stageFun prevStage {
     name = "bootstrap-stage4";
 
     overrides = self: super: {
@@ -421,6 +535,7 @@ in
       # other purposes (binutils and top-level pkgs) too.
       inherit (prevStage) gettext gnum4 bison perl texinfo zlib linuxHeaders libidn2 libunistring;
       ${localSystem.libc} = getLibc prevStage;
+
       binutils = super.binutils.override {
         # Don't use stdenv's shell but our own
         shell = self.bash + "/bin/bash";
@@ -430,10 +545,12 @@ in
         };
       };
 
+    } // lib.optionalAttrs (!enableGccExternalBootstrapForStdenv) {
       # force gmp to rebuild so we have the option of dynamically linking
       # libgmp without creating a reference path from:
       #   stage5.gcc -> stage4.coreutils -> stage3.glibc -> bootstrap
       gmp = lib.makeOverridable (super.gmp.override { stdenv = self.stdenv; }).overrideAttrs (a: { pname = "${a.pname}-stage4"; });
+    } // {
 
       # To allow users' overrides inhibit dependencies too heavy for
       # bootstrap, like guile: https://github.com/NixOS/nixpkgs/issues/181188
@@ -468,17 +585,17 @@ in
   # dependency (`nix-store -qR') on bootstrapTools or the first
   # binutils built.
   #
-  # resulting stage5 (final) stdenv:
-  # - coreutils, binutils: from nixpkgs, built by nixpkgs toolchain
-  # - glibc: from nixpkgs, built by bootstrapFiles toolchain
-  # - gcc: from nixpkgs, built by bootstrapFiles toolchain. Can assume
-  #        it has almost no code from bootstrapTools as gcc bootstraps
-  #        internally. The only exceptions are crt files from glibc
-  #        built by bootstrapTools used to link executables and libraries,
-  #        and the bootstrapTools-built, statically-linked
-  #        lib{mpfr,mpc,gmp,isl}.a which are linked into the final gcc
-  #        (see commit cfde88976ba4cddd01b1bb28b40afd12ea93a11d).
-  (prevStage: {
+  (prevStage:
+    # previous stage4 stdenv; see stage3 comment regarding gcc,
+    # which applies here as well.
+    assert                                                isBuiltByNixpkgsCompiler prevStage.binutils-unwrapped;
+    assert !enableGccExternalBootstrapForStdenv -> isBuiltByBootstrapFilesCompiler prevStage.${localSystem.libc};
+    assert  enableGccExternalBootstrapForStdenv ->        isBuiltByNixpkgsCompiler prevStage.${localSystem.libc};
+    assert !enableGccExternalBootstrapForStdenv -> isBuiltByBootstrapFilesCompiler prevStage.gcc-unwrapped;
+    assert  enableGccExternalBootstrapForStdenv ->        isBuiltByNixpkgsCompiler prevStage.gcc-unwrapped;
+    assert                                                isBuiltByNixpkgsCompiler prevStage.coreutils;
+    assert                                                isBuiltByNixpkgsCompiler prevStage.gnugrep;
+    {
     inherit config overlays;
     stdenv = import ../generic rec {
       name = "stdenv-linux";
@@ -507,6 +624,7 @@ in
       extraAttrs = {
         inherit bootstrapTools;
         shellPackage = prevStage.bash;
+        inherit enableGccExternalBootstrapForStdenv;
       };
 
       disallowedRequisites = [ bootstrapTools.out ];
@@ -525,11 +643,15 @@ in
           )
         # More complicated cases
         ++ (map (x: getOutput x (getLibc prevStage)) [ "out" "dev" "bin" ] )
-        ++  [ /*propagated from .dev*/ linuxHeaders
-            binutils gcc gcc.cc gcc.cc.lib gcc.expand-response-params
+        ++  [ linuxHeaders # propagated from .dev
+            binutils gcc gcc.cc gcc.cc.lib gcc.expand-response-params (gcc.cc.libgcc or null) (glibc.passthru.libgcc or null)
           ]
-          ++ lib.optionals (!localSystem.isx86 || localSystem.libc == "musl")
-            [ prevStage.updateAutotoolsGnuConfigScriptsHook prevStage.gnu-config ];
+        ++ lib.optionals (!localSystem.isx86 || localSystem.libc == "musl")
+          [ prevStage.updateAutotoolsGnuConfigScriptsHook prevStage.gnu-config ]
+        ++ lib.optionals enableGccExternalBootstrapForStdenv (with gcc-unwrapped.passthru; [
+          gmp libmpc mpfr isl
+        ])
+      ;
 
       overrides = self: super: {
         inherit (prevStage)
@@ -554,4 +676,18 @@ in
     };
   })
 
+
+  # This "no-op" stage is just a place to put the assertions about stage5.
+  (prevStage:
+    # previous stage5 stdenv; see stage3 comment regarding gcc,
+    # which applies here as well.
+    assert                                                isBuiltByNixpkgsCompiler prevStage.binutils-unwrapped;
+    assert !enableGccExternalBootstrapForStdenv -> isBuiltByBootstrapFilesCompiler prevStage.${localSystem.libc};
+    assert  enableGccExternalBootstrapForStdenv ->        isBuiltByNixpkgsCompiler prevStage.${localSystem.libc};
+    assert !enableGccExternalBootstrapForStdenv -> isBuiltByBootstrapFilesCompiler prevStage.gcc-unwrapped;
+    assert  enableGccExternalBootstrapForStdenv ->        isBuiltByNixpkgsCompiler prevStage.gcc-unwrapped;
+    assert                                                isBuiltByNixpkgsCompiler prevStage.coreutils;
+    assert                                                isBuiltByNixpkgsCompiler prevStage.gnugrep;
+    { inherit (prevStage) config overlays stdenv; })
+
 ]
diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
index bad6eb7ba7aa..089a9fb92e01 100644
--- a/pkgs/test/stdenv/default.nix
+++ b/pkgs/test/stdenv/default.nix
@@ -96,7 +96,7 @@ let
 
 in
 
-{
+rec {
   # tests for hooks in `stdenv.defaultNativeBuildInputs`
   hooks = lib.recurseIntoAttrs (import ./hooks.nix { stdenv = bootStdenv; pkgs = earlyPkgs; });
 
@@ -273,4 +273,53 @@ in
       };
 
   };
+
+  # This test *must* be run prior to releasing any build of either stdenv or the
+  # gcc that it exports!  This check should also be part of CI for any PR that
+  # causes a rebuild of `stdenv.cc`.
+  #
+  # When we used gcc's internal bootstrap it did this check as part of (and
+  # serially with) the gcc derivation.  Now that we bootstrap externally this
+  # check can be done in parallel with any/all of stdenv's referrers.  But we
+  # must remember to do the check.
+  #
+  gcc-stageCompare =
+    assert stdenv.cc.isGNU;
+    assert !(stdenv.enableGccExternalBootstrapForStdenv or false)
+            -> throw "gcc-stageCompare can only be used with externally-bootstrapped gcc";
+    with pkgs;
+    # rebuild gcc using the "final" stdenv
+    let gcc-stageCompare = (gcc-unwrapped.override {
+          reproducibleBuild = true;
+          profiledCompiler = false;
+          stdenv = overrideCC stdenv (wrapCCWith {
+            cc = stdenv.cc;
+          });
+        }).overrideAttrs(_: {
+          NIX_OUTPATH_USED_AS_RANDOM_SEED = stdenv.cc.cc.out;
+        });
+    in stdenv.mkDerivation {
+      name = "gcc-stageCompare";
+      inherit (gcc-unwrapped) version;
+      dontUnpack = true;
+      dontBuild = true;
+      dontFixup = true;
+      doCheck = true;
+      installPhase = ''
+        runHook preInstall
+        touch $out
+        runHook postInstall
+      '';
+      checkPhase = ''
+        runHook preCheck
+        diff -sr ${pkgs.gcc-unwrapped.checksum}/checksums ${gcc-stageCompare.checksum}/checksums
+        runHook postCheck
+      '';
+    };
+
+  # because "OfBorg @build" doesn't have any way to restrict which
+  # platforms are built upon...
+  gcc-stageCompare-onRelevantPlatforms =
+    lib.optional (stdenv.enableGccExternalBootstrapForStdenv or false)
+      gcc-stageCompare;
 }
diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index a89621e8fe5f..771a83a723f0 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -169,6 +169,8 @@ stdenv.mkDerivation rec {
     rm -r "$out/share"
   '';
 
+  passthru.isFromBootstrapFiles = false;
+
   meta = with lib; {
     homepage = "https://www.gnu.org/software/coreutils/";
     description = "The GNU Core Utilities";
diff --git a/pkgs/tools/text/gnugrep/default.nix b/pkgs/tools/text/gnugrep/default.nix
index efb3be1c8fb2..1fffbfb51ce9 100644
--- a/pkgs/tools/text/gnugrep/default.nix
+++ b/pkgs/tools/text/gnugrep/default.nix
@@ -66,5 +66,8 @@ stdenv.mkDerivation {
     mainProgram = "grep";
   };
 
-  passthru = {inherit pcre;};
+  passthru = {
+    inherit pcre;
+    isFromBootstrapFiles = false;
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e2cc64044172..6ccaf1a0ee8f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14257,7 +14257,6 @@ with pkgs;
   inherit (let
       num =
         if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then 6
-        else if (stdenv.targetPlatform.isAarch64 && stdenv.isLinux) then 9
         else 12;
       numS = toString num;
     in {
@@ -14597,6 +14596,7 @@ with pkgs;
     langC = false;
     profiledCompiler = false;
     langJit = true;
+    enableLibGccOutput = false;
     enableLTO = false;
   };
 
