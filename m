From: =?utf-8?q?Andr=C3=A9-Patrick_Bubel?= <code@apb.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super-slicer-latest: 2.4.58.3 -> 2.4.58.5
Date: Sun, 09 Oct 2022 06:06:19 +0000
Message-ID: <195185.patch.8c483c5748c3@nixpkgs.nixlore.dev>
In-Reply-To: <195185@nixpkgs.nixlore.dev>
References: <195185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195185/commits/8c483c5748c3cbd12a7b51139507a9c4d679715b
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/super-slicer.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
index 147f3484f18f..bf4bc75aa05d 100644
--- a/pkgs/applications/misc/prusa-slicer/super-slicer.nix
+++ b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, fetchpatch, makeDesktopItem, prusa-slicer }:
+{ lib, fetchFromGitHub, fetchpatch, makeDesktopItem, prusa-slicer, wxGTK31-gtk3, libspnav }:
 let
   appname = "SuperSlicer";
   pname = "super-slicer";
@@ -11,8 +11,8 @@ let
       patches = null;
     };
     latest = {
-      version = "2.4.58.3";
-      sha256 = "sha256-pEZcBEvK4Mq8nytiXLJvta7Bk6qZRJfTNrYz7N/aUAE=";
+      version = "2.4.58.5";
+      sha256 = "sha256-UywxEGedXaBUTKojEkbkuejI6SdPSkPxTJMwUDNW6W0=";
       patches = [
         # Fix detection of TBB, see https://github.com/prusa3d/PrusaSlicer/issues/6355
         (fetchpatch {
@@ -60,6 +60,10 @@ let
       "-DSLIC3R_BUILD_TESTS=0"
     ];
 
+    buildInputs = super.buildInputs ++ [
+      libspnav
+    ];
+
     desktopItems = [
       (makeDesktopItem {
         name = "superslicer";
