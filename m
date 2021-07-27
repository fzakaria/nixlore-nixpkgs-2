From: "John Mercouris" <john@mercouris.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lisp-packages.nix: update Nyxt
Date: Tue, 27 Jul 2021 10:18:22 +0000
Message-ID: <131665.patch.c74db90f0a7d@nixpkgs.nixlore.dev>
In-Reply-To: <131665@nixpkgs.nixlore.dev>
References: <131665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131665/commits/c74db90f0a7de658dfe3f658ccb0d95eaadfa3d6
X-GitHub-Login: jmercouris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/lisp-packages.nix        |  4 ++--
 .../quicklisp-to-nix-output/cl-webkit2.nix             | 10 ++++++----
 pkgs/development/lisp-modules/quicklisp-to-nix.nix     |  6 +++---
 3 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/lisp-modules/lisp-packages.nix b/pkgs/development/lisp-modules/lisp-packages.nix
index e4f623686a9a..b7e050a54982 100644
--- a/pkgs/development/lisp-modules/lisp-packages.nix
+++ b/pkgs/development/lisp-modules/lisp-packages.nix
@@ -124,7 +124,7 @@ let lispPackages = rec {
   };
   nyxt = pkgs.lispPackages.buildLispPackage rec {
     baseName = "nyxt";
-    version = "2.0.0";
+    version = "2.1.1";
 
     description = "Browser";
 
@@ -194,7 +194,7 @@ let lispPackages = rec {
       owner = "atlas-engineer";
       repo = "nyxt";
       rev = "${version}";
-      sha256 = "sha256-eSRNfzkAzGTorLjdHo1LQEKLx4ASdv3RGXIFZ5WFIXk=";
+      sha256 = "sha256:0kzm05swhyb197cjfd3iglf60b997sx7v95yxzyq483jxqbcxm0r";
     };
 
     packageName = "nyxt";
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/cl-webkit2.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/cl-webkit2.nix
index 84005b13b205..35f03ad5cfbc 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix-output/cl-webkit2.nix
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-output/cl-webkit2.nix
@@ -1,5 +1,5 @@
 /* Generated file. */
-args @ { fetchurl, ... }:
+args @ { fetchFromGitHub, ... }:
 rec {
   baseName = "cl-webkit2";
   version = "cl-webkit-20210411-git";
@@ -8,9 +8,11 @@ rec {
 
   deps = [ args."alexandria" args."babel" args."bordeaux-threads" args."cffi" args."cl-cffi-gtk" args."cl-cffi-gtk-cairo" args."cl-cffi-gtk-gdk" args."cl-cffi-gtk-gdk-pixbuf" args."cl-cffi-gtk-gio" args."cl-cffi-gtk-glib" args."cl-cffi-gtk-gobject" args."cl-cffi-gtk-pango" args."closer-mop" args."iterate" args."trivial-features" args."trivial-garbage" ];
 
-  src = fetchurl {
-    url = "http://beta.quicklisp.org/archive/cl-webkit/2021-04-11/cl-webkit-20210411-git.tgz";
-    sha256 = "10cky5v67s9mx2j96k0z01qbqfyc8w6a8byaamm7al5qkw997brh";
+  src = fetchFromGitHub {
+    owner = "joachifm";
+    repo = "cl-webkit";
+    rev = "90b1469713265096768fd865e64a0a70292c733d";
+    sha256 = "sha256:0lxws342nh553xlk4h5lb78q4ibiwbm2hljd7f55w3csk6z7bi06";
   };
 
   packageName = "cl-webkit2";
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix.nix b/pkgs/development/lisp-modules/quicklisp-to-nix.nix
index ed8e87162c84..fb280f43df01 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix.nix
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix.nix
@@ -1,6 +1,6 @@
-{stdenv, lib, fetchurl, pkgs, clwrapper}:
+{stdenv, lib, fetchurl, fetchFromGitHub, pkgs, clwrapper}:
 let quicklisp-to-nix-packages = rec {
-  inherit stdenv lib fetchurl clwrapper pkgs quicklisp-to-nix-packages;
+  inherit stdenv lib fetchurl fetchFromGitHub clwrapper pkgs quicklisp-to-nix-packages;
 
   callPackage = pkgs.lib.callPackageWith quicklisp-to-nix-packages;
   buildLispPackage = callPackage ./define-package.nix;
@@ -3082,7 +3082,7 @@ let quicklisp-to-nix-packages = rec {
     ((f: x: (x // (f x)))
        (qlOverrides."cl-webkit2" or (x: {}))
        (import ./quicklisp-to-nix-output/cl-webkit2.nix {
-         inherit fetchurl;
+         inherit fetchFromGitHub;
            "alexandria" = quicklisp-to-nix-packages."alexandria";
            "babel" = quicklisp-to-nix-packages."babel";
            "bordeaux-threads" = quicklisp-to-nix-packages."bordeaux-threads";
