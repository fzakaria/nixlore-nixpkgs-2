From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wxGTK3: set pname based on gtk version
Date: Mon, 15 Jun 2020 23:52:09 +0000
Message-ID: <90551.patch.1d55a9658f95@nixpkgs.nixlore.dev>
In-Reply-To: <90551@nixpkgs.nixlore.dev>
References: <90551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90551/commits/1d55a9658f95e473c5388985bbea0b4770049409
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wxwidgets/3.0/default.nix | 6 +++---
 pkgs/development/libraries/wxwidgets/3.1/default.nix | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/wxwidgets/3.0/default.nix b/pkgs/development/libraries/wxwidgets/3.0/default.nix
index da29eacdc0e9..e42b0bdd8b50 100644
--- a/pkgs/development/libraries/wxwidgets/3.0/default.nix
+++ b/pkgs/development/libraries/wxwidgets/3.0/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, fetchurl, pkgconfig
-, libXinerama, libSM, libXxf86vm
+, libXinerama, libSM, libXxf86vm, libnotify
 , gtk2, GConf ? null, gtk3
 , xorgproto, gstreamer, gst-plugins-base, setfile
 , libGLSupported ? stdenv.lib.elem stdenv.hostPlatform.system stdenv.lib.platforms.mesaPlatforms
@@ -20,7 +20,7 @@ assert assertMsg (withGtk2 -> withWebKit == false) "wxGTK30: You cannot enable w
 
 stdenv.mkDerivation rec {
   version = "3.0.4";
-  pname = "wxwidgets";
+  pname = "wxwidgets-gtk${toString (if withGtk2 then 2 else 3)}";
 
   src = fetchFromGitHub {
     owner = "wxWidgets";
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    libXinerama libSM libXxf86vm xorgproto gstreamer gst-plugins-base
+    libXinerama libSM libXxf86vm xorgproto gstreamer gst-plugins-base libnotify
   ] ++ optionals withGtk2 [ gtk2 GConf ]
     ++ optional (!withGtk2) gtk3
     ++ optional withMesa libGLU
diff --git a/pkgs/development/libraries/wxwidgets/3.1/default.nix b/pkgs/development/libraries/wxwidgets/3.1/default.nix
index 790968a88f76..f6eba290b4f3 100644
--- a/pkgs/development/libraries/wxwidgets/3.1/default.nix
+++ b/pkgs/development/libraries/wxwidgets/3.1/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, fetchurl, pkgconfig
-, libXinerama, libSM, libXxf86vm
+, libXinerama, libSM, libXxf86vm, libnotify
 , gtk2, GConf ? null, gtk3
 , xorgproto, gstreamer, gst-plugins-base, setfile
 , libGLSupported ? stdenv.lib.elem stdenv.hostPlatform.system stdenv.lib.platforms.mesaPlatforms
@@ -19,7 +19,7 @@ assert assertMsg (withGtk2 -> withWebKit == false) "wxGTK31: You cannot enable w
 
 stdenv.mkDerivation rec {
   version = "3.1.2";
-  pname = "wxwidgets";
+  pname = "wxwidgets-gtk${toString (if withGtk2 then 2 else 3)}";
 
   src = fetchFromGitHub {
     owner = "wxWidgets";
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    libXinerama libSM libXxf86vm xorgproto gstreamer gst-plugins-base
+    libXinerama libSM libXxf86vm xorgproto gstreamer gst-plugins-base libnotify
   ] ++ optionals withGtk2 [ gtk2 GConf ]
     ++ optional (!withGtk2) gtk3
     ++ optional withMesa libGLU
