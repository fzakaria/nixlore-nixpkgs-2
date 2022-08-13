From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.thumbnail: switch to maintained fork, unstable-2020-01-16 -> 0.4.9
Date: Sat, 13 Aug 2022 06:26:13 +0000
Message-ID: <186391.patch.cedffc07f545@nixpkgs.nixlore.dev>
In-Reply-To: <186391@nixpkgs.nixlore.dev>
References: <186391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186391/commits/cedffc07f545c6556394511f775b6b612ba2f986
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/thumbnail.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/thumbnail.nix b/pkgs/applications/video/mpv/scripts/thumbnail.nix
index 4bee220f4c98..5de9f5b0c6b2 100644
--- a/pkgs/applications/video/mpv/scripts/thumbnail.nix
+++ b/pkgs/applications/video/mpv/scripts/thumbnail.nix
@@ -1,13 +1,13 @@
-{ fetchFromGitHub, lib, python3, stdenvNoCC }:
+{ lib, stdenvNoCC, fetchFromGitHub, python3 }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "mpv_thumbnail_script";
-  version = "unstable-2020-01-16";
+  version = "0.4.9";
 
   src = fetchFromGitHub {
-    owner = "theamm";
+    owner = "marzzzello";
     repo = pname;
-    rev = "682becf5b5115c2a206b4f0bdee413d4be8b5bef";
+    rev = version;
     sha256 = "0dgfrb8ypc5vlq35kzn423fm6l6348ivl85vb6j3ccc9a51xprw3";
   };
 
@@ -28,7 +28,7 @@ stdenvNoCC.mkDerivation rec {
 
   meta = with lib; {
     description = "A lua script to show preview thumbnails in mpv's OSC seekbar";
-    homepage = "https://github.com/theamm/mpv_thumbnail_script";
+    homepage = "https://github.com/marzzzello/mpv_thumbnail_script";
     license = licenses.gpl3Plus;
     platforms = platforms.all;
     maintainers = with maintainers; [ figsoda ];
