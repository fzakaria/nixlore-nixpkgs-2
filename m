From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] R: add texinfo and texlive to nativeBuildInputs for the manuals
Date: Sun, 13 Dec 2026 20:26:24 +0000
Message-ID: <602001.patch.edb20c38e0c5@nixpkgs.nixlore.dev>
In-Reply-To: <602001@nixpkgs.nixlore.dev>
References: <602001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602001/commits/edb20c38e0c547ffce76e2b67b0301337aeece3c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/r/R/package.nix | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/r/R/package.nix b/pkgs/by-name/r/R/package.nix
index c604331346bf..d3b3cd72f401 100644
--- a/pkgs/by-name/r/R/package.nix
+++ b/pkgs/by-name/r/R/package.nix
@@ -43,6 +43,18 @@
 
 assert (!blas.isILP64) && (!lapack.isILP64);
 
+let
+  texlive = texliveSmall.withPackages (
+    ps: with ps; [
+      inconsolata
+      helvetic
+      ps.texinfo
+      fancyvrb
+      cm-super
+      rsfs
+    ]
+  );
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "R";
   version = "4.6.1";
@@ -68,6 +80,10 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     tzdata
     which
+    # makeinfo and texi2dvi build the info and PDF manuals (install-info and
+    # install-pdf); strictDeps keeps buildInputs off the build PATH
+    texinfo
+    texlive
   ];
   buildInputs = [
     bzip2
@@ -83,16 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     pango
     pcre2
     readline
-    (texliveSmall.withPackages (
-      ps: with ps; [
-        inconsolata
-        helvetic
-        ps.texinfo
-        fancyvrb
-        cm-super
-        rsfs
-      ]
-    ))
+    texlive
     xz
     zlib
     less
