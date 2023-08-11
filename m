From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] glibc: make LD_FALLBACK_PATH patch optional and make a config option for it
Date: Fri, 11 Aug 2023 14:50:01 +0000
Message-ID: <248547.patch.99d35e593714@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547/commits/99d35e5937143c5ed60964ec5beba9e6dbe290ec
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/common.nix  |  7 +++----
 pkgs/development/libraries/glibc/default.nix | 11 +++++++---
 pkgs/top-level/config.nix                    | 21 ++++++++++++++++++++
 3 files changed, 32 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index a46d50b782c2..5a5819d079ed 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -35,6 +35,7 @@
 { pname
 , withLinuxHeaders ? false
 , profilingLibraries ? false
+, withLdFallbackPatch ? false
 , withGd ? false
 , enableCET ? false
 , extraBuildInputs ? []
@@ -81,9 +82,6 @@ stdenv.mkDerivation ({
       /* Don't use /etc/ld.so.preload, but /etc/ld-nix.so.preload.  */
       ./dont-use-system-ld-so-preload.patch
 
-      /* Implement LD_FALLBACK_PATH */
-      ./ld-fallback.patch
-
       /* The command "getconf CS_PATH" returns the default search path
          "/bin:/usr/bin", which is inappropriate on NixOS machines. This
          patch extends the search path by "/run/current-system/sw/bin". */
@@ -104,6 +102,7 @@ stdenv.mkDerivation ({
       */
       ./reenable_DT_HASH.patch
     ]
+    ++ lib.optional withLdFallbackPatch ./ld-fallback.patch
     /* NVCC does not support ARM intrinsics. Since <math.h> is pulled in by almost
        every HPC piece of software, without this patch CUDA compilation on ARM
        is effectively broken. See
@@ -216,7 +215,7 @@ stdenv.mkDerivation ({
   passthru = { inherit version; minorRelease = version; };
 }
 
-// (removeAttrs args [ "withLinuxHeaders" "withGd" "enableCET" "postInstall" "makeFlags" ]) //
+// (removeAttrs args [ "withLinuxHeaders" "withLdFallbackPatch" "withGd" "enableCET" "postInstall" "makeFlags" ]) //
 
 {
   src = fetchurl {
diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
index e07c354aa4e0..de9204532283 100644
--- a/pkgs/development/libraries/glibc/default.nix
+++ b/pkgs/development/libraries/glibc/default.nix
@@ -1,6 +1,8 @@
-{ lib, stdenv, callPackage
+{ lib, config
+, stdenv, callPackage
 , withLinuxHeaders ? true
 , profilingLibraries ? false
+, withLdFallbackPatch ? config.glibc.withLdFallbackPatch
 , withGd ? false
 , enableCET ? if stdenv.hostPlatform.isx86_64 then "permissive" else false
 , pkgsBuildBuild
@@ -16,8 +18,11 @@ let
 in
 
 (callPackage ./common.nix { inherit stdenv; } {
-  inherit withLinuxHeaders withGd profilingLibraries enableCET;
-  pname = "glibc" + lib.optionalString withGd "-gd" + lib.optionalString (stdenv.cc.isGNU && libgcc==null) "-nolibgcc";
+  inherit withLinuxHeaders withLdFallbackPatch withGd profilingLibraries enableCET;
+  pname = "glibc"
+    + lib.optionalString withLdFallbackPatch "-ldfallback"
+    + lib.optionalString withGd "-gd"
+    + lib.optionalString (stdenv.cc.isGNU && libgcc==null) "-nolibgcc";
 }).overrideAttrs(previousAttrs: {
 
     # Note:
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 7406ec92fd5c..ad5770a298bf 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -128,6 +128,27 @@ let
       '';
     };
 
+    glibc.withLdFallbackPatch = mkMassRebuild {
+      description = lib.mdDoc ''
+        Whether to build `glibc` with LD_FALLBACK_PATH patch enabled by
+        default.
+
+        In short: the patch implements LD_FALLBACK_PATH environment variable
+        that provides a way to override system libraries without the need for
+        any `chroot`s. This is very useful for overriding CUDA, OpenCL, libGL,
+        and similar vendor-specific libraries per-application (especially
+        while doing development of said application) or for running
+        closed-source programs (like games) requiring specific versions of
+        system libraries.
+
+        See `pkgs/development/libraries/glibc/ld-fallback.patch` for more
+        info.
+
+        Changing the default will cause a mass rebuild.
+      '';
+      # I.e., see ../development/libraries/glibc/ld-fallback.patch
+    };
+
     cudaSupport = mkMassRebuild {
       feature = "build packages with CUDA support by default";
     };
