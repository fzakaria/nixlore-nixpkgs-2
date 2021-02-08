From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] mat2: Don't take all of pkgs as input
Date: Mon, 08 Feb 2021 17:11:00 +0000
Message-ID: <112413.patch.14834cab2580@nixpkgs.nixlore.dev>
In-Reply-To: <112413@nixpkgs.nixlore.dev>
References: <112413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112413/commits/14834cab2580209cd063284c1429334bbd2c192f
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mat2/default.nix | 34 ++++++++++++++++++--------------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/misc/mat2/default.nix b/pkgs/tools/misc/mat2/default.nix
index 0b1f91a67544..347e198065f3 100644
--- a/pkgs/tools/misc/mat2/default.nix
+++ b/pkgs/tools/misc/mat2/default.nix
@@ -1,4 +1,5 @@
-{ python3Packages, fetchurl, lib, pkgs }:
+{ python3Packages, fetchurl, lib,
+  bubblewrap, cairo, exiftool, ffmpeg, gdk_pixbuf, librsvg, poppler_gi }:
 
 python3Packages.buildPythonPackage rec {
   pname = "mat2";
@@ -12,25 +13,28 @@ python3Packages.buildPythonPackage rec {
     sha256 = "185shmq35y2qj8ydy9l6v53flv536b8hrmv35b6ly22bczfs99yj";
   };
 
-  propagatedBuildInputs =
-    (with python3Packages; [
-      mutagen
-      pygobject3
-    ]) ++ (with pkgs; [
-      bubblewrap
-      cairo
-      exiftool
-      ffmpeg
-      librsvg
-      poppler_gi
-      gdk_pixbuf
-    ]);
+  propagatedBuildInputs = with python3Packages; [
+    # Python deps
+    mutagen
+    pygobject3
+
+    # Deps called through GObject
+    gdk_pixbuf
+    librsvg
+    poppler_gi
+
+    # External binaries called
+    bubblewrap
+    cairo
+    exiftool
+    ffmpeg
+  ];
 
   # Ensures mat2 is executed with the right interpreter.
   patchPhase = "patchShebangs ./mat2";
 
   # TODO: Figure out why the testsuite fails with bwrap present
-  checkInputs = with pkgs; [ exiftool ffmpeg ];
+  checkInputs = [ exiftool ffmpeg ];
   preCheck = "python3 ./mat2 --check-dependencies";
 
   meta = with lib; {
