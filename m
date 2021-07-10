From: "Mica Semrick" <mica@silentumbrella.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geeqie: 1.5.1 -> 1.6
Date: Sat, 10 Jul 2021 22:57:09 +0000
Message-ID: <129897.patch.2652e7194512@nixpkgs.nixlore.dev>
In-Reply-To: <129897@nixpkgs.nixlore.dev>
References: <129897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129897/commits/2652e719451244ff381da8be87e9c4dd6bd38b3c
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/geeqie/default.nix | 51 ++++++++++++++-----
 1 file changed, 37 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/graphics/geeqie/default.nix b/pkgs/applications/graphics/geeqie/default.nix
index ff1df143141f..10fe4fdd08a1 100644
--- a/pkgs/applications/graphics/geeqie/default.nix
+++ b/pkgs/applications/graphics/geeqie/default.nix
@@ -1,15 +1,31 @@
-{ lib, stdenv, fetchurl, pkg-config, autoconf, automake, gettext, intltool
-, gtk3, lcms2, exiv2, libchamplain, clutter-gtk, ffmpegthumbnailer, fbida
-, wrapGAppsHook, fetchpatch
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkg-config
+, autoconf
+, automake
+, gettext
+, intltool
+, gtk3
+, lcms2
+, exiv2
+, libchamplain
+, clutter-gtk
+, ffmpegthumbnailer
+, fbida
+, wrapGAppsHook
+, fetchpatch
 }:
 
 stdenv.mkDerivation rec {
   pname = "geeqie";
-  version = "1.5.1";
+  version = "1.6";
 
-  src = fetchurl {
-    url = "http://geeqie.org/${pname}-${version}.tar.xz";
-    sha256 = "02m1vqaasin249xx792cdj11xyag8lnanwzxd108y7y34g9xam28";
+  src = fetchFromGitHub {
+    owner = "BestImageViewer";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1i9yd8lddp6b9s9vjjjzbpqj4bvwidxc6kiba6vdrk7dda5akyky";
   };
 
   patches = [
@@ -23,12 +39,23 @@ stdenv.mkDerivation rec {
 
   preConfigure = "./autogen.sh";
 
-  nativeBuildInputs = [ pkg-config autoconf automake gettext intltool
+  nativeBuildInputs = [
+    pkg-config
+    autoconf
+    automake
+    gettext
+    intltool
     wrapGAppsHook
   ];
 
   buildInputs = [
-    gtk3 lcms2 exiv2 libchamplain clutter-gtk ffmpegthumbnailer fbida
+    gtk3
+    lcms2
+    exiv2
+    libchamplain
+    clutter-gtk
+    ffmpegthumbnailer
+    fbida
   ];
 
   postInstall = ''
@@ -42,7 +69,6 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Lightweight GTK based image viewer";
-
     longDescription =
       ''
         Geeqie is a lightweight GTK based image viewer for Unix like
@@ -53,11 +79,8 @@ stdenv.mkDerivation rec {
         image comparison, sorting and managing photo collection.  Geeqie was
         initially based on GQview.
       '';
-
     license = licenses.gpl2Plus;
-
-    homepage = "http://geeqie.sourceforge.net";
-
+    homepage = "https://github.com/BestImageViewer/geeqie";
     maintainers = with maintainers; [ jfrankenau pSub markus1189 ];
     platforms = platforms.gnu ++ platforms.linux;
   };
