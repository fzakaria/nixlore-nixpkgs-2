From: =?utf-8?q?Tristan_Dani=C3=ABl_Maat?= <tm@tlater.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] WIP: Use `find` instead of hacking around readDir to find patches
Date: Tue, 31 Aug 2021 22:58:10 +0000
Message-ID: <136343.patch.05514bb08b55@nixpkgs.nixlore.dev>
In-Reply-To: <136343@nixpkgs.nixlore.dev>
References: <136343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136343/commits/05514bb08b558ca1e12a39d0668f8f66ee0e61f2
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/packages.nix           | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index 37d53d1616bb..0cad91d9ac1a 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -143,14 +143,12 @@ rec {
     postUnpack = ''
       cp -r ${lwPatches}/source_files/browser "$sourceRoot"
       chmod -R u+w "$sourceRoot/browser"
+
+      # Apply the librewolf patches to create our source tree
+      find '${lwPatches}/patches' -name '*.patch' -printf 'applying patch %p\n' -exec patch -p1 {} \;
     '';
 
-    patches = let
-      readSubdir = subdir:
-        filter (hasSuffix ".patch")
-        (map (path: "${lwPatches}/${subdir}/${path}")
-          (attrNames (readDir "${lwPatches}/${subdir}")));
-    in (readSubdir "patches") ++ (readSubdir "patches/sed-patches") ++ [
+    patches = [
       # An additional patch to fix a wayland compilation issue
       # that librewolf tickles out
       (fetchpatch {
