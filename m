From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] python.pkgs.fenics: switch fetchurl -> fetchFromBitbucket
Date: Sun, 07 Feb 2021 04:40:49 +0000
Message-ID: <112262.patch.c1337d7db3a7@nixpkgs.nixlore.dev>
In-Reply-To: <112262@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262/commits/c1337d7db3a7391bfbd518285912848f9eafe254
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dijitso/default.nix | 10 ++++++----
 pkgs/development/python-modules/ffc/default.nix     | 10 ++++++----
 pkgs/development/python-modules/fiat/default.nix    | 10 ++++++----
 pkgs/development/python-modules/ufl/default.nix     | 10 ++++++----
 4 files changed, 24 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/dijitso/default.nix b/pkgs/development/python-modules/dijitso/default.nix
index e3ad48091ef1..42f9fc65d97b 100644
--- a/pkgs/development/python-modules/dijitso/default.nix
+++ b/pkgs/development/python-modules/dijitso/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , lib
-, fetchurl
+, fetchFromBitbucket
 , buildPythonPackage
 , numpy
 , six
@@ -12,9 +12,11 @@ buildPythonPackage rec {
   pname = "dijitso";
   inherit (dolfin) version;
 
-  src = fetchurl {
-    url = "https://bitbucket.org/fenics-project/dijitso/downloads/dijitso-${version}.tar.gz";
-    sha256 = "1ncgbr0bn5cvv16f13g722a0ipw6p9y6p4iasxjziwsp8kn5x97a";
+  src = fetchFromBitbucket {
+    owner = "fenics-project";
+    repo = "dijitso";
+    rev = version;
+    sha256 = "0wffd8lphszj678xn9w45k4jr964g55awfghv0i9vln776gpsbfp";
   };
 
   propagatedBuildInputs =[ numpy six ];
diff --git a/pkgs/development/python-modules/ffc/default.nix b/pkgs/development/python-modules/ffc/default.nix
index c31fbd53a775..f1e494af3e92 100644
--- a/pkgs/development/python-modules/ffc/default.nix
+++ b/pkgs/development/python-modules/ffc/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , lib
-, fetchurl
+, fetchFromBitbucket
 , buildPythonPackage
 , pybind11
 , dijitso
@@ -18,9 +18,11 @@ buildPythonPackage rec {
   pname = "ffc";
   inherit (dolfin) version;
 
-  src = fetchurl {
-    url = "https://bitbucket.org/fenics-project/ffc/downloads/ffc-${version}.tar.gz";
-    sha256 = "1zdg6pziss4va74pd7jjl8sc3ya2gmhpypccmyd8p7c66ji23y2g";
+  src = fetchFromBitbucket {
+    owner = "fenics-project";
+    repo = "ffc";
+    rev = version;
+    sha256 = "1192wk1sq2agr2aasxnppnh8mhmx88c5svfidly5jr558i7wch6c";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/python-modules/fiat/default.nix b/pkgs/development/python-modules/fiat/default.nix
index 8a3d5227f9c3..c48ea99cd465 100644
--- a/pkgs/development/python-modules/fiat/default.nix
+++ b/pkgs/development/python-modules/fiat/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , lib
-, fetchurl
+, fetchFromBitbucket
 , buildPythonPackage
 , numpy
 , sympy
@@ -13,9 +13,11 @@ buildPythonPackage rec {
   pname = "fiat";
   inherit (dolfin) version;
 
-  src = fetchurl {
-    url = "https://bitbucket.org/fenics-project/fiat/downloads/fiat-${version}.tar.gz";
-    sha256 = "1sbi0fbr7w9g9ajr565g3njxrc3qydqjy3334vmz5xg0rd3106il";
+  src = fetchFromBitbucket {
+    owner = "fenics-project";
+    repo = "fiat";
+    rev = version;
+    sha256 = "01fy7fyi570gz4l5jwgx6091xfrnbkgf27sxdi5s1z4kkasdv492";
   };
 
   propagatedBuildInputs = [ numpy six sympy ];
diff --git a/pkgs/development/python-modules/ufl/default.nix b/pkgs/development/python-modules/ufl/default.nix
index 6dbf92209dbf..fa4be13734b0 100644
--- a/pkgs/development/python-modules/ufl/default.nix
+++ b/pkgs/development/python-modules/ufl/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , lib
-, fetchurl
+, fetchFromBitbucket
 , buildPythonPackage
 , python3Packages
 , numpy
@@ -13,9 +13,11 @@ buildPythonPackage rec {
   pname = "ufl";
   inherit (dolfin) version;
 
-  src = fetchurl {
-    url = "https://bitbucket.org/fenics-project/ufl/downloads/ufl-${version}.tar.gz";
-    sha256 = "04daxwg4y9c51sdgvwgmlc82nn0fjw7i2vzs15ckdc7dlazmcfi1";
+  src = fetchFromBitbucket {
+    owner = "fenics-project";
+    repo = "ufl";
+    rev = version;
+    sha256 = "19wq9y8ghx3n7jha57cj64gb0ql1w4rnkw8s7b71j5p2lr9i7z2h";
   };
 
   propagatedBuildInputs = [ numpy six ];
