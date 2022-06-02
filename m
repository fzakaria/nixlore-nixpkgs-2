From: "Alex Gherghisan" <alexghr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victor-mono: 1.5.2 -> 1.5.3
Date: Thu, 02 Jun 2022 22:23:01 +0000
Message-ID: <176006.patch.d5dd49a5795c@nixpkgs.nixlore.dev>
In-Reply-To: <176006@nixpkgs.nixlore.dev>
References: <176006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176006/commits/d5dd49a5795c5005de342d16cc27df53114d22ba
X-GitHub-Login: alexghr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/victor-mono/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/fonts/victor-mono/default.nix b/pkgs/data/fonts/victor-mono/default.nix
index 45873e1b7f96..13a575e7d4a7 100644
--- a/pkgs/data/fonts/victor-mono/default.nix
+++ b/pkgs/data/fonts/victor-mono/default.nix
@@ -1,10 +1,11 @@
 { lib, fetchzip }:
 
 let
-  version = "1.5.2";
+  version = "1.5.3";
 in
 fetchzip {
   name = "victor-mono-${version}";
+  stripRoot = false;
 
   # Upstream prefers we download from the website,
   # but we really insist on a more versioned resource.
@@ -17,11 +18,11 @@ fetchzip {
 
   postFetch = ''
     mkdir -p $out/share/fonts/
-    unzip -j $downloadedFile \*.otf -d $out/share/fonts/opentype
-    unzip -j $downloadedFile \*.ttf -d $out/share/fonts/truetype
+    cp --recursive $out/OTF $out/share/fonts/opentype
+    cp --recursive $out/TTF $out/share/fonts/truetype
   '';
 
-  sha256 = "sha256-cNDZh0P/enmoKL/6eHzkgl5ghtai2K9cTgWMVmm8GIA=";
+  sha256 = "sha256-vqsVD5GEzcBoYCCJU7b+ie/cHS2DarIBaGAZZEGSo+A=";
 
   meta = with lib; {
     description = "Free programming font with cursive italics and ligatures";
