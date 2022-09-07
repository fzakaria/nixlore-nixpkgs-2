From: "Alain Zscheile" <zseri.devel@ytrizja.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.3.4.1
Date: Wed, 07 Sep 2022 22:00:27 +0000
Message-ID: <190198.patch.b861fb641551@nixpkgs.nixlore.dev>
In-Reply-To: <190198@nixpkgs.nixlore.dev>
References: <190198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190198/commits/b861fb6415512d7db323f9ea6a366fdc99312e55
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/zrythm/default.nix | 16 +++++++++-------
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
index 0609438b0534..4cb6b215ab38 100644
--- a/pkgs/applications/audio/zrythm/default.nix
+++ b/pkgs/applications/audio/zrythm/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , SDL2
 , alsa-lib
-, libaudec
 , bash
 , bash-completion
 , breeze-icons
@@ -24,12 +23,14 @@
 , help2man
 , json-glib
 , jq
+, libadwaita
+, libaudec
 , libbacktrace
 , libcyaml
 , libgtop
 , libjack2
+, libpanel
 , libpulseaudio
-, libsamplerate
 , libsndfile
 , libsoundio
 , libxml2
@@ -49,6 +50,7 @@
 , rubberband
 , serd
 , sord
+, sox
 , sratom
 , texi2html
 , wrapGAppsHook
@@ -56,19 +58,18 @@
 , xxHash
 , vamp-plugin-sdk
 , zstd
-, libadwaita
 , sassc
 }:
 
 stdenv.mkDerivation rec {
   pname = "zrythm";
-  version = "1.0.0-alpha.28.1.3";
+  version = "1.0.0-beta.3.4.1";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-ERE7I6E3+RmmpnZEtcJL/1v9a37IwFauVsbJvI9gsRQ=";
+    hash = "sha256-J5yS33vShq/xQI2lNWGvskXp8fCBn0gqb4adG16Fnnw=";
   };
 
   nativeBuildInputs = [
@@ -106,12 +107,13 @@ stdenv.mkDerivation rec {
     graphviz
     guile
     json-glib
+    libadwaita
     libbacktrace
     libcyaml
     libgtop
     libjack2
+    libpanel
     libpulseaudio
-    libsamplerate
     libsndfile
     libsoundio
     libyaml
@@ -125,12 +127,12 @@ stdenv.mkDerivation rec {
     rubberband
     serd
     sord
+    sox
     sratom
     vamp-plugin-sdk
     xdg-utils
     xxHash
     zstd
-    libadwaita
     sassc
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e899deec2d7f..8d0856916cd6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36876,6 +36876,8 @@ with pkgs;
 
   zrythm = callPackage ../applications/audio/zrythm {
     inherit (plasma5Packages) breeze-icons;
+    libadwaita = libadwaita1_2;
+    gtk4 = gtk4_8;
   };
 
   zthrottle = callPackage ../tools/misc/zthrottle { };
