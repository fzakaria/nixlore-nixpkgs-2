From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ipaexfont: use mkDerivation
Date: Sat, 01 Oct 2022 16:30:18 +0000
Message-ID: <193933.patch.4264812cf35e@nixpkgs.nixlore.dev>
In-Reply-To: <193933@nixpkgs.nixlore.dev>
References: <193933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193933/commits/4264812cf35e02d0c2f39f43a6db69d3792096c1
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/ipaexfont/default.nix | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/data/fonts/ipaexfont/default.nix b/pkgs/data/fonts/ipaexfont/default.nix
index 5223bc499d5c..9b3cec1693d9 100644
--- a/pkgs/data/fonts/ipaexfont/default.nix
+++ b/pkgs/data/fonts/ipaexfont/default.nix
@@ -1,16 +1,23 @@
-{ lib, fetchzip }:
+{ lib, stdenv, fetchzip }:
 
-fetchzip {
-  name = "ipaexfont-004.01";
+stdenv.mkDerivation {
+  pname = "ipaexfont";
+  version = "4.01";
 
-  url = "https://moji.or.jp/wp-content/ipafont/IPAexfont/IPAexfont00401.zip";
+  src = fetchzip {
+    url = "https://moji.or.jp/wp-content/ipafont/IPAexfont/IPAexfont00401.zip";
+    hash = "sha256-/87qJIb+v4qrtDy+ApfXxh59reOk+6RhGqFN98mc+8Q=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
 
-  postFetch = ''
-    mkdir -p $out/share/fonts
-    unzip -j $downloadedFile \*.ttf -d $out/share/fonts/opentype
+  installPhase = ''
+    install -D -m 644 -t "$out/share/fonts/truetype" *.ttf
   '';
 
-  sha256 = "0wp369kri33kb1mmiq4lpl9i4xnacw9fj63ycmkmlkq64s8qnjnx";
+  outputHashMode = "recursive";
+  outputHash = "sha256-11NYDZ3umJqU+oqkfJgrmNHb5nJmOM0ShuAmhCZ+fb4=";
 
   meta = with lib; {
     description = "Japanese font package with Mincho and Gothic fonts";
