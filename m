From: "Masanori Ogino" <167209+omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maxima: refactor dependencies
Date: Tue, 27 Oct 2020 08:47:18 +0000
Message-ID: <101830.patch.67dbe61cf2f5@nixpkgs.nixlore.dev>
In-Reply-To: <101830@nixpkgs.nixlore.dev>
References: <101830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101830/commits/67dbe61cf2f553837c12a97dc525c16b0aca6f5f
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since packages are inherited by default, `package ? null` does not work
as a declaration of optional dependency. To solve the problem, I added
`with*` flags and used them consistently.

With this change, the closure size of `maxima` was shrunk from 275429480
bytes to 213117176 bytes (reduced by 22.6%), and that of `maxima-ecl`
was done from 383156392 bytes to 326807728 bytes (reduced by 14.5%).

Signed-off-by: Masanori Ogino <167209+omasanori@users.noreply.github.com>
---
 .../science/math/maxima/default.nix           | 42 ++++++++++++++-----
 pkgs/top-level/all-packages.nix               |  8 ++--
 2 files changed, 35 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/science/math/maxima/default.nix b/pkgs/applications/science/math/maxima/default.nix
index 49ff0d5d5a05..195271a369cd 100644
--- a/pkgs/applications/science/math/maxima/default.nix
+++ b/pkgs/applications/science/math/maxima/default.nix
@@ -1,14 +1,31 @@
-{ stdenv, fetchurl, fetchpatch, sbcl, texinfo, perl, python, makeWrapper, rlwrap ? null
-, tk ? null, gnuplot ? null, ecl ? null, ecl-fasl ? false
+{ stdenv, fetchurl, fetchpatch, gnuplot, texinfo, perl, python, makeWrapper
+, withSbcl ? true, sbcl
+, withEcl ? false, ecl
+, withRlwrap ? false, rlwrap
+, withTk ? false, tk
+, withTests ? false
 }:
 
+#Either SBCL or ECL but not both of them can be used.
+assert withSbcl != withEcl;
+
 let
   name    = "maxima";
   version = "5.42.2";
 
-  searchPath =
-    stdenv.lib.makeBinPath
-      (stdenv.lib.filter (x: x != null) [ sbcl ecl rlwrap tk gnuplot ]);
+  searchPath = stdenv.lib.makeBinPath ([
+  ] ++ stdenv.lib.optionals withSbcl [
+    sbcl
+  ] ++ stdenv.lib.optionals withEcl [
+    ecl
+  ] ++ stdenv.lib.optionals withRlwrap [
+    rlwrap
+  ] ++ stdenv.lib.optionals withTk [
+    tk
+  ] ++ stdenv.lib.optionals withTests [
+    gnuplot
+  ]);
+
 in
 stdenv.mkDerivation ({
   inherit version;
@@ -19,8 +36,13 @@ stdenv.mkDerivation ({
     sha256 = "0kdncy6137sg3rradirxzj10mkcvafxd892zlclwhr9sa7b12zhn";
   };
 
-  buildInputs = stdenv.lib.filter (x: x != null) [
-    sbcl ecl texinfo perl python makeWrapper
+  buildInputs = [
+    texinfo perl python makeWrapper
+  ] ++ stdenv.lib.optionals withSbcl [
+    sbcl
+  ] ++ stdenv.lib.optionals withEcl [
+    ecl
+  ] ++ stdenv.lib.optionals withTests [
     gnuplot   # required in the test suite
   ];
 
@@ -34,7 +56,7 @@ stdenv.mkDerivation ({
     ln -s ../maxima/${version}/emacs $out/share/emacs/site-lisp
     ln -s ../maxima/${version}/doc $out/share/doc/maxima
   ''
-   + (stdenv.lib.optionalString ecl-fasl ''
+   + (stdenv.lib.optionalString withEcl ''
      cp src/binary-ecl/maxima.fas* "$out/lib/maxima/${version}/binary-ecl/"
    '')
   ;
@@ -64,7 +86,7 @@ stdenv.mkDerivation ({
       url = "https://git.sagemath.org/sage.git/plain/build/pkgs/maxima/patches/0001-taylor2-Avoid-blowing-the-stack-when-diff-expand-isn.patch?id=07d6c37d18811e2b377a9689790a7c5e24da16ba";
       sha256 = "0xa0b6cr458zp7lc7qi0flv5ar0r3ivsqhjl0c3clv86di2y522d";
     })
-  ] ++ stdenv.lib.optionals ecl-fasl [
+  ] ++ stdenv.lib.optionals withEcl [
     # build fasl, needed for ECL support
     (fetchpatch {
       url = "https://git.sagemath.org/sage.git/plain/build/pkgs/maxima/patches/maxima.system.patch?id=07d6c37d18811e2b377a9689790a7c5e24da16ba";
@@ -82,7 +104,7 @@ stdenv.mkDerivation ({
   #
   # These failures don't look serious. It would be nice to fix them, but I
   # don't know how and probably won't have the time to find out.
-  doCheck = false;    # try to re-enable after next version update
+  doCheck = withTests;    # try to re-enable after next version update
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3449b4377342..7739b8109504 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26761,13 +26761,11 @@ in
   geogebra = callPackage ../applications/science/math/geogebra { };
   geogebra6 = callPackage ../applications/science/math/geogebra/geogebra6.nix { };
 
-  maxima = callPackage ../applications/science/math/maxima {
-    ecl = null;
-  };
+  maxima = callPackage ../applications/science/math/maxima { };
   maxima-ecl = maxima.override {
     ecl = ecl_16_1_2;
-    ecl-fasl = true;
-    sbcl = null;
+    withEcl = true;
+    withSbcl = false;
   };
 
   mxnet = callPackage ../applications/science/math/mxnet {
