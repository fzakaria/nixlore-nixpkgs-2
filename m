From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/47] deepin.dde-calendar: 5.0.1 -> 5.7.0.5
Date: Tue, 07 Jul 2020 19:36:15 +0000
Message-ID: <92625.patch.f702fbb5250d@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/f702fbb5250dfae2779c12b57c5e09965f82c89b
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/dde-calendar/default.nix | 53 ++++++++++++++-----
 1 file changed, 39 insertions(+), 14 deletions(-)

diff --git a/pkgs/desktops/deepin/dde-calendar/default.nix b/pkgs/desktops/deepin/dde-calendar/default.nix
index 094f3447c6b7..5f0b66197efd 100644
--- a/pkgs/desktops/deepin/dde-calendar/default.nix
+++ b/pkgs/desktops/deepin/dde-calendar/default.nix
@@ -1,48 +1,73 @@
 { stdenv
 , mkDerivation
 , fetchFromGitHub
-, pkgconfig
 , cmake
-, qttools
-, deepin-gettext-tools
-, dtkcore
+, dbus
+, dde-qt-dbus-factory
+, deepin-shortcut-viewer
 , dtkwidget
+, pkg-config
+, qttools
 , deepin
+, wrapGAppsHook
 }:
 
 mkDerivation rec {
   pname = "dde-calendar";
-  version = "5.0.1";
+  version = "5.7.0.5";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "1zzr3crkz4l5l135y0m53vqhv7fkrbvbspk8295swz9gsm3f7ah9";
+    sha256 = "1f7n1w6czpp8v9nipbvaslz6qzmhwk9hkqsda24wppkh2x1n0j55";
   };
 
   nativeBuildInputs = [
     cmake
-    pkgconfig
+    pkg-config
     qttools
-    deepin-gettext-tools
     deepin.setupHook
+    wrapGAppsHook
   ];
 
   buildInputs = [
-    dtkcore
+    dbus
+    dde-qt-dbus-factory
+    deepin-shortcut-viewer
     dtkwidget
   ];
 
   postPatch = ''
     searchHardCodedPaths
-    patchShebangs translate_generation.sh
-    patchShebangs translate_desktop.sh
+    fixPath $out /usr CMakeLists.txt
+    fixPath $out /usr/bin/dde-calendar assets/dbus/com.deepin.Calendar.service
+    substituteInPlace assets/dde-calendar.desktop --replace Exec=dde-calendar Exec=$out/bin/dde-calendar
+    substituteInPlace src/calendarmainwindow.cpp --replace \"deepin-shortcut-viewer\" \"${deepin-shortcut-viewer}/bin/deepin-shortcut-viewer\"
+    substituteInPlace src/main.cpp --replace dbus-send ${dbus}/bin/dbus-send
+
+
+    # Fixes from archlinux
+
+    sed -i '/<QQueue>/a #include <QMouseEvent>' src/daymonthview.cpp
+    sed -i '/<QStylePainter>/a #include <QMouseEvent>' src/schcedulesearchview.cpp
+    sed -i '/include <QJsonObject>/a #include <QMouseEvent>' src/draginfographicsview.cpp
 
-    fixPath $out /usr com.deepin.Calendar.service
+    # Not included in https://github.com/linuxdeepin/dde-calendar/pull/30 yet
+    sed -i '/include <QPainter>/a #include <QPainterPath>' src/schcedulesearchview.cpp src/daymonthview.cpp src/weekheadview.cpp src/customframe.cpp
+    sed -i '/include <QMessageBox>/a #include <QWheelEvent>' src/yearwindow.cpp
+  '';
+
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      "''${qtWrapperArgs[@]}"
+    )
+  '';
 
-    sed -i translate_desktop.sh \
-      -e "s,/usr/bin/deepin-desktop-ts-convert,deepin-desktop-ts-convert,"
+  postFixup = ''
+    searchHardCodedPaths $out
   '';
 
   passthru.updateScript = deepin.updateScript { inherit pname version src; };
