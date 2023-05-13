From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "carlito: 20130920 -> 20230309"
Date: Sat, 13 May 2023 11:11:13 +0000
Message-ID: <231651.patch.d443f43656fc@nixpkgs.nixlore.dev>
In-Reply-To: <231651@nixpkgs.nixlore.dev>
References: <231651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231651/commits/d443f43656fc24521aad3cb9ad68a9b5d7771d4c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8050cacb9e1520ca3ad0298f6fa9961889b619d1.
---
 pkgs/data/fonts/carlito/default.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/data/fonts/carlito/default.nix b/pkgs/data/fonts/carlito/default.nix
index db62cb0f1483..283eb21a175f 100644
--- a/pkgs/data/fonts/carlito/default.nix
+++ b/pkgs/data/fonts/carlito/default.nix
@@ -1,27 +1,25 @@
-{ lib, fetchFromGitHub, stdenvNoCC }:
+{ lib, fetchurl, stdenvNoCC }:
 
 stdenvNoCC.mkDerivation rec {
-  pname = "carlito-unstable";
-  version = "20230309";
+  pname = "carlito";
+  version = "20130920";
 
-  src = fetchFromGitHub {
-    owner = "googlefonts";
-    repo = "carlito";
-    rev = "3a810cab78ebd6e2e4eed42af9e8453c4f9b850a";
-    hash = "sha256-U4TvZZ7n7dr1/14oZkF1Eo96ZcdWIDWron70um77w+E=";
+  src = fetchurl {
+    url = "https://commondatastorage.googleapis.com/chromeos-localmirror/distfiles/crosextrafonts-carlito-${version}.tar.gz";
+    sha256 = "sha256-S9ErbLwyHBzxbaduLFhcklzpVqCAZ65vbGTv9sz9r1o=";
   };
 
   installPhase = ''
     mkdir -p $out/etc/fonts/conf.d
     mkdir -p $out/share/fonts/truetype
-    cp -v fonts/ttf/*.ttf $out/share/fonts/truetype
+    cp -v *.ttf $out/share/fonts/truetype
     cp -v ${./calibri-alias.conf} $out/etc/fonts/conf.d/30-calibri.conf
   '';
 
   meta = with lib; {
     # This font doesn't appear to have any official web site but this
     # one provides some good information and samples.
-    homepage = "https://github.com/googlefonts/carlito";
+    homepage = "http://openfontlibrary.org/en/font/carlito";
     description = "A sans-serif font metric-compatible with Microsoft Calibri";
     longDescription = ''
       Carlito is a free font that is metric-compatible with the
