From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6Packages.qtstyleplugin-kvantum: init at 1.0.9
Date: Sat, 15 Apr 2023 14:43:11 +0000
Message-ID: <226293.patch.5389313c7a6e@nixpkgs.nixlore.dev>
In-Reply-To: <226293@nixpkgs.nixlore.dev>
References: <226293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226293/commits/5389313c7a6e86546f8cdf11efa348a94d2d39bc
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make qtstyleplugin-kvantum Qt6 compatible.

The Qt6 build only works with CMake, our Qt5 build only works with QMake
(the CMake build fails with qtx11extras).
---
 .../qtstyleplugin-kvantum/default.nix         | 26 ++++++++++++++-----
 pkgs/top-level/qt6-packages.nix               |  2 ++
 2 files changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix b/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix
index 098443319ac6..e13e5159d69a 100644
--- a/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix
+++ b/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix
@@ -2,11 +2,12 @@
 , stdenv
 , fetchFromGitHub
 , fetchpatch
+, cmake
 , qmake
 , qtbase
 , qtsvg
-, qtx11extras
-, kwindowsystem
+, qtx11extras ? null
+, kwindowsystem ? null
 , libX11
 , libXext
 , qttools
@@ -26,22 +27,28 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    qmake
     qttools
     wrapQtAppsHook
-  ];
+  ] ++ (lib.optionals (lib.versionOlder qtbase.version "6") [
+    qmake
+  ]) ++ (lib.optionals (lib.versionAtLeast qtbase.version "6") [
+    cmake
+  ]);
 
   buildInputs = [
     qtbase
     qtsvg
-    qtx11extras
-    kwindowsystem
     libX11
     libXext
-  ];
+  ] ++ (lib.optionals (lib.versionOlder qtbase.version "6") [
+    kwindowsystem
+    qtx11extras
+  ]);
 
   sourceRoot = "source/Kvantum";
 
+  cmakeFlags = lib.optional (lib.versionAtLeast qtbase.version "6") "-DENABLE_QT5=OFF";
+
   patches = [
     (fetchpatch {
       # add xdg dirs support
@@ -55,6 +62,11 @@ stdenv.mkDerivation rec {
     # Fix plugin dir
     substituteInPlace style/style.pro \
       --replace "\$\$[QT_INSTALL_PLUGINS]" "$out/$qtPluginPrefix"
+    sed -i style/CMakeLists.txt -e "s#set(KVANTUM_STYLE_DIR .*)#set(KVANTUM_STYLE_DIR \"$out/$qtPluginPrefix/styles/\")#g"
+
+    # Install themes for Qt6
+    substituteInPlace CMakeLists.txt \
+      --replace 'if(ENABLE_QT5)' $'add_subdirectory(themes)\nif(ENABLE_QT5)'
   '';
 
   passthru.updateScript = gitUpdater {
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 9d6a58cb3b52..1f04b49b70da 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -42,4 +42,6 @@ in
     qt6Support = true;
     suffix = "qt6";
   };
+
+  qtstyleplugin-kvantum = callPackage ../development/libraries/qtstyleplugin-kvantum { };
 })))
