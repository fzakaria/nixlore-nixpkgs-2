From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmlformat: install license to a unique place
Date: Mon, 18 Sep 2023 19:46:59 +0000
Message-ID: <255957.patch.3d26f2703041@nixpkgs.nixlore.dev>
In-Reply-To: <255957@nixpkgs.nixlore.dev>
References: <255957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255957/commits/3d26f2703041e7513ab3e65e61638cfd20f1c01c
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"/LICENSE" is a common file path in packages. Installing multiple
packages providing files with the same path will cause collision
warnings or errors.
---
 pkgs/tools/text/xml/xmlformat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/xml/xmlformat/default.nix b/pkgs/tools/text/xml/xmlformat/default.nix
index 380baa906c27..c4e8b3d3ddcb 100644
--- a/pkgs/tools/text/xml/xmlformat/default.nix
+++ b/pkgs/tools/text/xml/xmlformat/default.nix
@@ -14,9 +14,9 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
-    mkdir -p $out/bin
+    mkdir -p $out/bin $out/usr/share/$pname
     cp ./xmlformat.pl $out/bin/xmlformat
-    cp ./LICENSE $out/
+    cp ./LICENSE $out/usr/share/$pname
   '';
 
   meta = {
