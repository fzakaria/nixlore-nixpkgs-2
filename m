From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] factor external-bootstrap out of gcc11, allow for gcc12
Date: Wed, 01 Feb 2023 08:11:55 +0000
Message-ID: <213931.patch.23addc932258@nixpkgs.nixlore.dev>
In-Reply-To: <213931@nixpkgs.nixlore.dev>
References: <213931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213931/commits/23addc932258e72b22959e4c8962ac3087c7bd4f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/11/default.nix | 162 ++---------------
 pkgs/development/compilers/gcc/12/default.nix |  25 ++-
 .../compilers/gcc/common/configure-flags.nix  |   7 +-
 .../gcc/common/external-bootstrap.nix         | 166 ++++++++++++++++++
 4 files changed, 208 insertions(+), 152 deletions(-)
 create mode 100644 pkgs/development/compilers/gcc/common/external-bootstrap.nix

diff --git a/pkgs/development/compilers/gcc/11/default.nix b/pkgs/development/compilers/gcc/11/default.nix
index 3b5666ca6bba..b396949b5812 100644
--- a/pkgs/development/compilers/gcc/11/default.nix
+++ b/pkgs/development/compilers/gcc/11/default.nix
@@ -19,7 +19,6 @@
 , gnatboot ? null
 , enableMultilib ? false
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
-, enableGdbPlugin ? enablePlugin
 , name ? "gcc"
 , libcCross ? null
 , threadsCross ? null # for MinGW
@@ -29,6 +28,8 @@
 , buildPackages
 , libxcrypt
 , nukeReferences
+, callPackage
+, enableGdbPlugin ? enablePlugin
 , enableExternalBootstrap
   ? (with stdenv; targetPlatform == hostPlatform && hostPlatform == buildPlatform)
     && stdenv.enableGccExternalBootstrapForStdenv or false
@@ -36,9 +37,6 @@
   ? (with stdenv; targetPlatform == hostPlatform)
 }:
 
-# libgccjit.so must be built separately
-assert langJit -> !enableLibGccOutput;
-
 # Make sure we get GNU sed.
 assert stdenv.buildPlatform.isDarwin -> gnused != null;
 
@@ -99,7 +97,6 @@ let majorVersion = "11";
     stageNameAddon = if crossStageStatic then "stage-static" else "stage-final";
     crossNameAddon = optionalString (targetPlatform != hostPlatform) "${targetPlatform.config}-${stageNameAddon}-";
 
-    enableChecksum = enableExternalBootstrap && langC && langCC;
 in
 
 lib.pipe (stdenv.mkDerivation ({
@@ -115,10 +112,7 @@ lib.pipe (stdenv.mkDerivation ({
 
   inherit patches;
 
-  outputs = [ "out" "man" "info" ]
-  ++ lib.optional (!langJit) "lib"
-  ++ lib.optionals enableLibGccOutput [ "libgcc" ]
-  ++ lib.optionals enableChecksum [ "checksum" ];
+  outputs = [ "out" "man" "info" ] ++ lib.optional (!langJit) "lib";
   setOutputFlags = false;
   NIX_NO_SELF_RPATH = true;
 
@@ -221,7 +215,6 @@ lib.pipe (stdenv.mkDerivation ({
   configurePlatforms = [ "build" "host" "target" ];
 
   configureFlags = import ../common/configure-flags.nix {
-    enableInternalBootstrap = targetPlatform == hostPlatform && hostPlatform == buildPlatform && !enableExternalBootstrap;
     inherit
       lib
       stdenv
@@ -234,8 +227,9 @@ lib.pipe (stdenv.mkDerivation ({
       enableLTO
       enableMultilib
       enablePlugin
-      enableGdbPlugin
       enableShared
+      enableGdbPlugin
+      enableExternalBootstrap
 
       langC
       langD
@@ -254,10 +248,7 @@ lib.pipe (stdenv.mkDerivation ({
 
   buildFlags = optional
     (targetPlatform == hostPlatform && hostPlatform == buildPlatform)
-    (let
-      bootstrap = lib.optionalString (!enableExternalBootstrap) "bootstrap";
-      profiled  = lib.optionalString profiledCompiler "profiled";
-    in "${profiled}${bootstrap}");
+    (if profiledCompiler then "profiledbootstrap" else "bootstrap");
 
   inherit
     (import ../common/strip-attributes.nix { inherit lib stdenv langJit; })
@@ -294,8 +285,6 @@ lib.pipe (stdenv.mkDerivation ({
   passthru = {
     inherit langC langCC langObjC langObjCpp langAda langFortran langGo langD version;
     isGNU = true;
-    isFromBootstrapFiles = false;
-    inherit enableExternalBootstrap;
   };
 
   enableParallelBuilding = true;
@@ -326,132 +315,13 @@ lib.pipe (stdenv.mkDerivation ({
   installTargets = "install-gcc install-target-libgcc";
 }
 
-// optionalAttrs (enableMultilib) { dontMoveLib64 = true; })
-)
-  [
-    (pkg: pkg.overrideAttrs (previousAttrs: optionalAttrs ((!langC) || langJit || enableLibGccOutput) {
-      # This is a separate phase because gcc assembles its phase scripts
-      # in bash instead of nix (we should fix that).
-      preFixupPhases = (previousAttrs.preFixupPhases or []) ++ [ "postPostInstallPhase" ];
-      postPostInstallPhase = lib.optionalString langJit ''
-        # this is to keep clang happy
-        mv $out/lib/gcc/${targetPlatform.config}/${version}/* $out/lib/gcc/
-        rmdir $out/lib/gcc/${targetPlatform.config}/${version}
-        rmdir $out/lib/gcc/${targetPlatform.config}
-      '' + lib.optionalString enableLibGccOutput ''
-        # eliminate false lib->out references
-        find $lib/lib/ -name \*.so\* -exec patchelf --shrink-rpath {} \; || true
-      '' + lib.optionalString (!langC) ''
-        # delete extra/unused builds of libgcc_s to avoid potential confusion:
-        rm -f $out/lib/libgcc_s.so*
-      '' + lib.optionalString enableLibGccOutput (''
-        # move libgcc from lib to its own output (libgcc)
-        mkdir -p $libgcc/lib
-        mv    $lib/lib/libgcc_s.so       $libgcc/lib/
-        mv    $lib/lib/libgcc_s.so.1     $libgcc/lib/
-        ln -s $libgcc/lib/libgcc_s.so   $lib/lib/
-        ln -s $libgcc/lib/libgcc_s.so.1 $lib/lib/
-      ''
-      #
-      # Nixpkgs ordinarily turns dynamic linking into pseudo-static linking:
-      # libraries are still loaded dynamically, exactly which copy of each
-      # library is loaded is permanently fixed at compile time (via RUNPATH).
-      # For libgcc_s we must revert to the "impure dynamic linking" style found
-      # in imperative software distributions for `libgcc_s`.  This is because
-      # `libgcc_s` calls `malloc()` and therefore has a `DT_NEEDED` for `libc`,
-      # which creates two problems:
-      #
-      #  1. A circular package dependency `glibc`<-`libgcc`<-`glibc`
-      #
-      #  2. According to the `-Wl,-rpath` flags added by Nixpkgs' `ld-wrapper`,
-      #     the two versions of `glibc` in the cycle above are actually
-      #     different packages.  The later one is compiled by this `gcc`, but
-      #     the earlier one was compiled by the compiler *that compiled* this
-      #     `gcc` (usually the bootstrapFiles).  In any event, the `glibc`
-      #     dynamic loader won't honor that specificity without namespaced
-      #     manual loads (`dlmopen()`).  Once a `libc` is present in the address
-      #     space of a process, that `libc` will be used to satisfy all
-      #     `DT_NEEDED`s for `libc`, regardless of `RUNPATH`s.
-      #
-      # So we wipe the RUNPATH:
-      #
-      + ''
-        patchelf --set-rpath "" $libgcc/lib/libgcc_s.so.1
-      '');
-      #
-      # Note: `patchelf --remove-rpath` up through (and possibly after) version
-      # 0.15.0 will leave the old RUNPATH string in the file where the reference
-      # scanner can still find it:
-      #
-      #   https://github.com/NixOS/patchelf/issues/453
-      #
-      # ...so we use `--set-rpath ""` instead.  We'll have to keep doing it this
-      # way even after that issue is fixed because we might be using the
-      # bootstrapFiles' copy of patchelf.
-      #
-      # That the patchelfing above is *not* effectively equivalent to copying
-      # `libgcc_s` into `glibc`'s outpath.  There is one minor and one major
-      # difference:
-      #
-      # 1. (Minor): multiple builds of `glibc` (say, with different
-      #    overrides or parameters) will all reference a single store
-      #    path:
-      #
-      #      /nix/store/xxx...xxx-gcc-libgcc/lib/libgcc_s.so.1
-      #
-      #    This many-to-one referrer relationship will be visible in the store's
-      #    dependency graph, and will be available to `nix-store -q` queries.
-      #    Copying `libgcc_s` into each of its referrers would lose that
-      #    information.
-      #
-      # 2. (Major): by referencing `libgcc_s.so.1`, rather than copying it, we
-      #    are still able to run `nix-store -qd` on it to find out how it got
-      #    built!  Most importantly, we can see from that deriver which compiler
-      #    was used to build it (or if it is part of the unpacked
-      #    bootstrap-files).  Copying `libgcc_s.so.1` from one outpath to
-      #    another eliminates the ability to make these queries.
-      #
-    }))
-
-    (pkg: pkg.overrideAttrs (previousAttrs: lib.optionalAttrs enableChecksum {
-      # This is a separate phase because gcc assembles its phase scripts
-      # in bash instead of nix (we should fix that).
-      preFixupPhases = (previousAttrs.preFixupPhases or []) ++ [ "postInstallSaveChecksumPhase" ];
-      #
-      # gcc uses an auxiliary utility `genchecksum` to md5-hash (most of) its
-      # `.o` and `.a` files prior to linking (in case the linker is
-      # nondeterministic).  Since we want to compare across gccs built from two
-      # separate derivations, we wrap `genchecksum` with a `nuke-references`
-      # call.  We also stash copies of the inputs to `genchecksum` in
-      # `$checksum/inputs/` -- this is extremely helpful for debugging since
-      # it's hard to get Nix to not delete the $NIX_BUILD_TOP of a successful
-      # build.
-      #
-      postInstallSaveChecksumPhase = ''
-        mv gcc/build/genchecksum gcc/build/.genchecksum-wrapped
-        cat > gcc/build/genchecksum <<\EOF
-        #!/bin/sh
-        ${nukeReferences}/bin/nuke-refs $@
-        for INPUT in "$@"; do install -Dt $INPUT $checksum/inputs/; done
-        exec build/.genchecksum-wrapped $@
-        EOF
-        chmod +x gcc/build/genchecksum
-        rm gcc/*-checksum.*
-        make -C gcc cc1-checksum.o cc1plus-checksum.o
-        install -Dt $checksum/checksums/ gcc/cc*-checksum.o
-      '';
-    }))
-    # the plugins reference $out, so we can't put them in $lib
-    (pkg: pkg.overrideAttrs (previousAttrs: lib.optionalAttrs (enableExternalBootstrap && enablePlugin) {
-      # This is a separate phase because gcc assembles its phase scripts
-      # in bash instead of nix (we should fix that).
-      preFixupPhases = (previousAttrs.preFixupPhases or []) ++ [ "postInstallPluginPhase" ];
-      postInstallPluginPhase =
-        let path = "lib/gcc/${targetPlatform.config}/${previousAttrs.version}/"; in ''
-          if [ -e "$lib/${path}/plugin" ]; then
-            mkdir -p $out/${path}
-            mv $lib/${path}/plugin $out/${path}/plugin
-          fi
-        '';
-    }))
-  ]
+// optionalAttrs (enableMultilib) { dontMoveLib64 = true; }
+))
+(callPackage ../common/external-bootstrap.nix {
+  inherit
+    version
+    langC langCC langJit
+    enablePlugin
+    profiledCompiler
+    enableExternalBootstrap enableLibGccOutput;
+}).mkDerivationOverrides
diff --git a/pkgs/development/compilers/gcc/12/default.nix b/pkgs/development/compilers/gcc/12/default.nix
index 74b03535a089..cb6e164fa105 100644
--- a/pkgs/development/compilers/gcc/12/default.nix
+++ b/pkgs/development/compilers/gcc/12/default.nix
@@ -28,6 +28,14 @@
 , cloog # unused; just for compat with gcc4, as we override the parameter on some places
 , buildPackages
 , libxcrypt
+, nukeReferences
+, callPackage
+, enableGdbPlugin ? enablePlugin
+, enableExternalBootstrap
+  ? (with stdenv; targetPlatform == hostPlatform && hostPlatform == buildPlatform)
+    && stdenv.enableGccExternalBootstrapForStdenv or false
+, enableLibGccOutput
+  ? (with stdenv; targetPlatform == hostPlatform)
 }:
 
 # Make sure we get GNU sed.
@@ -125,7 +133,7 @@ let majorVersion = "12";
 
 in
 
-stdenv.mkDerivation ({
+lib.pipe (stdenv.mkDerivation ({
   pname = "${crossNameAddon}${name}";
   inherit version;
 
@@ -199,7 +207,7 @@ stdenv.mkDerivation ({
     libcCross crossMingw;
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [ texinfo which gettext ]
+  nativeBuildInputs = [ texinfo which gettext nukeReferences ]
     ++ (optional (perl != null) perl)
     ++ (optional langAda gnatboot)
     # The builder relies on GNU sed (for instance, Darwin's `sed' fails with
@@ -256,6 +264,8 @@ stdenv.mkDerivation ({
       enableMultilib
       enablePlugin
       enableShared
+      enableGdbPlugin
+      enableExternalBootstrap
 
       langC
       langD
@@ -342,4 +352,13 @@ stdenv.mkDerivation ({
 }
 
 // optionalAttrs (enableMultilib) { dontMoveLib64 = true; }
-)
+))
+(callPackage ../common/external-bootstrap.nix {
+  inherit
+    version
+    langC langCC langJit
+    enablePlugin
+    profiledCompiler
+    enableExternalBootstrap enableLibGccOutput;
+}).mkDerivationOverrides
+
diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index 478c22f165de..3a8a2ba23499 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -24,9 +24,9 @@
 , langObjC
 , langObjCpp
 , langJit
-, enableInternalBootstrap
-  ? (with stdenv; targetPlatform == hostPlatform && hostPlatform == buildPlatform)
-    && throw "please specify enableInternalBootstrap explicitly for native builds"
+, enableExternalBootstrap
+  ? (with stdenv; !(targetPlatform == hostPlatform && hostPlatform == buildPlatform))
+    && throw "please specify enableExternalBootstrap explicitly for native builds"
 }:
 
 assert enableGdbPlugin -> enablePlugin;
@@ -47,6 +47,7 @@ let
   inherit (stdenv)
     buildPlatform hostPlatform targetPlatform;
 
+  enableInternalBootstrap = targetPlatform == hostPlatform && hostPlatform == buildPlatform && !enableExternalBootstrap;
   crossMingw = targetPlatform != hostPlatform && targetPlatform.libc == "msvcrt";
   crossDarwin = targetPlatform != hostPlatform && targetPlatform.libc == "libSystem";
 
diff --git a/pkgs/development/compilers/gcc/common/external-bootstrap.nix b/pkgs/development/compilers/gcc/common/external-bootstrap.nix
new file mode 100644
index 000000000000..555028d01d55
--- /dev/null
+++ b/pkgs/development/compilers/gcc/common/external-bootstrap.nix
@@ -0,0 +1,166 @@
+{ lib
+, stdenv
+, nukeReferences
+, version
+, langC
+, langCC
+, langJit
+, enablePlugin
+, profiledCompiler
+, enableExternalBootstrap
+, enableLibGccOutput
+}:
+
+# libgccjit.so must be built separately
+assert langJit -> !enableLibGccOutput;
+
+let
+  enableChecksum = enableExternalBootstrap && langC && langCC;
+in
+{
+
+  mkDerivationOverrides = [
+
+    (pkg: pkg.overrideAttrs (previousAttrs: {
+      passthru = previousAttrs.passthru // {
+        isFromBootstrapFiles = false;
+        inherit enableExternalBootstrap;
+      };
+      buildFlags = lib.optional
+        (with stdenv; targetPlatform == hostPlatform && hostPlatform == buildPlatform)
+        (let
+          bootstrap = lib.optionalString (!enableExternalBootstrap) "bootstrap";
+          profiled  = lib.optionalString profiledCompiler "profiled";
+        in "${profiled}${bootstrap}");
+      outputs = previousAttrs.outputs
+                ++ lib.optionals enableLibGccOutput [ "libgcc" ]
+                ++ lib.optionals enableChecksum [ "checksum" ];
+    }))
+
+    (pkg: pkg.overrideAttrs (previousAttrs: lib.optionalAttrs ((!langC) || langJit || enableLibGccOutput) {
+      # This is a separate phase because gcc assembles its phase scripts
+      # in bash instead of nix (we should fix that).
+      preFixupPhases = (previousAttrs.preFixupPhases or []) ++ [ "postPostInstallPhase" ];
+      postPostInstallPhase = lib.optionalString langJit ''
+        # this is to keep clang happy
+        mv $out/lib/gcc/${stdenv.targetPlatform.config}/${version}/* $out/lib/gcc/
+        rmdir $out/lib/gcc/${stdenv.targetPlatform.config}/${version}
+        rmdir $out/lib/gcc/${stdenv.targetPlatform.config}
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
+        let path = "lib/gcc/${stdenv.targetPlatform.config}/${previousAttrs.version}/"; in ''
+          if [ -e "$lib/${path}/plugin" ]; then
+            mkdir -p $out/${path}
+            mv $lib/${path}/plugin $out/${path}/plugin
+          fi
+        '';
+    }))
+  ];
+}
