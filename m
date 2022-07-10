From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] apple_sdk_11_0: refactoring and bug fixes
Date: Sun, 10 Jul 2022 04:54:15 +0000
Message-ID: <180931.patch.a051cd4c159f@nixpkgs.nixlore.dev>
In-Reply-To: <180931@nixpkgs.nixlore.dev>
References: <180931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180931/commits/a051cd4c159f5e63d2fc94e82c8ede5dbccc380b
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix incorrect `LibsystemCross` definition;
- Refactor SDK-specific `stdenv` and `callPackage` to a separate file;
- Fix definition of `hostPlatform` and `buildPlatform` to prevent
  misidentification as a cross-compilation environment; and
- Add `rustPlatform` and GCC stdenvs to `callPackages`.
---
 .../darwin/apple-sdk-11.0/default.nix         | 37 ++----------
 .../apple-sdk-11.0/pkg-compatibility.nix      | 60 +++++++++++++++++++
 2 files changed, 65 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/os-specific/darwin/apple-sdk-11.0/pkg-compatibility.nix

diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
index b29a36177a82..ef1c71796ced 100644
--- a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
+++ b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
@@ -1,4 +1,4 @@
-{ stdenvNoCC, fetchurl, newScope, lib, pkgs
+{ stdenvNoCC, fetchurl, newScope, lib, pkgs, buildPackages, targetPackages
 , stdenv, overrideCC
 , xar, cpio, python3, pbzx }:
 
@@ -46,7 +46,7 @@ let
     inherit MacOSX-SDK;
 
     Libsystem = callPackage ./libSystem.nix {};
-    LibsystemCross = pkgs.darwin.Libsystem;
+    LibsystemCross = packages.Libsystem;
     libcharset = callPackage ./libcharset.nix {};
     libunwind = callPackage ./libunwind.nix {};
     libnetwork = callPackage ./libnetwork.nix {};
@@ -55,35 +55,8 @@ let
     # questionable aliases
     configd = pkgs.darwin.apple_sdk.frameworks.SystemConfiguration;
     IOKit = pkgs.darwin.apple_sdk.frameworks.IOKit;
-
-    callPackage = newScope (lib.optionalAttrs stdenv.isDarwin rec {
-      inherit (pkgs.darwin.apple_sdk_11_0) stdenv;
-      darwin = pkgs.darwin.overrideScope (_: prev: {
-        inherit (prev.darwin.apple_sdk_11_0) Libsystem LibsystemCross libcharset libunwind objc4 configd IOKit Security;
-        apple_sdk = prev.darwin.apple_sdk_11_0;
-        CF = prev.darwin.apple_sdk_11_0.CoreFoundation;
-      });
-      xcodebuild = pkgs.xcbuild.override {
-        inherit (pkgs.darwin.apple_sdk_11_0.frameworks) CoreServices CoreGraphics ImageIO;
-        inherit stdenv;
-      };
-      xcbuild = xcodebuild;
-    });
-
-    stdenv =
-      let
-        clang = stdenv.cc.override {
-          bintools = stdenv.cc.bintools.override { libc = packages.Libsystem; };
-          libc = packages.Libsystem;
-        };
-      in
-      if stdenv.isAarch64 then stdenv
-      else
-        (overrideCC stdenv clang).override {
-          targetPlatform = stdenv.targetPlatform // {
-            darwinMinVersion = "10.12";
-            darwinSdkVersion = "11.0";
-          };
-        };
+  } // import ./pkg-compatibility.nix {
+    inherit lib pkgs stdenv;
+    darwinPackages = packages;
   };
 in packages
diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/pkg-compatibility.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/pkg-compatibility.nix
new file mode 100644
index 000000000000..8cfa7af71f44
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-sdk-11.0/pkg-compatibility.nix
@@ -0,0 +1,60 @@
+{ darwinPackages
+, lib
+, pkgs
+, stdenv
+}:
+
+# Provides overriden stdenv and gccStdenvs plus a callPackage with additional packages that have
+# been overriden to use this SDK instead of the standard one for the target Darwin architecture.
+# This is set up so it should default to the standard stdenv and package environment on non-Darwin
+# platforms. On platforms where this SDK is the default, it should also pass through.
+let
+  needsOverrides = stdenv.isDarwin && stdenv.isx86_64;
+
+  overrideDarwinVersion = platform: darwinMinVersion: darwinSdkVersion: platform // {
+    inherit darwinMinVersion darwinSdkVersion;
+  };
+
+  overridePlatformDarwinVersions = stdenv: darwinMinVersion: darwinSdkVersion: stdenv.override {
+    buildPlatform = overrideDarwinVersion stdenv.buildPlatform darwinMinVersion darwinSdkVersion;
+    hostPlatform = overrideDarwinVersion stdenv.hostPlatform darwinMinVersion darwinSdkVersion;
+    targetPlatform = overrideDarwinVersion stdenv.targetPlatform darwinMinVersion darwinSdkVersion;
+  };
+
+  nixpkgsFun = newArgs: import ./../../../.. (pkgs // newArgs);
+
+  sdkPkgs =
+    if !needsOverrides then pkgs
+    else
+      nixpkgsFun {
+        overlays = [
+          (_: _: {
+            inherit (darwinPackages) stdenv;
+            darwin = pkgs.darwin.overrideScope (_: prev: {
+              inherit (prev.apple_sdk_11_0) Libsystem LibsystemCross libcharset libunwind objc4 configd IOKit Security;
+              apple_sdk = prev.apple_sdk_11_0;
+              CF = prev.apple_sdk_11_0.CoreFoundation;
+            });
+          })
+        ];
+      };
+in
+{
+  callPackage =
+    pkgs.newScope (lib.optionalAttrs needsOverrides {
+      inherit (sdkPkgs) gccStdenv gcc10Stdenv gcc11Stdenv rustPlatform darwin xcbuild xcodebuild;
+      inherit (darwinPackages) stdenv;
+    });
+
+  inherit (sdkPkgs) gccStdenv gcc10StdenvCompat gcc11Stdenv;
+
+  stdenv =
+    let
+      clang = stdenv.cc.override rec {
+        bintools = stdenv.cc.bintools.override { inherit libc; };
+        libc = darwinPackages.Libsystem;
+      };
+    in
+    if !needsOverrides then stdenv
+    else overridePlatformDarwinVersions (pkgs.overrideCC stdenv clang) "10.12" "11.0";
+}
