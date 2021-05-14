From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hamlib: fix darwin
Date: Fri, 14 May 2021 14:43:06 +0000
Message-ID: <122996.patch.15f854668d52@nixpkgs.nixlore.dev>
In-Reply-To: <122996@nixpkgs.nixlore.dev>
References: <122996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122996/commits/15f854668d52849f51a38ae201e2f4f2ee9ac6f7
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hamlib/default.nix | 29 +++++++++++++++----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/hamlib/default.nix b/pkgs/development/libraries/hamlib/default.nix
index 98b494610057..c89e811853a3 100644
--- a/pkgs/development/libraries/hamlib/default.nix
+++ b/pkgs/development/libraries/hamlib/default.nix
@@ -1,5 +1,5 @@
 {lib, stdenv, fetchurl, perl, python2, swig, gd, libxml2, tcl, libusb-compat-0_1, pkg-config,
- boost, libtool, perlPackages }:
+ gettext, boost, libtool, perlPackages }:
 
 stdenv.mkDerivation rec {
   pname = "hamlib";
@@ -10,11 +10,30 @@ stdenv.mkDerivation rec {
     sha256 = "10788mgrhbc57zpzakcxv5aqnr2819pcshml6fbh8zvnkja562y9";
   };
 
-  buildInputs = [ perl perlPackages.ExtUtilsMakeMaker python2 swig gd libxml2
-                  tcl libusb-compat-0_1 pkg-config boost libtool ];
+  nativeBuildInputs = [
+    pkg-config
+    swig
+  ];
 
-  configureFlags = [ "--with-perl-binding" "--with-python-binding"
-                     "--with-tcl-binding" "--with-rigmatrix" ];
+  buildInputs = [
+    perl
+    perlPackages.ExtUtilsMakeMaker
+    python2
+    gd
+    libxml2
+    tcl
+    libusb-compat-0_1
+    boost
+    libtool
+    gettext
+  ];
+
+  configureFlags = [
+    "--with-perl-binding"
+    "--with-python-binding"
+    "--with-tcl-binding"
+    "--with-rigmatrix"
+  ];
 
   meta = {
     description = "Runtime library to control radio transceivers and receivers";
