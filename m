From: "Philipp Woelfel" <woelfel@ucalgary.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] file formatting
Date: Sat, 15 Jan 2022 20:02:01 +0000
Message-ID: <155146.patch.cbee72024c30@nixpkgs.nixlore.dev>
In-Reply-To: <155146@nixpkgs.nixlore.dev>
References: <155146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155146/commits/cbee72024c30f9153f6e8db2c33d8f700d8b4722
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/pdfstudioviewer/default.nix          | 61 ++++++++++---------
 1 file changed, 32 insertions(+), 29 deletions(-)

diff --git a/pkgs/applications/misc/pdfstudioviewer/default.nix b/pkgs/applications/misc/pdfstudioviewer/default.nix
index 16549642dbec..87f99e7dc4f3 100644
--- a/pkgs/applications/misc/pdfstudioviewer/default.nix
+++ b/pkgs/applications/misc/pdfstudioviewer/default.nix
@@ -1,23 +1,24 @@
-{ stdenv,
-  lib,
-  makeWrapper,
-  fetchurl,
-  dpkg,
-  makeDesktopItem,
-  copyDesktopItems,
-  autoPatchelfHook,
-  gst_all_1,
-  sane-backends,
-  xorg,
-  gnome2,
-  alsa-lib,
-  libgccjit,
-  jdk11
-  }:
+{ stdenv
+, lib
+, makeWrapper
+, fetchurl
+, dpkg
+, makeDesktopItem
+, copyDesktopItems
+, autoPatchelfHook
+, gst_all_1
+, sane-backends
+, xorg
+, gnome2
+, alsa-lib
+, libgccjit
+, jdk11
+}:
 
 let
   year = "2021";
-in stdenv.mkDerivation rec {
+in
+stdenv.mkDerivation rec {
   pname = "pdfstudioviewer";
   version = "${year}.1.2";
   autoPatchelfIgnoreMissingDeps = true;
@@ -42,18 +43,20 @@ in stdenv.mkDerivation rec {
     jdk11 # only for unpacking .jar.pack files
   ];
 
-  desktopItems = [(makeDesktopItem {
-    name = "${pname}${year}";
-    desktopName = "PDF Studio";
-    genericName = "View and edit PDF files";
-    exec = "${pname} %f";
-    icon = "${pname}${year}";
-    comment = "Views and edits PDF files";
-    mimeType = "application/pdf";
-    categories = "Office";
-    type = "Application";
-    terminal = false;
-  })];
+  desktopItems = [
+    (makeDesktopItem {
+      name = "${pname}${year}";
+      desktopName = "PDF Studio";
+      genericName = "View and edit PDF files";
+      exec = "${pname} %f";
+      icon = "${pname}${year}";
+      comment = "Views and edits PDF files";
+      mimeType = "application/pdf";
+      categories = "Office";
+      type = "Application";
+      terminal = false;
+    })
+  ];
 
   unpackPhase = "dpkg-deb -x $src .";
   dontConfigure = true;
