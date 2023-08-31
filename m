From: "Knarkzel" <85593302+knarkzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] It can't find injection script when it's right there
Date: Thu, 31 Aug 2023 19:32:00 +0000
Message-ID: <252627.patch.c9e8971fb018@nixpkgs.nixlore.dev>
In-Reply-To: <252627@nixpkgs.nixlore.dev>
References: <252627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252627/commits/c9e8971fb0182c3aa48f2174e9fb843a8b5c046e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/dorion/default.nix     | 40 +++++++++----------
 1 file changed, 19 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/dorion/default.nix b/pkgs/applications/networking/instant-messengers/dorion/default.nix
index 719e6519a0e42..a69f506c085e2 100644
--- a/pkgs/applications/networking/instant-messengers/dorion/default.nix
+++ b/pkgs/applications/networking/instant-messengers/dorion/default.nix
@@ -1,23 +1,24 @@
-{ stdenv
-, lib
-, dpkg
-, fetchurl
-, autoPatchelfHook
-, wrapGAppsHook
-, webkitgtk
-, glib-networking
-, libappindicator
-, libayatana-appindicator
-, gst_all_1
+{
+  stdenv,
+  lib,
+  dpkg,
+  fetchurl,
+  autoPatchelfHook,
+  wrapGAppsHook,
+  webkitgtk,
+  glib-networking,
+  libappindicator,
+  libayatana-appindicator,
+  gst_all_1,
 }:
-
 stdenv.mkDerivation rec {
   name = "dorion";
   version = "1.0.1";
+  sourceRoot = ".";
 
   src = fetchurl {
-    url = "https://github.com/SpikeHD/Dorion/releases/download/v${version}/dorion_${version}_amd64.deb";
-    sha256 = "sha256-IYqJ5mz+XGHf4GVSW2Mq/z8xWLs4Y4KRWZ6fAtIg2tk=";
+    url = "https://github.com/SpikeHD/Dorion/releases/download/v${version}/Dorion_${version}_amd64_portable.tar.gz";
+    sha256 = "sha256-QvETUcnN2pFSlaXPzylmrqxDrI3aT0/YqwjHsiPpFNk=";
   };
 
   runtimeDependencies = [
@@ -40,20 +41,17 @@ stdenv.mkDerivation rec {
     gst_all_1.gst-plugins-bad
   ];
 
-  unpackCmd = ''
-    dpkg-deb -x $curSrc source
-  '';
-
   installPhase = ''
-    mv usr $out
+    mkdir -p $out/bin
+    mv html icons injection plugins themes dorion $out/bin
   '';
 
   meta = with lib; {
     description = "Tiny alternative Discord client with a smaller footprint, themes and plugins, multi-profile, and more!";
     homepage = "https://github.com/SpikeHD/Dorion";
-    maintainers = [ maintainers.knarkzel ];
+    maintainers = with maintainers; [knarkzel nyanbinary];
     license = licenses.gpl3Only;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    sourceProvenance = with sourceTypes; [binaryNativeCode];
     platforms = platforms.linux;
     mainProgram = "dorion";
   };
