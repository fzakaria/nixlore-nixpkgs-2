From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lumina.lumina: update icon theme caches
Date: Mon, 27 Dec 2021 19:53:09 +0000
Message-ID: <152363.patch.e012556e4555@nixpkgs.nixlore.dev>
In-Reply-To: <152363@nixpkgs.nixlore.dev>
References: <152363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152363/commits/e012556e455558a8b7be57c392613c56fa9973eb
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lumina/lumina/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/desktops/lumina/lumina/default.nix b/pkgs/desktops/lumina/lumina/default.nix
index 61a3b5386622..87a93e5935aa 100644
--- a/pkgs/desktops/lumina/lumina/default.nix
+++ b/pkgs/desktops/lumina/lumina/default.nix
@@ -2,6 +2,7 @@
 , mkDerivation
 , fetchFromGitHub
 , fluxbox
+, hicolor-icon-theme
 , libarchive
 , numlockx
 , qmake
@@ -34,6 +35,7 @@ mkDerivation rec {
 
   buildInputs = [
     fluxbox # window manager for Lumina DE
+    hicolor-icon-theme
     libarchive # make `bsdtar` available for lumina-archiver
     numlockx # required for changing state of numlock at login
     qtbase
@@ -48,6 +50,8 @@ mkDerivation rec {
     xscreensaver
   ];
 
+  dontDropIconThemeCache = true;
+
   patches = [
     ./LuminaOS-NixOS.cpp.patch
   ];
@@ -85,6 +89,12 @@ mkDerivation rec {
     done
   '';
 
+  postInstall = ''
+    for theme in lumina-icons material-design-{dark,light}; do
+      gtk-update-icon-cache $out/share/icons/$theme
+    done
+  '';
+
   qmakeFlags = [
     "LINUX_DISTRO=NixOS"
     "CONFIG+=WITH_I18N"
