From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/47] deepin.dde-launcher: 5.0.0 -> 5.3.0.5
Date: Tue, 07 Jul 2020 19:36:18 +0000
Message-ID: <92625.patch.fd65db462cf7@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/fd65db462cf72016a9a9fdd2090b311094d4c376
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/dde-launcher/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/desktops/deepin/dde-launcher/default.nix b/pkgs/desktops/deepin/dde-launcher/default.nix
index 0a50f7177bae..8aebe94df76f 100644
--- a/pkgs/desktops/deepin/dde-launcher/default.nix
+++ b/pkgs/desktops/deepin/dde-launcher/default.nix
@@ -1,14 +1,13 @@
 { stdenv
 , mkDerivation
 , fetchFromGitHub
-, pkgconfig
+, pkg-config
 , cmake
 , dde-qt-dbus-factory
 , dde-session-ui
 , deepin
 , deepin-desktop-schemas
 , deepin-wallpapers
-, dtkcore
 , dtkwidget
 , gsettings-qt
 , qtsvg
@@ -22,18 +21,18 @@
 
 mkDerivation rec {
   pname = "dde-launcher";
-  version = "5.0.0";
+  version = "5.3.0.5";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "0zh6bb0r3pgjrnw9rba46ghdzza1ka1mv7r1znf8gw24wsjgjcpn";
+    sha256 = "1szdbrkzxmq7ibmmfl75jl3b1dkysbi79hrrrkahn70ik8dj0n3p";
   };
 
   nativeBuildInputs = [
     cmake
-    pkgconfig
+    pkg-config
     qttools
     wrapGAppsHook
     deepin.setupHook
@@ -44,7 +43,6 @@ mkDerivation rec {
     dde-session-ui
     deepin-desktop-schemas
     deepin-wallpapers
-    dtkcore
     dtkwidget
     glib
     gsettings-qt
@@ -63,7 +61,7 @@ mkDerivation rec {
     substituteInPlace src/dbusservices/com.deepin.dde.Launcher.service --replace "/usr" "$out"
 
     substituteInPlace src/historywidget.cpp --replace "xdg-open" "${xdg_utils}/bin/xdg-open"
-    substituteInPlace src/widgets/miniframebottombar.cpp --replace "dde-shutdown" "${dde-session-ui}/bin/dde-shutdown"
+    substituteInPlace src/widgets/miniframerightbar.cpp --replace "dde-shutdown" "${dde-session-ui}/bin/dde-shutdown"
     substituteInPlace src/widgets/miniframerightbar.cpp --replace "which" "${which}/bin/which"
 
     # Uncomment (and remove space after $) after packaging deepin-manual
