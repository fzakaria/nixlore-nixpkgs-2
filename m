From: "Pavel Sobolev" <paveloom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picard: 2.8.5 -> 2.9
Date: Sat, 05 Aug 2023 10:26:28 +0000
Message-ID: <247321.patch.0ba388c9676b@nixpkgs.nixlore.dev>
In-Reply-To: <247321@nixpkgs.nixlore.dev>
References: <247321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247321/commits/0ba388c9676bdbfd62bc5bc59055bc3e197365e7
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/picard/default.nix | 25 +++++++++++++---------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/audio/picard/default.nix b/pkgs/applications/audio/picard/default.nix
index 983457530ad1..76a719c5ba1c 100644
--- a/pkgs/applications/audio/picard/default.nix
+++ b/pkgs/applications/audio/picard/default.nix
@@ -10,21 +10,22 @@
 
 let
   pythonPackages = python3Packages;
-  pyqt5 = if enablePlayback then
-    pythonPackages.pyqt5_with_qtmultimedia
-  else
-    pythonPackages.pyqt5
+  pyqt5 =
+    if enablePlayback then
+      pythonPackages.pyqt5_with_qtmultimedia
+    else
+      pythonPackages.pyqt5
   ;
 in
 pythonPackages.buildPythonApplication rec {
   pname = "picard";
-  version = "2.8.5";
+  version = "2.9";
 
   src = fetchFromGitHub {
     owner = "metabrainz";
-    repo = pname;
+    repo = "picard";
     rev = "refs/tags/release-${version}";
-    sha256 = "sha256-ukqlAXGaqX89U77cM9Ux0RYquT31Ho8ri1Ue7S3+MwQ=";
+    hash = "sha256-ultpLz4u2wBxoL4YbNeZ4Z4NEXBvqpxJ8mzFeGQTt4A=";
   };
 
   nativeBuildInputs = [
@@ -37,6 +38,7 @@ pythonPackages.buildPythonApplication rec {
     gst_all_1.gst-vaapi
     gst_all_1.gstreamer
   ];
+
   buildInputs = [
     qt5.qtbase
     qt5.qtwayland
@@ -56,20 +58,23 @@ pythonPackages.buildPythonApplication rec {
     pyyaml
   ];
 
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
   # In order to spare double wrapping, we use:
   preFixup = ''
     makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   ''
   + lib.optionalString (pyqt5.multimediaEnabled) ''
     makeWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
-  ''
-  ;
+  '';
 
   meta = with lib; {
     homepage = "https://picard.musicbrainz.org/";
     changelog = "https://picard.musicbrainz.org/changelog/";
     description = "The official MusicBrainz tagger";
-    maintainers = with maintainers; [ ehmry ];
+    maintainers = with maintainers; [ ehmry paveloom ];
     license = licenses.gpl2Plus;
     platforms = platforms.all;
   };
