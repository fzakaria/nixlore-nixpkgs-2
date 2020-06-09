From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fira-code: 4 -> 5.2
Date: Tue, 09 Jun 2020 00:37:05 +0000
Message-ID: <89859.patch.889fdcde764a@nixpkgs.nixlore.dev>
In-Reply-To: <89859@nixpkgs.nixlore.dev>
References: <89859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89859/commits/889fdcde764a3741a57f8f338ba9b1a7016f91ae
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
  - https://github.com/tonsky/FiraCode/releases/tag/5
  - https://github.com/tonsky/FiraCode/releases/tag/5.1
  - https://github.com/tonsky/FiraCode/releases/tag/5.2
---
 pkgs/data/fonts/fira-code/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/fira-code/default.nix b/pkgs/data/fonts/fira-code/default.nix
index 2048bc797c9b..d194068e6f6a 100644
--- a/pkgs/data/fonts/fira-code/default.nix
+++ b/pkgs/data/fonts/fira-code/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchzip }:
 
 let
-  version = "4";
+  version = "5.2";
 in fetchzip {
   name = "fira-code-${version}";
 
@@ -9,11 +9,12 @@ in fetchzip {
 
   postFetch = ''
     mkdir -p $out/share/fonts
-    unzip -j $downloadedFile \*.otf -d $out/share/fonts/opentype
     unzip -j $downloadedFile \*.ttf -d $out/share/fonts/truetype
+    unzip -j $downloadedFile \*.woff -d $out/share/fonts/woff
+    unzip -j $downloadedFile \*.woff2 -d $out/share/fonts/woff2
   '';
 
-  sha256 = "0n9qkng31ydvpdjc1an4ylpfy4x883c6czhyzvhjsmavd7bv4j9a";
+  sha256 = "0sydwzqm51aklvwzrs3mvp56slgv442y95xbxv5l5qghkcb6mn9k";
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/tonsky/FiraCode";
