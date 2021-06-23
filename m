From: "Payas Relekar" <relekarpayas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nyxt: 2.0.0 -> 2.2.3
Date: Wed, 23 Jun 2021 13:55:54 +0000
Message-ID: <127906.patch.355a6e451c63@nixpkgs.nixlore.dev>
In-Reply-To: <127906@nixpkgs.nixlore.dev>
References: <127906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127906/commits/355a6e451c63367e74e03d9f985cc9f24e39d5be
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lisp-modules/lisp-packages.nix            | 169 ++++++++++--------
 1 file changed, 98 insertions(+), 71 deletions(-)

diff --git a/pkgs/development/lisp-modules/lisp-packages.nix b/pkgs/development/lisp-modules/lisp-packages.nix
index 4b3ecb1a0f0a..cc4807ed4ff4 100644
--- a/pkgs/development/lisp-modules/lisp-packages.nix
+++ b/pkgs/development/lisp-modules/lisp-packages.nix
@@ -1,19 +1,19 @@
-{lib, stdenv, clwrapper, pkgs, sbcl, coreutils, nix, asdf}:
+{ lib, stdenv, clwrapper, pkgs, sbcl, coreutils, nix, asdf }:
 let lispPackages = rec {
   inherit lib pkgs clwrapper stdenv;
   nixLib = pkgs.lib;
   callPackage = nixLib.callPackageWith lispPackages;
 
-  buildLispPackage =  callPackage ./define-package.nix;
+  buildLispPackage = callPackage ./define-package.nix;
 
   quicklisp = buildLispPackage rec {
     baseName = "quicklisp";
     version = "2021-02-13";
 
-    buildSystems = [];
+    buildSystems = [ ];
 
     description = "The Common Lisp package manager";
-    deps = [];
+    deps = [ ];
     src = pkgs.fetchgit {
       url = "https://github.com/quicklisp/quicklisp-client/";
       rev = "refs/tags/version-${version}";
@@ -40,9 +40,10 @@ let lispPackages = rec {
     pname = "quicklisp-to-nix-system-info";
     version = "1.0.0";
     src = ./quicklisp-to-nix;
-    nativeBuildInputs = [sbcl];
+    nativeBuildInputs = [ sbcl ];
     buildInputs = [
-      lispPackages.quicklisp coreutils
+      lispPackages.quicklisp
+      coreutils
     ];
     touch = coreutils;
     nix-prefetch-url = nix;
@@ -61,12 +62,12 @@ let lispPackages = rec {
     pname = "quicklisp-to-nix";
     version = "1.0.0";
     src = ./quicklisp-to-nix;
-    buildDependencies = [sbcl quicklisp-to-nix-system-info];
-    buildInputs = with pkgs.lispPackages; [md5 cl-emb alexandria external-program];
+    buildDependencies = [ sbcl quicklisp-to-nix-system-info ];
+    buildInputs = with pkgs.lispPackages; [ md5 cl-emb alexandria external-program ];
     touch = coreutils;
     nix-prefetch-url = nix;
     inherit quicklisp;
-    deps = [];
+    deps = [ ];
     system-info = quicklisp-to-nix-system-info;
     buildPhase = ''
       ${clwrapper}/bin/cl-wrapper.sh "${sbcl}/bin/sbcl" --eval '(load #P"${asdf}/lib/common-lisp/asdf/build/asdf.lisp")' --load $src/ql-to-nix.lisp --eval '(ql-to-nix::dump-image)'
@@ -79,25 +80,34 @@ let lispPackages = rec {
   };
 
   clx-truetype = buildLispPackage rec {
-          baseName = "clx-truetype";
-          version = "20160825-git";
+    baseName = "clx-truetype";
+    version = "20160825-git";
 
-          buildSystems = [ "clx-truetype" ];
-          parasites = [ "clx-truetype-test" ];
+    buildSystems = [ "clx-truetype" ];
+    parasites = [ "clx-truetype-test" ];
 
-          description = "clx-truetype is pure common lisp solution for antialiased TrueType font rendering using CLX and XRender extension.";
-          deps = with pkgs.lispPackages; [
-                  alexandria bordeaux-threads cl-aa cl-fad cl-paths cl-paths-ttf cl-store
-                          cl-vectors clx trivial-features zpb-ttf
-          ];
-          src = pkgs.fetchurl {
-                  url = "http://beta.quicklisp.org/archive/clx-truetype/2016-08-25/clx-truetype-20160825-git.tgz";
-                  sha256 = "0ndy067rg9w6636gxwlpnw7f3ck9nrnjb03444pprik9r3c9in67";
-          };
+    description = "clx-truetype is pure common lisp solution for antialiased TrueType font rendering using CLX and XRender extension.";
+    deps = with pkgs.lispPackages; [
+      alexandria
+      bordeaux-threads
+      cl-aa
+      cl-fad
+      cl-paths
+      cl-paths-ttf
+      cl-store
+      cl-vectors
+      clx
+      trivial-features
+      zpb-ttf
+    ];
+    src = pkgs.fetchurl {
+      url = "http://beta.quicklisp.org/archive/clx-truetype/2016-08-25/clx-truetype-20160825-git.tgz";
+      sha256 = "0ndy067rg9w6636gxwlpnw7f3ck9nrnjb03444pprik9r3c9in67";
+    };
 
-          packageName = "clx-truetype";
+    packageName = "clx-truetype";
 
-          asdFilesToKeep = ["clx-truetype.asd"];
+    asdFilesToKeep = [ "clx-truetype.asd" ];
   };
   cluffer = buildLispPackage rec {
     baseName = "cluffer";
@@ -108,7 +118,8 @@ let lispPackages = rec {
 
     description = "General purpose text-editor buffer";
     deps = with pkgs.lispPackages; [
-      acclimation clump
+      acclimation
+      clump
     ];
     src = pkgs.fetchFromGitHub {
       owner = "robert-strandh";
@@ -124,7 +135,7 @@ let lispPackages = rec {
   };
   nyxt = pkgs.lispPackages.buildLispPackage rec {
     baseName = "nyxt";
-    version = "2.0.0";
+    version = "2.2.3";
 
     description = "Browser";
 
@@ -149,52 +160,52 @@ let lispPackages = rec {
     };
 
     deps = with pkgs.lispPackages; [
-            alexandria
-            bordeaux-threads
-            calispel
-            cl-css
-            cl-json
-            cl-markup
-            cl-ppcre
-            cl-ppcre-unicode
-            cl-prevalence
-            closer-mop
-            cl-containers
-            cluffer
-            moptilities
-            dexador
-            enchant
-            file-attributes
-            iolib
-            local-time
-            log4cl
-            mk-string-metrics
-            osicat
-            parenscript
-            quri
-            serapeum
-            str
-            plump
-            swank
-            trivia
-            trivial-clipboard
-            trivial-features
-            trivial-package-local-nicknames
-            trivial-types
-            unix-opts
-            cl-html-diff
-            hu_dot_dwim_dot_defclass-star
-            cl-custom-hash-table
-            fset
-            cl-cffi-gtk
-            cl-webkit2
-            cl-gobject-introspection
+      alexandria
+      bordeaux-threads
+      calispel
+      cl-css
+      cl-json
+      cl-markup
+      cl-ppcre
+      cl-ppcre-unicode
+      cl-prevalence
+      closer-mop
+      cl-containers
+      cluffer
+      moptilities
+      dexador
+      enchant
+      file-attributes
+      iolib
+      local-time
+      log4cl
+      mk-string-metrics
+      osicat
+      parenscript
+      quri
+      serapeum
+      str
+      plump
+      swank
+      trivia
+      trivial-clipboard
+      trivial-features
+      trivial-package-local-nicknames
+      trivial-types
+      unix-opts
+      cl-html-diff
+      hu_dot_dwim_dot_defclass-star
+      cl-custom-hash-table
+      fset
+      cl-cffi-gtk
+      cl-webkit2
+      cl-gobject-introspection
     ];
     src = pkgs.fetchFromGitHub {
       owner = "atlas-engineer";
       repo = "nyxt";
       rev = "${version}";
-      sha256 = "sha256-eSRNfzkAzGTorLjdHo1LQEKLx4ASdv3RGXIFZ5WFIXk=";
+      sha256 = "sha256-FzMDGvbtXi3EUU5Ri1sSS00nOzpvO3DmgJ1fQuT6Ouw=";
     };
 
     packageName = "nyxt";
@@ -211,8 +222,15 @@ let lispPackages = rec {
     version = "2021-10-07";
     description = "MGL is a machine learning library for backpropagation neural networks, boltzmann machines, gaussian processes and more";
     deps = with pkgs.lispPackages; [
-      alexandria closer-mop array-operations lla cl-reexport mgl-mat mgl-pax
-      named-readtables pythonic-string-reader
+      alexandria
+      closer-mop
+      array-operations
+      lla
+      cl-reexport
+      mgl-mat
+      mgl-pax
+      named-readtables
+      pythonic-string-reader
     ];
     src = pkgs.fetchFromGitHub {
       owner = "melisgl";
@@ -232,8 +250,17 @@ let lispPackages = rec {
     version = "2021-10-11";
     description = "Multi-dimensional arrays with FFI/CUDA support";
     deps = with pkgs.lispPackages; [
-      alexandria bordeaux-threads cffi cffi-grovel cl-cuda flexi-streams ieee-floats
-      lla mgl-pax static-vectors trivial-garbage
+      alexandria
+      bordeaux-threads
+      cffi
+      cffi-grovel
+      cl-cuda
+      flexi-streams
+      ieee-floats
+      lla
+      mgl-pax
+      static-vectors
+      trivial-garbage
     ];
     src = pkgs.fetchFromGitHub {
       owner = "melisgl";
