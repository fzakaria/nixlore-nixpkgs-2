From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] qt6: fix all-packages.nix
Date: Sat, 16 Oct 2021 14:46:09 +0000
Message-ID: <141883.patch.cd279dffd7e0@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/cd279dffd7e0d91442bbd141006d4dbde47967a7
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 087e35cd0c24..2f70274d4ed6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19763,11 +19763,6 @@ with pkgs;
     qt5 = qt512;
   });
 
-  libsForQt62 = recurseIntoAttrs (import ./qt6-packages.nix {
-    inherit lib pkgs;
-    qt6 = qt62;
-  });
-
   libsForQt514 = recurseIntoAttrs (import ./qt5-packages.nix {
     inherit lib pkgs;
     qt5 = qt514;
@@ -19778,18 +19773,26 @@ with pkgs;
     qt5 = qt515;
   });
 
+  libsForQt62 = recurseIntoAttrs (import ./qt6-packages.nix {
+    inherit lib pkgs;
+    qt6 = qt62;
+  });
+
   # TODO bump to 5.14 on darwin once it's not broken; see #95199
   qt5 =        if stdenv.hostPlatform.isDarwin then qt512 else qt515;
   libsForQt5 = if stdenv.hostPlatform.isDarwin then libsForQt512 else libsForQt515;
 
+  qt6 = qt62;
+  libsForQt6 = libsForQt62;
+
   # plasma5Packages maps to the Qt5 packages set that is used to build the plasma5 desktop
   plasma5Packages = libsForQt515;
 
   qtEnv = qt5.env;
   qt5Full = qt5.full;
 
-  qt6 = qt62;
-  libsForQt6 = libsForQt62;
+  qt6Env = qt6.env;
+  qt6Full = qt6.full;
 
 
   qtscriptgenerator = callPackage ../development/libraries/qtscriptgenerator { };
@@ -28483,7 +28486,7 @@ with pkgs;
 
   qjackctl = libsForQt5.callPackage ../applications/audio/qjackctl { };
 
-  qimgv = libsForQt6.callPackage ../applications/graphics/qimgv { };
+  qimgv = libsForQt5.callPackage ../applications/graphics/qimgv { };
 
   qlandkartegt = libsForQt514.callPackage ../applications/misc/qlandkartegt {
     gdal = gdal.override {
