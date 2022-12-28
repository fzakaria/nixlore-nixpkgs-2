From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: bootstrap riscv64-musl
Date: Wed, 28 Dec 2022 23:05:31 +0000
Message-ID: <208169.patch.8ef61b9f3a7b@nixpkgs.nixlore.dev>
In-Reply-To: <208169@nixpkgs.nixlore.dev>
References: <208169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208169/commits/8ef61b9f3a7be7cd175ce4e65262d8660f2a43f4
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/bootstrap-files/riscv64-musl.nix    |  12 +
 pkgs/stdenv/linux/default.nix                 | 205 ++++++++++--------
 .../linux/make-bootstrap-tools-cross.nix      |   1 +
 3 files changed, 133 insertions(+), 85 deletions(-)
 create mode 100644 pkgs/stdenv/linux/bootstrap-files/riscv64-musl.nix

diff --git a/pkgs/stdenv/linux/bootstrap-files/riscv64-musl.nix b/pkgs/stdenv/linux/bootstrap-files/riscv64-musl.nix
new file mode 100644
index 000000000000..aaf1f153c787
--- /dev/null
+++ b/pkgs/stdenv/linux/bootstrap-files/riscv64-musl.nix
@@ -0,0 +1,12 @@
+{
+  busybox = import <nix/fetchurl.nix> {
+    url = "http://tarballs.nixos.org/stdenv-linux/riscv64/9bd3cf0063b80428bd85a286205adab4b6ffcbd6/busybox";
+    sha256 = "6f61912f94bc4ef287d1ff48a9521ed16bd07d8d8ec775e471f32c64d346583d";
+    executable = true;
+  };
+
+  bootstrapTools = import <nix/fetchurl.nix> {
+    url = "http://tarballs.nixos.org/stdenv-linux/riscv64/9bd3cf0063b80428bd85a286205adab4b6ffcbd6/bootstrap-tools.tar.xz";
+    sha256 = "5466b19288e980125fc62ebb864d09908ffe0bc50cebe52cfee89acff14d5b9f";
+  };
+}
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index dbaff342fb1a..2b075e489cc5 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -4,42 +4,51 @@
 # compiler and linker that do not search in default locations,
 # ensuring purity of components produced by it.
 { lib
-, localSystem, crossSystem, config, overlays, crossOverlays ? []
-
-, bootstrapFiles ?
-  let table = {
-    glibc = {
-      i686-linux = import ./bootstrap-files/i686.nix;
-      x86_64-linux = import ./bootstrap-files/x86_64.nix;
-      armv5tel-linux = import ./bootstrap-files/armv5tel.nix;
-      armv6l-linux = import ./bootstrap-files/armv6l.nix;
-      armv7l-linux = import ./bootstrap-files/armv7l.nix;
-      aarch64-linux = import ./bootstrap-files/aarch64.nix;
-      mipsel-linux = import ./bootstrap-files/loongson2f.nix;
-      mips64el-linux = import ./bootstrap-files/mips64el.nix;
-      powerpc64le-linux = import ./bootstrap-files/powerpc64le.nix;
-      riscv64-linux = import ./bootstrap-files/riscv64.nix;
-    };
-    musl = {
-      aarch64-linux = import ./bootstrap-files/aarch64-musl.nix;
-      armv6l-linux  = import ./bootstrap-files/armv6l-musl.nix;
-      x86_64-linux  = import ./bootstrap-files/x86_64-musl.nix;
+, localSystem
+, crossSystem
+, config
+, overlays
+, crossOverlays ? [ ]
+
+, bootstrapFiles ? let
+    table = {
+      glibc = {
+        i686-linux = import ./bootstrap-files/i686.nix;
+        x86_64-linux = import ./bootstrap-files/x86_64.nix;
+        armv5tel-linux = import ./bootstrap-files/armv5tel.nix;
+        armv6l-linux = import ./bootstrap-files/armv6l.nix;
+        armv7l-linux = import ./bootstrap-files/armv7l.nix;
+        aarch64-linux = import ./bootstrap-files/aarch64.nix;
+        mipsel-linux = import ./bootstrap-files/loongson2f.nix;
+        mips64el-linux = import ./bootstrap-files/mips64el.nix;
+        powerpc64le-linux = import ./bootstrap-files/powerpc64le.nix;
+        riscv64-linux = import ./bootstrap-files/riscv64.nix;
+      };
+      musl = {
+        aarch64-linux = import ./bootstrap-files/aarch64-musl.nix;
+        armv6l-linux = import ./bootstrap-files/armv6l-musl.nix;
+        x86_64-linux = import ./bootstrap-files/x86_64-musl.nix;
+        riscv64-linux = import ./bootstrap-files/riscv64-musl.nix;
+      };
     };
-  };
 
-  # Try to find an architecture compatible with our current system. We
-  # just try every bootstrap we’ve got and test to see if it is
-  # compatible with or current architecture.
-  getCompatibleTools = lib.foldl (v: system:
-    if v != null then v
-    else if localSystem.canExecute (lib.systems.elaborate { inherit system; }) then archLookupTable.${system}
-    else null) null (lib.attrNames archLookupTable);
-
-  archLookupTable = table.${localSystem.libc}
-    or (abort "unsupported libc for the pure Linux stdenv");
-  files = archLookupTable.${localSystem.system} or (if getCompatibleTools != null then getCompatibleTools
+    # Try to find an architecture compatible with our current system. We
+    # just try every bootstrap we’ve got and test to see if it is
+    # compatible with or current architecture.
+    getCompatibleTools = lib.foldl
+      (v: system:
+        if v != null then v
+        else if localSystem.canExecute (lib.systems.elaborate { inherit system; }) then archLookupTable.${system}
+        else null)
+      null
+      (lib.attrNames archLookupTable);
+
+    archLookupTable = table.${localSystem.libc}
+      or (abort "unsupported libc for the pure Linux stdenv");
+    files = archLookupTable.${localSystem.system} or (if getCompatibleTools != null then getCompatibleTools
     else (abort "unsupported platform for the pure Linux stdenv"));
-  in files
+  in
+  files
 }:
 
 assert crossSystem == localSystem;
@@ -82,7 +91,7 @@ let
   # the bootstrap.  In all stages, we build an stdenv and the package
   # set that can be built with that stdenv.
   stageFun = prevStage:
-    { name, overrides ? (self: super: {}), extraNativeBuildInputs ? [] }:
+    { name, overrides ? (self: super: { }), extraNativeBuildInputs ? [ ] }:
 
     let
 
@@ -100,34 +109,37 @@ let
             ${commonPreHook}
           '';
         shell = "${bootstrapTools}/bin/bash";
-        initialPath = [bootstrapTools];
+        initialPath = [ bootstrapTools ];
 
         fetchurlBoot = import ../../build-support/fetchurl/boot.nix {
           inherit system;
         };
 
-        cc = if prevStage.gcc-unwrapped == null
-             then null
-             else lib.makeOverridable (import ../../build-support/cc-wrapper) {
-          name = "${name}-gcc-wrapper";
-          nativeTools = false;
-          nativeLibc = false;
-          buildPackages = lib.optionalAttrs (prevStage ? stdenv) {
-            inherit (prevStage) stdenv;
-          };
-          cc = prevStage.gcc-unwrapped;
-          bintools = prevStage.binutils;
-          isGNU = true;
-          libc = getLibc prevStage;
-          inherit lib;
-          inherit (prevStage) coreutils gnugrep;
-          stdenvNoCC = prevStage.ccWrapperStdenv;
-        };
+        cc =
+          if prevStage.gcc-unwrapped == null
+          then null
+          else
+            lib.makeOverridable (import ../../build-support/cc-wrapper) {
+              name = "${name}-gcc-wrapper";
+              nativeTools = false;
+              nativeLibc = false;
+              buildPackages = lib.optionalAttrs (prevStage ? stdenv) {
+                inherit (prevStage) stdenv;
+              };
+              cc = prevStage.gcc-unwrapped;
+              bintools = prevStage.binutils;
+              isGNU = true;
+              libc = getLibc prevStage;
+              inherit lib;
+              inherit (prevStage) coreutils gnugrep;
+              stdenvNoCC = prevStage.ccWrapperStdenv;
+            };
 
         overrides = self: super: (overrides self super) // { fetchurl = thisStdenv.fetchurlBoot; };
       };
 
-    in {
+    in
+    {
       inherit config overlays;
       stdenv = thisStdenv;
     };
@@ -236,7 +248,7 @@ in
         ccWrapperStdenv
         gcc-unwrapped coreutils gnugrep
         perl gnum4 bison;
-      dejagnu = super.dejagnu.overrideAttrs (a: { doCheck = false; } );
+      dejagnu = super.dejagnu.overrideAttrs (a: { doCheck = false; });
 
       # We need libidn2 and its dependency libunistring as glibc dependency.
       # To avoid the cycle, we build against bootstrap libc, nuke references,
@@ -307,26 +319,27 @@ in
       ${localSystem.libc} = getLibc prevStage;
       gcc-unwrapped =
         let makeStaticLibrariesAndMark = pkg:
-              lib.makeOverridable (pkg.override { stdenv = self.makeStaticLibraries self.stdenv; })
-                .overrideAttrs (a: { pname = "${a.pname}-stage3"; });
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
+          lib.makeOverridable (pkg.override { stdenv = self.makeStaticLibraries self.stdenv; }).overrideAttrs
+            (a: { pname = "${a.pname}-stage3"; });
+        in
+        super.gcc-unwrapped.override {
+          # Link GCC statically against GMP etc.  This makes sense because
+          # these builds of the libraries are only used by GCC, so it
+          # reduces the size of the stdenv closure.
+          gmp = makeStaticLibrariesAndMark super.gmp;
+          mpfr = makeStaticLibrariesAndMark super.mpfr;
+          libmpc = makeStaticLibrariesAndMark super.libmpc;
+          isl = makeStaticLibrariesAndMark super.isl_0_20;
+          # Use a deterministically built compiler
+          # see https://github.com/NixOS/nixpkgs/issues/108475 for context
+          reproducibleBuild = true;
+          profiledCompiler = false;
+        };
     };
     extraNativeBuildInputs = [ prevStage.patchelf ] ++
       # Many tarballs come with obsolete config.sub/config.guess that don't recognize aarch64.
       lib.optional (!localSystem.isx86 || localSystem.libc == "musl")
-                   prevStage.updateAutotoolsGnuConfigScriptsHook;
+        prevStage.updateAutotoolsGnuConfigScriptsHook;
   })
 
 
@@ -378,7 +391,7 @@ in
     extraNativeBuildInputs = [ prevStage.patchelf prevStage.xz ] ++
       # Many tarballs come with obsolete config.sub/config.guess that don't recognize aarch64.
       lib.optional (!localSystem.isx86 || localSystem.libc == "musl")
-                   prevStage.updateAutotoolsGnuConfigScriptsHook;
+        prevStage.updateAutotoolsGnuConfigScriptsHook;
   })
 
   # Construct the final stdenv.  It uses the Glibc and GCC, and adds
@@ -401,12 +414,12 @@ in
       preHook = commonPreHook;
 
       initialPath =
-        ((import ../generic/common-path.nix) {pkgs = prevStage;});
+        ((import ../generic/common-path.nix) { pkgs = prevStage; });
 
       extraNativeBuildInputs = [ prevStage.patchelf ] ++
         # Many tarballs come with obsolete config.sub/config.guess that don't recognize aarch64.
         lib.optional (!localSystem.isx86 || localSystem.libc == "musl")
-        prevStage.updateAutotoolsGnuConfigScriptsHook;
+          prevStage.updateAutotoolsGnuConfigScriptsHook;
 
       cc = prevStage.gcc;
 
@@ -425,21 +438,43 @@ in
       allowedRequisites = with prevStage; with lib;
         # Simple executable tools
         concatMap (p: [ (getBin p) (getLib p) ]) [
-            gzip bzip2 xz bash binutils.bintools coreutils diffutils findutils
-            gawk gmp gnumake gnused gnutar gnugrep gnupatch patchelf ed file
-          ]
+          gzip
+          bzip2
+          xz
+          bash
+          binutils.bintools
+          coreutils
+          diffutils
+          findutils
+          gawk
+          gmp
+          gnumake
+          gnused
+          gnutar
+          gnugrep
+          gnupatch
+          patchelf
+          ed
+          file
+        ]
         # Library dependencies
         ++ map getLib (
-            [ attr acl zlib pcre libidn2 libunistring ]
-            ++ lib.optional (gawk.libsigsegv != null) gawk.libsigsegv
-          )
+          [ attr acl zlib pcre libidn2 libunistring ]
+          ++ lib.optional (gawk.libsigsegv != null) gawk.libsigsegv
+        )
         # More complicated cases
-        ++ (map (x: getOutput x (getLibc prevStage)) [ "out" "dev" "bin" ] )
-        ++  [ /*propagated from .dev*/ linuxHeaders
-            binutils gcc gcc.cc gcc.cc.lib gcc.expand-response-params
-          ]
-          ++ lib.optionals (!localSystem.isx86 || localSystem.libc == "musl")
-            [ prevStage.updateAutotoolsGnuConfigScriptsHook prevStage.gnu-config ];
+        ++ (map (x: getOutput x (getLibc prevStage)) [ "out" "dev" "bin" ])
+        ++ [
+          /*propagated from .dev*/
+          linuxHeaders
+          binutils
+          gcc
+          gcc.cc
+          gcc.cc.lib
+          gcc.expand-response-params
+        ]
+        ++ lib.optionals (!localSystem.isx86 || localSystem.libc == "musl")
+          [ prevStage.updateAutotoolsGnuConfigScriptsHook prevStage.gnu-config ];
 
       overrides = self: super: {
         inherit (prevStage)
diff --git a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
index d9105c8c4499..c86e2b3cd627 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
@@ -21,6 +21,7 @@ in lib.mapAttrs (n: make) (with lib.systems.examples; {
   armv6l-musl  = muslpi;
   aarch64-musl = aarch64-multiplatform-musl;
   riscv64 = riscv64;
+  riscv64-musl = riscv64-musl;
   mips64el-linux-gnuabin32 = mips64el-linux-gnuabin32;
   mips64el-linux-gnuabi64  = mips64el-linux-gnuabi64;
   mipsel-linux-gnu         = mipsel-linux-gnu;
