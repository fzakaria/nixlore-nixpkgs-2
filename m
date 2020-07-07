From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/47] deepin.qt5platform-plugins: 5.0.11 -> 5.0.15
Date: Tue, 07 Jul 2020 19:36:27 +0000
Message-ID: <92625.patch.053c04d80f9e@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/053c04d80f9e4fdb5d841b290437caacfe1626f0
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/qt5platform-plugins/default.nix    | 38 ++++++++++++-------
 1 file changed, 25 insertions(+), 13 deletions(-)

diff --git a/pkgs/desktops/deepin/qt5platform-plugins/default.nix b/pkgs/desktops/deepin/qt5platform-plugins/default.nix
index 33e4863c0d94..db109a0e7c68 100644
--- a/pkgs/desktops/deepin/qt5platform-plugins/default.nix
+++ b/pkgs/desktops/deepin/qt5platform-plugins/default.nix
@@ -1,26 +1,28 @@
 { stdenv
 , mkDerivation
 , fetchFromGitHub
-, pkgconfig
+, fetchpatch
+, pkg-config
 , qmake
-, qtx11extras
-, libSM
-, mtdev
 , cairo
 , deepin
+, libSM
+, mtdev
 , qtbase
+, qtwayland
+, qtx11extras
 }:
 
 mkDerivation rec {
   pname = "qt5platform-plugins";
-  version = "5.0.11";
+  version = "5.0.15";
 
   srcs = [
     (fetchFromGitHub {
       owner = "linuxdeepin";
       repo = pname;
       rev = version;
-      sha256 = "14xkr3p49716jc9v7ksj6jgcmfa65qicqrmablizfi71srg3z2pr";
+      sha256 = "1hmg86rfc8g4q1sdljd0wh66w9a2j9x3rvq0bzsk8xvv9im8kgmp";
     })
     qtbase.src
   ];
@@ -28,29 +30,39 @@ mkDerivation rec {
   sourceRoot = "source";
 
   nativeBuildInputs = [
-    pkgconfig
+    pkg-config
     qmake
+    deepin.setupHook
   ];
 
   buildInputs = [
-    qtx11extras
+    cairo
     libSM
     mtdev
-    cairo
     qtbase
+    qtwayland
+    qtx11extras
   ];
 
   postPatch = ''
-    # The Qt5 platforms plugin is vendored in the package, however what's there is not always up-to-date with what's in nixpkgs.
-    # We simply copy the headers from qtbase's source tarball.
-    mkdir -p platformplugin/libqt5xcbqpa-dev/${qtbase.version}
-    cp -r ../qtbase-everywhere-src-${qtbase.version}/src/plugins/platforms/xcb/*.h platformplugin/libqt5xcbqpa-dev/${qtbase.version}/
+    searchHardCodedPaths  # debuging
+
+    # The Qt5 platforms plugin is vendored in the package, however what is there is not always up-to-date with what is in nixpkgs.
+    # We simply link the headers from qtbase's source tarball.
+    ln -sr ../qtbase-everywhere-src-${qtbase.version}/src/plugins/platforms/xcb xcb/libqt5xcbqpa-dev/${qtbase.version}
+
+    # Disable wayland for now: https://github.com/linuxdeepin/qt5platform-plugins/issues/47
+    sed -i '/wayland/d' qt5platform-plugins.pro
   '';
 
   qmakeFlags = [
     "INSTALL_PATH=${placeholder "out"}/${qtbase.qtPluginPrefix}/platforms"
   ];
 
+  postFixup = ''
+    searchHardCodedPaths -a $out  # debuging
+  '';
+
   passthru.updateScript = deepin.updateScript { inherit pname version; src = (builtins.head srcs); };
 
   meta = with stdenv.lib; {
