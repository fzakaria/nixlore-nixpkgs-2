From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] djvu2pdf: use resholvePackage
Date: Sat, 05 Feb 2022 23:30:23 +0000
Message-ID: <158300.patch.52a8d4a8d6f8@nixpkgs.nixlore.dev>
In-Reply-To: <158300@nixpkgs.nixlore.dev>
References: <158300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158300/commits/52a8d4a8d6f8b29a77c304ed5fb235605d9fff4b
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/djvu2pdf/default.nix | 37 ++++++++++++++++++---
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/typesetting/djvu2pdf/default.nix b/pkgs/tools/typesetting/djvu2pdf/default.nix
index e6c8f80f9d25..e10771460cf3 100644
--- a/pkgs/tools/typesetting/djvu2pdf/default.nix
+++ b/pkgs/tools/typesetting/djvu2pdf/default.nix
@@ -1,6 +1,17 @@
-{ lib, stdenv, makeWrapper, fetchurl, djvulibre, ghostscript, which }:
+{ lib
+, resholve
+, fetchurl
+, bash
+, ncurses
+, coreutils
+, which
+, gawk
+, djvulibre
+, gnugrep
+, ghostscript
+}:
 
-stdenv.mkDerivation rec {
+resholve.mkDerivation rec {
   version = "0.9.2";
   pname = "djvu2pdf";
 
@@ -9,17 +20,33 @@ stdenv.mkDerivation rec {
     sha256 = "0v2ax30m7j1yi4m02nzn9rc4sn4vzqh5vywdh96r64j4pwvn5s5g";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
-
   installPhase = ''
     mkdir -p $out/bin
     cp -p djvu2pdf $out/bin
-    wrapProgram $out/bin/djvu2pdf --prefix PATH : ${lib.makeBinPath [ ghostscript djvulibre which ]}
 
     mkdir -p $out/man/man1
     cp -p djvu2pdf.1.gz $out/man/man1
   '';
 
+  solutions = {
+    default = {
+      scripts = [ "bin/djvu2pdf" ];
+      interpreter = "${bash}/bin/sh";
+      inputs = [
+        ncurses
+        coreutils
+        which
+        gawk
+        gnugrep
+        djvulibre
+        ghostscript
+      ];
+      fix = {
+        "$SEQ" = [ "seq" ];
+      };
+    };
+  };
+
   meta = {
     description = "Convert DjVu files to PDF files";
     homepage = "https://0x2a.at/site/projects/djvu2pdf/";
