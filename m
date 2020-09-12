From: =?utf-8?q?=D0=A1=D1=83=D1=85=D0=B0=D1=80=D0=B8=D0=BA?= <65870+suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] carla: 2.1.1 -> 2.2.0-RC2
Date: Sat, 12 Sep 2020 11:52:55 +0000
Message-ID: <97834.patch.a6a14ef4c1ae@nixpkgs.nixlore.dev>
In-Reply-To: <97834@nixpkgs.nixlore.dev>
References: <97834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97834/commits/a6a14ef4c1ae375e5b5c34de16041715d82be511
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/carla/default.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
index 110507616616..497d5f4a37d5 100644
--- a/pkgs/applications/audio/carla/default.nix
+++ b/pkgs/applications/audio/carla/default.nix
@@ -1,9 +1,11 @@
-{ stdenv, fetchFromGitHub, alsaLib, file, fluidsynth, ffmpeg_3, jack2,
-  liblo, libpulseaudio, libsndfile, pkgconfig, python3Packages,
-  which, withFrontend ? true,
-  withQt ? true, qtbase ? null, wrapQtAppsHook ? null,
-  withGtk2 ? true, gtk2 ? null,
-  withGtk3 ? true, gtk3 ? null }:
+{ stdenv, fetchFromGitHub, alsaLib, file, fluidsynth, ffmpeg_3, jack2
+, libX11, libXcursor, libXext, freetype
+, liblo, libpulseaudio, libsndfile, pkgconfig, python3Packages
+, which, withFrontend ? true
+, withQt ? true, qtbase ? null, wrapQtAppsHook ? null
+, withGtk2 ? true, gtk2 ? null
+, withGtk3 ? true, gtk3 ? null
+}:
 
 with stdenv.lib;
 
@@ -15,13 +17,13 @@ assert withGtk3 -> gtk3 != null;
 
 stdenv.mkDerivation rec {
   pname = "carla";
-  version = "2.1.1";
+  version = "2.2.0-RC2";
 
   src = fetchFromGitHub {
     owner = "falkTX";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0c3y4a6cgi4bv1mg57i3qn5ia6pqjqlaylvkapj6bmpsw71ig22g";
+    sha256 = "0jbmn3399qyhn8j39lfv8jql26smaar10k2ycy510z37lfz78kn8";
   };
 
   nativeBuildInputs = [
@@ -33,6 +35,7 @@ stdenv.mkDerivation rec {
   ] ++ optional withFrontend pyqt5;
 
   buildInputs = [
+    libX11 libXcursor libXext freetype
     file liblo alsaLib fluidsynth ffmpeg_3 jack2 libpulseaudio libsndfile
   ] ++ pythonPath
     ++ optional withQt qtbase
