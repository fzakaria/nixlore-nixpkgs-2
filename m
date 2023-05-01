From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skribilo: 0.9.5 -> 0.10.0
Date: Mon, 01 May 2023 13:30:18 +0000
Message-ID: <229292.patch.59fa5a2b64dd@nixpkgs.nixlore.dev>
In-Reply-To: <229292@nixpkgs.nixlore.dev>
References: <229292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229292/commits/59fa5a2b64dd9687e5f0f9bff761517f51eb4a65
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/skribilo/default.nix | 26 ++++++++++-----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/typesetting/skribilo/default.nix b/pkgs/tools/typesetting/skribilo/default.nix
index 85031f900849..24b579c49a33 100644
--- a/pkgs/tools/typesetting/skribilo/default.nix
+++ b/pkgs/tools/typesetting/skribilo/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchurl
+, fig2dev
 , gettext
 , ghostscript
 , guile
@@ -10,7 +11,6 @@
 , makeWrapper
 , pkg-config
 , ploticus
-, fig2dev
 , enableEmacs ? false, emacs
 , enableLout ? true, lout
 , enableTex ? true, tex
@@ -18,20 +18,22 @@
 
 let
   inherit (lib) optional;
-in stdenv.mkDerivation rec{
+in stdenv.mkDerivation (finalAttrs: {
   pname = "skribilo";
-  version = "0.9.5";
+  version = "0.10.0";
 
   src = fetchurl {
-    url = "http://download.savannah.nongnu.org/releases/skribilo/${pname}-${version}.tar.gz";
-    sha256 = "sha256-AIJqIcRjT7C0EO6J60gGjERdgAglh0ZU49U9XKPwvwk=";
+    url = "http://download.savannah.nongnu.org/releases/skribilo/skribilo-${finalAttrs.version}.tar.gz";
+    hash = "sha256-jP9I7hds7f1QMmSaNJpGlSvqUOwGcg+CnBzMopIS9Q4=";
   };
 
   nativeBuildInputs = [
-    pkg-config
     makeWrapper
+    pkg-config
   ];
+
   buildInputs = [
+    fig2dev
     gettext
     ghostscript
     guile
@@ -39,7 +41,6 @@ in stdenv.mkDerivation rec{
     guile-reader
     imagemagick
     ploticus
-    fig2dev
   ]
   ++ optional enableEmacs emacs
   ++ optional enableLout lout
@@ -55,7 +56,7 @@ in stdenv.mkDerivation rec{
         --prefix GUILE_LOAD_COMPILED_PATH : "$out/lib/guile/${guileVersion}/site-ccache:$GUILE_LOAD_COMPILED_PATH"
     '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://www.nongnu.org/skribilo/";
     description = "The Ultimate Document Programming Framework";
     longDescription = ''
@@ -70,9 +71,8 @@ in stdenv.mkDerivation rec{
       "markup-less" format that borrows from Emacs' outline mode and from other
       conventions used in emails, Usenet and text.
     '';
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = platforms.unix;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix;
   };
-}
-# TODO: Better Emacs and TeX integration
+})
