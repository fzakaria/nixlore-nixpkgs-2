From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/47] deepin.deepin-image-viewer: 5.0.0 -> 5.6.3.2
Date: Tue, 07 Jul 2020 19:35:57 +0000
Message-ID: <92625.patch.79a9d3e955b1@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/79a9d3e955b1051796a797bd774ab71d06e2f6f5
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/deepin-image-viewer/default.nix    | 41 ++++++++++++-------
 1 file changed, 27 insertions(+), 14 deletions(-)

diff --git a/pkgs/desktops/deepin/deepin-image-viewer/default.nix b/pkgs/desktops/deepin/deepin-image-viewer/default.nix
index 43c18c85abcb..2a76f29ce84c 100644
--- a/pkgs/desktops/deepin/deepin-image-viewer/default.nix
+++ b/pkgs/desktops/deepin/deepin-image-viewer/default.nix
@@ -1,58 +1,71 @@
 { stdenv
 , mkDerivation
 , fetchFromGitHub
-, pkgconfig
+, pkg-config
 , qmake
-, qttools
-, qtsvg
-, qtx11extras
 , dtkcore
+, dtkgui
 , dtkwidget
-, qt5integration
 , freeimage
-, libraw
+, gio-qt
 , libexif
+, libraw
+, qtmultimedia
+, qtsvg
+, qttools
+, qtx11extras
+, udisks2-qt5
 , deepin
 }:
 
 mkDerivation rec {
   pname = "deepin-image-viewer";
-  version = "5.0.0";
+  version = "5.6.3.2";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "01524hfdy3wvdf07n9b3qb8jdpxzg2hwjpl4gxvr68qws5nbnb3c";
+    sha256 = "02b5dkm9hcjhafvp0s7ssr7zal63xy8z0b8ax466b3dpsmrps851";
   };
 
   nativeBuildInputs = [
-    pkgconfig
+    pkg-config
     qmake
     qttools
     deepin.setupHook
   ];
 
   buildInputs = [
-    qtsvg
-    qtx11extras
     dtkcore
+    dtkgui
     dtkwidget
-    qt5integration
     freeimage
-    libraw
+    gio-qt
     libexif
+    libraw
+    qtmultimedia
+    qtsvg
+    qtx11extras
+    udisks2-qt5
   ];
 
   postPatch = ''
-    searchHardCodedPaths
+    searchHardCodedPaths  # debugging
+
     patchShebangs viewer/generate_translations.sh
+
     fixPath $out /usr viewer/com.deepin.ImageViewer.service
+
     sed -i qimage-plugins/freeimage/freeimage.pro \
            qimage-plugins/libraw/libraw.pro \
       -e "s,\$\$\[QT_INSTALL_PLUGINS\],$out/$qtPluginPrefix,"
   '';
 
+  postFixup = ''
+    searchHardCodedPaths $out  # debugging
+  '';
+
   passthru.updateScript = deepin.updateScript { inherit pname version src; };
 
   meta = with stdenv.lib; {
