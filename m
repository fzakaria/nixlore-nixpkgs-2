From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] qt-6: update all-packages.nix, add empty qt6-packages.nix
Date: Sat, 16 Oct 2021 14:44:36 +0000
Message-ID: <141883.patch.8a1ed7839267@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/8a1ed7839267c6a728f6ef4b01da23b002360115
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 17 +++++++++++++++++
 pkgs/top-level/qt6-packages.nix | 23 +++++++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/top-level/qt6-packages.nix

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4e51bca0695b..4899bf8a607f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19749,11 +19749,25 @@ with pkgs;
       inherit darwin;
     });
 
+  qt62 = recurseIntoAttrs (makeOverridable
+    (import ../development/libraries/qt-6/6.2) {
+      inherit newScope;
+      inherit lib stdenv fetchurl fetchpatch fetchgit fetchFromGitHub makeSetupHook makeWrapper;
+      inherit bison cups dconf harfbuzz libGL perl gtk3;
+      inherit (gst_all_1) gstreamer gst-plugins-base;
+      inherit llvmPackages_5 darwin;
+    });
+
   libsForQt512 = recurseIntoAttrs (import ./qt5-packages.nix {
     inherit lib pkgs;
     qt5 = qt512;
   });
 
+  libsForQt62 = recurseIntoAttrs (import ./qt6-packages.nix {
+    inherit lib pkgs;
+    qt6 = qt62;
+  });
+
   libsForQt514 = recurseIntoAttrs (import ./qt5-packages.nix {
     inherit lib pkgs;
     qt5 = qt514;
@@ -19774,6 +19788,9 @@ with pkgs;
   qtEnv = qt5.env;
   qt5Full = qt5.full;
 
+  qt6 = qt62;
+  libsForQt6 = libsForQt62;
+
   qtscriptgenerator = callPackage ../development/libraries/qtscriptgenerator { };
 
   quark-engine = callPackage ../tools/security/quark-engine { };
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
new file mode 100644
index 000000000000..8fcbe1d2eee4
--- /dev/null
+++ b/pkgs/top-level/qt6-packages.nix
@@ -0,0 +1,23 @@
+# Qt packages set.
+#
+# Attributes in this file are packages requiring Qt and will be made available
+# for every Qt version. Qt applications are called from `all-packages.nix` via
+# this file.
+
+
+{ lib
+, pkgs
+, qt6
+}:
+
+(lib.makeScope pkgs.newScope ( self:
+
+let
+  libsForQt6 = self;
+  callPackage = self.callPackage;
+
+in (qt6 // {
+
+  inherit qt6;
+
+})))
\ No newline at end of file
