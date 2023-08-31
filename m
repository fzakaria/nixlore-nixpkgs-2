From: "Knarkzel" <85593302+knarkzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Update default.nix
Date: Thu, 31 Aug 2023 19:31:59 +0000
Message-ID: <252627.patch.76b3db274bde@nixpkgs.nixlore.dev>
In-Reply-To: <252627@nixpkgs.nixlore.dev>
References: <252627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252627/commits/76b3db274bde2a90932ac386bfca011bee5ad8cf
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/dorion/default.nix        | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/dorion/default.nix b/pkgs/applications/networking/instant-messengers/dorion/default.nix
index 5c316c25542a0..719e6519a0e42 100644
--- a/pkgs/applications/networking/instant-messengers/dorion/default.nix
+++ b/pkgs/applications/networking/instant-messengers/dorion/default.nix
@@ -8,6 +8,7 @@
 , glib-networking
 , libappindicator
 , libayatana-appindicator
+, gst_all_1
 }:
 
 stdenv.mkDerivation rec {
@@ -19,7 +20,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-IYqJ5mz+XGHf4GVSW2Mq/z8xWLs4Y4KRWZ6fAtIg2tk=";
   };
 
-  runtimeDependencies = [ libappindicator libayatana-appindicator glib-networking ];
+  runtimeDependencies = [
+    libappindicator
+    libayatana-appindicator
+    glib-networking
+  ];
 
   nativeBuildInputs = [
     dpkg
@@ -30,9 +35,14 @@ stdenv.mkDerivation rec {
   buildInputs = [
     webkitgtk
     glib-networking
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
   ];
 
-  unpackCmd = "dpkg-deb -x $curSrc source";
+  unpackCmd = ''
+    dpkg-deb -x $curSrc source
+  '';
 
   installPhase = ''
     mv usr $out
@@ -41,7 +51,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Tiny alternative Discord client with a smaller footprint, themes and plugins, multi-profile, and more!";
     homepage = "https://github.com/SpikeHD/Dorion";
-    maintainers = [ maintainers.nyanbinary ];
+    maintainers = [ maintainers.knarkzel ];
     license = licenses.gpl3Only;
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     platforms = platforms.linux;
