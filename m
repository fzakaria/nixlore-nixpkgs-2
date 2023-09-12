From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] Force freebsd to build under clang
Date: Tue, 12 Sep 2023 18:29:29 +0000
Message-ID: <254801.patch.57ce9546f2fa@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/57ce9546f2fae1c1f5a3d42f597084776a43451f
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/16/compiler-rt/default.nix |  4 +++
 .../python-modules/psutil/default.nix         |  5 +++-
 pkgs/os-specific/bsd/freebsd/bin.nix          | 12 ++++----
 pkgs/os-specific/bsd/freebsd/default.nix      |  6 ++--
 pkgs/os-specific/bsd/freebsd/libjail.nix      |  2 +-
 pkgs/os-specific/bsd/freebsd/source.nix       |  7 +++--
 pkgs/stdenv/freebsd/default.nix               | 30 +++++++++++++++----
 7 files changed, 49 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/compilers/llvm/16/compiler-rt/default.nix b/pkgs/development/compilers/llvm/16/compiler-rt/default.nix
index 808df140e772..9851ad232d19 100644
--- a/pkgs/development/compilers/llvm/16/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/16/compiler-rt/default.nix
@@ -98,6 +98,10 @@ stdenv.mkDerivation {
     ../../common/compiler-rt/darwin-plistbuddy-workaround.patch
     # See: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999829893
     # ../../common/compiler-rt/armv7l-15.patch
+
+    # disable an optimized implementation of asan checks that fails on bsd/gcc and compiles incorrectly on bsd/clang
+    # See: https://github.com/llvm/llvm-project/issues/57086
+    ./asan-offset.patch
   ];
 
   # TSAN requires XPC on Darwin, which we have no public/free source files for. We can depend on the Apple frameworks
diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix
index a08ff4c7a697..27e9399a2c34 100644
--- a/pkgs/development/python-modules/psutil/default.nix
+++ b/pkgs/development/python-modules/psutil/default.nix
@@ -7,6 +7,7 @@
 , pytestCheckHook
 , python
 , pythonOlder
+, freebsd
 }:
 
 buildPythonPackage rec {
@@ -29,7 +30,9 @@ buildPythonPackage rec {
       CoreFoundation
     ] ++ lib.optionals stdenv.isDarwin [
       IOKit
-  ];
+    ] ++ lib.optionals stdenv.isFreeBSD [
+      freebsd.libdevstat
+    ];
 
   nativeCheckInputs = [
     pytestCheckHook
diff --git a/pkgs/os-specific/bsd/freebsd/bin.nix b/pkgs/os-specific/bsd/freebsd/bin.nix
index f825d6c216fd..784eede85dbe 100644
--- a/pkgs/os-specific/bsd/freebsd/bin.nix
+++ b/pkgs/os-specific/bsd/freebsd/bin.nix
@@ -1,9 +1,9 @@
-{ mkDerivation, buildPackages, buildFreebsd, libjail, libmd, libnetbsd, libcapsicum, libcasper, libelf, libxo, libncurses-tinfo, libedit, ...}:
+{ libc, mkDerivation, buildPackages, buildFreebsd, libjail, libmd, libnetbsd, libcapsicum, libcasper, libelf, libxo, libncurses-tinfo, libedit, lib, stdenv, ...}:
 mkDerivation {
-  pname = "utils";
+  pname = "bins";
   path = "bin";
   extraPaths = [/*"sbin" "usr.bin" "usr.sbin"*/ "sys/conf" "sys/sys/param.h" "contrib/sendmail" "contrib/tcsh" "usr.bin/printf" "lib/libsm"];
-  buildInputs = [libjail libmd libnetbsd libcapsicum libcasper libelf libxo libncurses-tinfo libedit];
+  buildInputs = [libjail libmd libnetbsd libcapsicum libcasper libelf libxo libncurses-tinfo libedit libc]; # ??? why libc
   nativeBuildInputs = [
     buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
     buildFreebsd.bmakeMinimal  # TODO bmake??
@@ -21,8 +21,10 @@ mkDerivation {
     sed -E -i -e 's/mktemp -t ka/mktemp -t kaXXXXXX/' $BSDSRCDIR/bin/sh/mkbuiltins $BSDSRCDIR/bin/sh/mktokens
   '';
 
-  preBuild = ''
-    export NIX_CFLAGS_COMPILE="-I$BSDSRCDIR/sys $NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    #export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
+  '' + ''
+    export NIX_CFLAGS_COMPILE="-I$BSDSRCDIR/sys $NIX_CFLAGS_COMPILE"
     make -C $BSDSRCDIR/lib/libsm $makeFlags
   '';
 
diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 38ee267cf691..e2e017c64a3c 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, lib, newScope, buildPackages, pkgsHostHost, makeSetupHook, ... }:
+{ clangStdenv, stdenv, lib, newScope, buildPackages, pkgsHostHost, makeSetupHook, ... }:
 lib.makeScope newScope (self: with self; {
-  inherit stdenv;
+  stdenv = if stdenv.cc.isClang then stdenv else clangStdenv;
   compatIsNeeded = !self.stdenv.hostPlatform.isFreeBSD;
 
   # build a self which is parameterized with whatever the targeted version is
@@ -8,6 +8,7 @@ lib.makeScope newScope (self: with self; {
   buildFreebsd = buildPackages.freebsd.overrideScope (_: _: { inherit hostVersion; });
   packages13 = self.overrideScope (_: _: { hostVersion = "freebsd13"; });
   packages14 = self.overrideScope (_: _: { hostVersion = "freebsd14"; });
+  packages15 = self.overrideScope (_: _: { hostVersion = "freebsd15"; });
 
   hostVersion = ''${self.stdenv.hostPlatform.parsed.kernel.name}${builtins.toString (self.stdenv.hostPlatform.parsed.kernel.version or "")}'';
   hostArchBsd = {
@@ -71,4 +72,5 @@ lib.makeScope newScope (self: with self; {
   libncurses-tinfo = callPackage ./libncurses-tinfo.nix {};
   libedit = callPackage ./libedit.nix {};
   libsm = callPackage ./libsm.nix {};
+  libdevstat = callPackage ./libdevstat.nix {};
 })
diff --git a/pkgs/os-specific/bsd/freebsd/libjail.nix b/pkgs/os-specific/bsd/freebsd/libjail.nix
index a2c30c2e90e5..249e12356faa 100644
--- a/pkgs/os-specific/bsd/freebsd/libjail.nix
+++ b/pkgs/os-specific/bsd/freebsd/libjail.nix
@@ -3,6 +3,6 @@ mkDerivation {
   path = "lib/libjail";
   MK_TESTS = "no";
   preBuild = lib.optionalString stdenv.cc.isClang ''
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED"
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST"
   '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/source.nix b/pkgs/os-specific/bsd/freebsd/source.nix
index c87eda313425..dd8ceacb9315 100644
--- a/pkgs/os-specific/bsd/freebsd/source.nix
+++ b/pkgs/os-specific/bsd/freebsd/source.nix
@@ -3,11 +3,12 @@ release:
 
 let
   versionInfos = {
-    "freebsd13" = rec { version = "13.1.0"; rev = "release/${version}"; hash = "14nhk0kls83xfb64d5xy14vpi6k8laswjycjg80indq9pkcr2rlv"; };
-    "freebsd14" = rec { version = "14.0.0-ALPHA1"; rev = "d1d7a273707a50d4ad1691b2c4dbf645dfa253ea"; hash = "sha256-l4zlta3jfSRVwFwivU+f5v6lIiKcAWbNt2H0Jy1buDc="; };
+    "freebsd13" = { version = "13.2.0"; hash = "14nhk0kls83xfb64d5xy14vpi6k8laswjycjg80indq9pkcr2rlv"; };
+    "freebsd14" = { version = "14.0.0"; hash = "sha256-eBKwCYcOG9Lg7gBA2gZqxQFO/3uMMrcQGtgqi8se6zA="; };
+    "freebsd15" = { version = "15.0.0-CURRENT"; rev = "60e845ceef25533bfb60450549bea56a17b1e467"; hash = "sha256-l4zlta3jfSRVwFwivU+f5v6lIiKcAWbNt2H0Jy1buDA="; };
   };
   versionInfo = versionInfos.${release} or (throw "${release} is not a known FreeBSD version. Are you trying to compile FreeBSD for a non-FreeBSD platform?");
-  rev = versionInfo.rev;
+  rev = versionInfo.rev or "release/${versionInfo.version}";
   hash = versionInfo.hash;
 in
 # `buildPackages.fetchgit` avoids some probably splicing-caused infinite
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 67c8d5083207..29e409aec7d0 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -84,7 +84,7 @@ in
       "timeout" "touch" "tr" "true" "truncate"
       "tsort" "tty" "uname" "unexpand" "uniq"
       "unlink" "users" "vdir" "wc"
-      "who" "whoami" "yes"
+      "who" "whoami" "yes" "["
     ]; };
     diffutils = linkBS { name = "diffutils"; paths = map (str: "bin/" + str) [
       "diff" "cmp" "diff3" "sdiff"
@@ -224,7 +224,7 @@ in
           name = "freebsd-boot-1-bintools";
           inherit (prevStage.freebsd) libc;
           inherit (prevStage) gnugrep coreutils;
-          bintools = prevStage.llvmPackages_16.bintools-unwrapped;
+          bintools = prevStage.binutils-unwrapped;
           propagateDoc = false;
           nativeTools = false;
           nativeLibc = false;
@@ -237,6 +237,7 @@ in
         freebsd = super.freebsd.overrideScope (self: super: {
           libdl = prevStage.freebsd.libdl;
         });
+        clangStdenv = prevStage.overrideCC stdenv prevStage.llvmPackages_16.clang;
       };
       preHook = ''
           export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
@@ -279,7 +280,8 @@ in
         inherit lib stdenvNoCC;
         name = "freebsd-cc";
         nixSupport = {
-          cc-ldflags = ["-L${lib.getLib prevStage.freebsd.libdl}/lib" "--push-state" "--as-needed" "-lgcc_s" "--pop-state"];
+          #cc-ldflags = ["-L${lib.getLib prevStage.freebsd.libdl}/lib" "--push-state" "--as-needed" "-lgcc_s" "--pop-state"];
+          cc-ldflags = ["-L${lib.getLib prevStage.freebsd.libdl}/lib"];
         };
         inherit (prevStage.freebsd) libc;
         inherit (prevStage) gnugrep coreutils;
@@ -293,16 +295,34 @@ in
           name = "freebsd-bintools";
           inherit (prevStage.freebsd) libc;
           inherit (prevStage) gnugrep coreutils;
-          bintools = prevStage.llvmPackages_16.bintools-unwrapped;
+          bintools = prevStage.binutils-unwrapped;
           propagateDoc = false;
           nativeTools = false;
           nativeLibc = false;
         };
       });
       overrides = self: super: {
-        #curl = prevStage.curl;
+        curl = prevStage.curl;
+        iconv = prevStage.iconv;
+        cacert = prevStage.cacert;
         #bash = prevStage.bash;
         inherit (prevStage) fetchurl;
+        clangStdenv = self.overrideCC self.stdenv (import ../../build-support/cc-wrapper ({
+          inherit lib stdenvNoCC;
+          name = "freebsd-cc-clang";
+          nixSupport = {
+            # NIGHTMARE NIGHTMARE NIGHTMARE
+            cc-ldflags = ["-L${lib.getLib prevStage.freebsd.libdl}/lib" "-L${prevStage.freebsd.libc.libgcc}/lib"  "-L${lib.getLib prevStage.llvmPackages_16.compiler-rt}/lib"];
+          };
+          inherit (prevStage.freebsd) libc;
+          inherit (prevStage) gnugrep coreutils;
+          propagateDoc = false;
+          nativeTools = false;
+          nativeLibc = false;
+          cc = prevStage.llvmPackages_16.clang-unwrapped;
+          isClang = true;
+          bintools = stdenv.cc.bintools;
+        }));
       };
       preHook = ''
           export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
