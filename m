From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pyside2: allow disabling qtwebengine
Date: Mon, 21 Mar 2022 00:54:10 +0000
Message-ID: <165042.patch.c70fd5470d22@nixpkgs.nixlore.dev>
In-Reply-To: <165042@nixpkgs.nixlore.dev>
References: <165042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165042/commits/c70fd5470d226cbd151b3792fc5917ea5ece1c12
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building without qtwebengine reduces closure size by quite a bit and compile times by ̃~50% (?)
qtwebengine is also notoriously slow to compile, so allowing programs to build without it speeds up rebuilds significantly
---
 pkgs/development/python-modules/pyside2/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyside2/default.nix b/pkgs/development/python-modules/pyside2/default.nix
index bf16e1522dde..0707e3e9aec3 100644
--- a/pkgs/development/python-modules/pyside2/default.nix
+++ b/pkgs/development/python-modules/pyside2/default.nix
@@ -1,5 +1,6 @@
 { python, fetchurl, lib, stdenv,
-  cmake, ninja, qt5, shiboken2 }:
+  cmake, ninja, qt5, shiboken2,
+  enableQtwebengine ? true }:
 
 stdenv.mkDerivation rec {
   pname = "pyside2";
@@ -26,8 +27,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ninja qt5.qmake python ];
   buildInputs = with qt5; [
     qtbase qtxmlpatterns qtmultimedia qttools qtx11extras qtlocation qtscript
-    qtwebsockets qtwebengine qtwebchannel qtcharts qtsensors qtsvg
-  ];
+    qtwebsockets qtwebchannel qtcharts qtsensors qtsvg
+  ] ++ lib.optional enableQtwebengine qt5.qtwebengine;
   propagatedBuildInputs = [ shiboken2 ];
 
   dontWrapQtApps = true;
