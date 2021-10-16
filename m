From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] qimgv: qt5to6 WIP runtime error: plugin wayland is not found
Date: Sat, 16 Oct 2021 14:45:03 +0000
Message-ID: <141883.patch.0f54390bfbf5@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/0f54390bfbf5f29b941793c36c57483311fe4729
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/qimgv/default.nix | 20 +++++++++++++++++++-
 pkgs/top-level/all-packages.nix              |  2 +-
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/qimgv/default.nix b/pkgs/applications/graphics/qimgv/default.nix
index deed3d3b8882..b70a65e8149e 100644
--- a/pkgs/applications/graphics/qimgv/default.nix
+++ b/pkgs/applications/graphics/qimgv/default.nix
@@ -10,6 +10,8 @@
 , mpv
 , opencv4
 , qtbase
+, libglvnd, libxkbcommon, vulkan-headers # TODO should be inherited from qtbase
+, qt5compat
 , qtimageformats
 , qtsvg
 }:
@@ -19,6 +21,7 @@ mkDerivation rec {
   version = "1.0.2";
 
   src = fetchFromGitHub {
+    name = "${pname}-${version}-source";
     owner = "easymodo";
     repo = pname;
     rev = "v${version}";
@@ -35,10 +38,17 @@ mkDerivation rec {
     mpv
     opencv4
     qtbase
+    libglvnd libxkbcommon vulkan-headers
+    qt5compat
     qtimageformats
     qtsvg
   ];
 
+  # FIXME only needed for qt6
+  # set attributes for qt-6/hooks/qmake-hook.sh
+  # TODO better. we do not want to set this for every libsForQt6.callPackage target
+  inherit (qtbase) qtDocPrefix qtQmlPrefix qtPluginPrefix;
+
   postPatch = ''
     sed -i "s@/usr/bin/mpv@${mpv}/bin/mpv@" \
       qimgv/settings.cpp
@@ -50,8 +60,16 @@ mkDerivation rec {
     "--prefix LD_LIBRARY_PATH : ${placeholder "out"}/lib"
   ];
 
+  # FIXME qt6: set this automatically when adding buildInputs = [ qtsvg qt5compat ]
+  preConfigure = ''
+    export QT_ADDITIONAL_PACKAGES_PREFIX_PATH="${qtsvg.dev}:${qt5compat.dev}"
+  '';
+
+  # FIXME qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
+  # "" should be the QT_PLUGIN_PATH, which is set in the wrapper for qimgv
+
   meta = with lib; {
-    description = "A Qt5 image viewer with optional video support";
+    description = "A Qt image viewer with optional video support";
     homepage = "https://github.com/easymodo/qimgv";
     license = licenses.gpl3;
     platforms = platforms.linux;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b5996e960014..cea017214558 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28483,7 +28483,7 @@ with pkgs;
 
   qjackctl = libsForQt5.callPackage ../applications/audio/qjackctl { };
 
-  qimgv = libsForQt5.callPackage ../applications/graphics/qimgv { };
+  qimgv = libsForQt6.callPackage ../applications/graphics/qimgv { };
 
   qlandkartegt = libsForQt514.callPackage ../applications/misc/qlandkartegt {
     gdal = gdal.override {
