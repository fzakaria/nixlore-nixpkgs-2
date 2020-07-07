From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/47] deepin.dtkwidget: 2.1.1 -> 5.2.2.3
Date: Tue, 07 Jul 2020 19:36:14 +0000
Message-ID: <92625.patch.1a583592a380@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/1a583592a3801ca9955c40827ec6d366e14386fe
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/dtkwidget/default.nix | 30 ++++++++++++++--------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/desktops/deepin/dtkwidget/default.nix b/pkgs/desktops/deepin/dtkwidget/default.nix
index 9be222830db4..ae654b09beba 100644
--- a/pkgs/desktops/deepin/dtkwidget/default.nix
+++ b/pkgs/desktops/deepin/dtkwidget/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , mkDerivation
 , fetchFromGitHub
-, pkgconfig
+, pkg-config
 , qmake
 , qttools
 , qtmultimedia
@@ -11,25 +11,26 @@
 , libstartup_notification
 , gsettings-qt
 , dde-qt-dbus-factory
-, dtkcore
+, dtkgui
 , deepin
 }:
 
 mkDerivation rec {
   pname = "dtkwidget";
-  version = "2.1.1";
+  version = "5.2.2.3";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "0yqrm1p0k1843ldvcd79dxl26ybyl5kljl6vwhzc58sx7pw4qmvh";
+    sha256 = "02p6dd3skwflbmcw2qbfm2y597h7pdnknhsqj3k840isx7hi8hbv";
   };
 
   nativeBuildInputs = [
-    pkgconfig
+    pkg-config
     qmake
     qttools
+    deepin.setupHook
   ];
 
   buildInputs = [
@@ -40,18 +41,25 @@ mkDerivation rec {
     libstartup_notification
     gsettings-qt
     dde-qt-dbus-factory
-    dtkcore
   ];
 
-  outRef = placeholder "out";
+  propagatedBuildInputs = [
+    dtkgui
+  ];
 
   qmakeFlags = [
-    "INCLUDE_INSTALL_DIR=${outRef}/include"
-    "LIB_INSTALL_DIR=${outRef}/lib"
-    "QT_HOST_DATA=${outRef}"
+    "MKSPECS_INSTALL_DIR=${placeholder "out"}/mkspecs"
+    "QMAKE_PKGCONFIG_PREFIX=${placeholder "out"}"
   ];
 
-  enableParallelBuilding = true;
+  postPatch = ''
+    searchHardCodedPaths  # debugging
+  '';
+
+  postFixup = ''
+    wrapQtApp $out/lib/libdtk-*/DWidget/bin/dtk-svgc
+    searchHardCodedPaths $out  # debugging
+  '';
 
   passthru.updateScript = deepin.updateScript { inherit pname version src; };
 
