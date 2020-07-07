From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/47] deepin.qt5integration: 5.0.0 -> 5.1.0.4
Date: Tue, 07 Jul 2020 19:36:26 +0000
Message-ID: <92625.patch.d4471a1b8923@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/d4471a1b89232323627ed11f5c86bcd351d07841
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/qt5integration/default.nix         | 29 ++++++++++++-------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/desktops/deepin/qt5integration/default.nix b/pkgs/desktops/deepin/qt5integration/default.nix
index e3bbaba068bd..6f68dc6c2508 100644
--- a/pkgs/desktops/deepin/qt5integration/default.nix
+++ b/pkgs/desktops/deepin/qt5integration/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , mkDerivation
 , fetchFromGitHub
-, pkgconfig
+, pkg-config
 , qmake
 , mtdev
 , lxqt
@@ -11,28 +11,31 @@
 , qt5platform-plugins
 , qtstyleplugins
 , dtkcore
+, dtkgui
 , dtkwidget
 , deepin
 }:
 
 mkDerivation rec {
   pname = "qt5integration";
-  version = "5.0.0";
+  version = "5.1.0.4";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "140wb3vcm2ji8jhqdxv8f4shiknia1zk8fssqlp09kzc1cmb4ncy";
+    sha256 = "0ir3dkf1xr92pnmcnxbp43s87wp9fnf6ia7xifls3xqf5msz0mmv";
   };
 
   nativeBuildInputs = [
-    pkgconfig
+    pkg-config
     qmake
+    deepin.setupHook
   ];
 
   buildInputs = [
     dtkcore
+    dtkgui
     dtkwidget
     qt5platform-plugins
     mtdev
@@ -44,14 +47,20 @@ mkDerivation rec {
   ];
 
   postPatch = ''
-    sed -i dstyleplugin/dstyleplugin.pro \
-           platformthemeplugin/qt5deepintheme-plugin.pro \
-           iconengineplugins/svgiconengine/svgiconengine.pro \
-           imageformatplugins/svg/svg.pro \
-      -e "s,\$\$\[QT_INSTALL_PLUGINS\],$out/$qtPluginPrefix,"
+    searchHardCodedPaths # debugging
+
+    # # TODO: use path from dde-file-manager package (which may cause mutual dependences)
+    # substituteInPlace platformthemeplugin/qdeepinfiledialoghelper.cpp \
+    #   --replace /usr/bin/dde-file-manager dde-file-manager
+
+    for f in $(grep -lr QT_INSTALL_PLUGINS); do
+      substituteInPlace "$f" --replace '$$[QT_INSTALL_PLUGINS]' "$out/$qtPluginPrefix"
+    done
   '';
 
-  enableParallelBuilding = true;
+  postFixup = ''
+    searchHardCodedPaths $out # debugging
+  '' ;
 
   passthru.updateScript = deepin.updateScript { inherit pname version src; };
 
