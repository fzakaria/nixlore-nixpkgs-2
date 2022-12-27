From: "Miao, ZhiCheng" <miao@superfluid.finance>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python.pkgs.pyside2: bugfix
Date: Tue, 27 Dec 2022 11:19:04 +0000
Message-ID: <207957.patch.7d646eeb90a2@nixpkgs.nixlore.dev>
In-Reply-To: <207957@nixpkgs.nixlore.dev>
References: <207957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207957/commits/7d646eeb90a228476baa0affe8c57d333c3ff99c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building python.pkgs.pyside2 fails for python version older than 3.9,
due to crypt.h header issue related to older glibc (#202262).

The fix is to use libxrypto for these older python versions.

(cherry picked from commit 9ad22ebf62d4ff8278ed64d38b23c1c875af9f5a)
---
 .../python-modules/pyside2/default.nix        | 39 +++++++++++++++----
 1 file changed, 32 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pyside2/default.nix b/pkgs/development/python-modules/pyside2/default.nix
index 5826ed7be160..9d6a3c640798 100644
--- a/pkgs/development/python-modules/pyside2/default.nix
+++ b/pkgs/development/python-modules/pyside2/default.nix
@@ -1,5 +1,13 @@
-{ python, fetchurl, lib, stdenv,
-  cmake, ninja, qt5, shiboken2 }:
+{ python
+, fetchurl
+, lib
+, stdenv
+, cmake
+, libxcrypt
+, ninja
+, qt5
+, shiboken2
+}:
 
 stdenv.mkDerivation rec {
   pname = "pyside2";
@@ -26,12 +34,29 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_COMPILE = "-I${qt5.qtdeclarative.dev}/include/QtQuick/${qt5.qtdeclarative.version}/QtQuick";
 
   nativeBuildInputs = [ cmake ninja qt5.qmake python ];
+
   buildInputs = (with qt5; [
-    qtbase qtxmlpatterns qtmultimedia qttools qtx11extras qtlocation qtscript
-    qtwebsockets qtwebengine qtwebchannel qtcharts qtsensors qtsvg
-  ]) ++ [
-    python.pkgs.setuptools
-  ];
+    qtbase
+    qtxmlpatterns
+    qtmultimedia
+    qttools
+    qtx11extras
+    qtlocation
+    qtscript
+    qtwebsockets
+    qtwebengine
+    qtwebchannel
+    qtcharts
+    qtsensors
+    qtsvg
+  ]) ++ (with python.pkgs; [
+    setuptools
+  ]) ++ (lib.optionals (python.pythonOlder "3.9") [
+    # see similar issue: 202262
+    # libxcrypt is required for crypt.h for building older python modules
+    libxcrypt
+  ]);
+
   propagatedBuildInputs = [ shiboken2 ];
 
   dontWrapQtApps = true;
