From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.gast_0_2_2: init for tensorflow
Date: Thu, 04 Jun 2020 18:34:30 +0000
Message-ID: <89496.patch.32ea29b8a42b@nixpkgs.nixlore.dev>
In-Reply-To: <89496@nixpkgs.nixlore.dev>
References: <89496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89496/commits/32ea29b8a42bd2e54b5fa1f927dad6f2b3f71cde
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s been reported that python-gast-0.2.2 is needed for Tensorflow
Autograph. See https://github.com/tensorflow/tensorflow/issues/38734.
---
 pkgs/development/python-modules/gast/0_2_2.nix | 16 ++++++++++++++++
 .../python-modules/tensorflow/1/default.nix    |  8 --------
 .../tensorflow/1/lift-gast-restriction.patch   | 13 -------------
 .../python-modules/tensorflow/2/bin.nix        |  5 -----
 .../python-modules/tensorflow/2/default.nix    |  2 --
 .../tensorflow/2/lift-gast-restriction.patch   | 11 -----------
 pkgs/top-level/python-packages.nix             | 18 ++++++++++++++++++
 7 files changed, 34 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/development/python-modules/gast/0_2_2.nix
 delete mode 100644 pkgs/development/python-modules/tensorflow/1/lift-gast-restriction.patch
 delete mode 100644 pkgs/development/python-modules/tensorflow/2/lift-gast-restriction.patch

diff --git a/pkgs/development/python-modules/gast/0_2_2.nix b/pkgs/development/python-modules/gast/0_2_2.nix
new file mode 100644
index 000000000000..a85f78dccb28
--- /dev/null
+++ b/pkgs/development/python-modules/gast/0_2_2.nix
@@ -0,0 +1,16 @@
+{ stdenv, fetchPypi, buildPythonPackage, astunparse }:
+
+buildPythonPackage rec {
+  pname = "gast";
+  version =  "0.2.2";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1w5dzdb3gpcfmd2s0b93d8gff40a1s41rv31458z14inb3s9v4zy";
+  };
+  checkInputs = [ astunparse ] ;
+  meta = with stdenv.lib; {
+    description = "GAST provides a compatibility layer between the AST of various Python versions, as produced by ast.parse from the standard ast module.";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ jyp ];
+  };
+}
diff --git a/pkgs/development/python-modules/tensorflow/1/default.nix b/pkgs/development/python-modules/tensorflow/1/default.nix
index 4dc5c57070d1..332246bcfd9f 100644
--- a/pkgs/development/python-modules/tensorflow/1/default.nix
+++ b/pkgs/development/python-modules/tensorflow/1/default.nix
@@ -124,14 +124,6 @@ let
         sha256 = "1n9ypbrx36fc1kc9cz5b3p9qhg15xxhq4nz6ap3hwqba535nakfz";
       })
 
-      (fetchpatch {
-        # be compatible with gast >0.2 instead of only gast 0.2.2
-        name = "gast-update.patch";
-        url = "https://github.com/tensorflow/tensorflow/commit/85751ad6c7f5fd12c6c79545d96896cba92fa8b4.patch";
-        sha256 = "077cpj0kzyqxzdya1dwh8df17zfzhqn7c685hx6iskvw2979zg2n";
-      })
-      ./lift-gast-restriction.patch
-
       # cuda 10.2 does not have "-bin2c-path" option anymore
       # https://github.com/tensorflow/tensorflow/issues/34429
       ../cuda-10.2-no-bin2c-path.patch
diff --git a/pkgs/development/python-modules/tensorflow/1/lift-gast-restriction.patch b/pkgs/development/python-modules/tensorflow/1/lift-gast-restriction.patch
deleted file mode 100644
index 30861d923417..000000000000
--- a/pkgs/development/python-modules/tensorflow/1/lift-gast-restriction.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/tensorflow/tools/pip_package/setup.py b/tensorflow/tools/pip_package/setup.py
-index 992f2eae22..d9386f9b13 100644
---- a/tensorflow/tools/pip_package/setup.py
-+++ b/tensorflow/tools/pip_package/setup.py
-@@ -54,7 +54,7 @@ REQUIRED_PACKAGES = [
-     'enum34 >= 1.1.6;python_version<"3.4"',
-     # functools comes with python3, need to install the backport for python2
-     'functools32 >= 3.2.3;python_version<"3"',
--    'gast == 0.2.2',
-+    'gast >= 0.2.2',
-     'google_pasta >= 0.1.6',
-     'keras_applications >= 1.0.8',
-     'keras_preprocessing >= 1.0.5',
diff --git a/pkgs/development/python-modules/tensorflow/2/bin.nix b/pkgs/development/python-modules/tensorflow/2/bin.nix
index acb5f473ec9d..dba6ce4aab6f 100644
--- a/pkgs/development/python-modules/tensorflow/2/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/2/bin.nix
@@ -96,11 +96,6 @@ in buildPythonPackage {
     # Unpack the wheel file.
     wheel unpack --dest unpacked ./*.whl
 
-    # Tensorflow has a hard dependency on gast==0.2.2, but we relax it to
-    # gast==0.3.2.
-    substituteInPlace ./unpacked/tensorflow*/tensorflow_core/tools/pip_package/setup.py --replace "gast == 0.2.2" "gast == 0.3.2"
-    substituteInPlace ./unpacked/tensorflow*/tensorflow_*.dist-info/METADATA --replace "gast (==0.2.2)" "gast (==0.3.2)"
-
     # Pack the wheel file back up.
     wheel pack ./unpacked/tensorflow*
 
diff --git a/pkgs/development/python-modules/tensorflow/2/default.nix b/pkgs/development/python-modules/tensorflow/2/default.nix
index 4dd378d1410b..f507cd254bfb 100644
--- a/pkgs/development/python-modules/tensorflow/2/default.nix
+++ b/pkgs/development/python-modules/tensorflow/2/default.nix
@@ -126,8 +126,6 @@ let
         excludes = [ "tensorflow/cc/saved_model/BUILD" ];
       })
 
-      ./lift-gast-restriction.patch
-
       # cuda 10.2 does not have "-bin2c-path" option anymore
       # https://github.com/tensorflow/tensorflow/issues/34429
       ../cuda-10.2-no-bin2c-path.patch
diff --git a/pkgs/development/python-modules/tensorflow/2/lift-gast-restriction.patch b/pkgs/development/python-modules/tensorflow/2/lift-gast-restriction.patch
deleted file mode 100644
index e0d367f4924f..000000000000
--- a/pkgs/development/python-modules/tensorflow/2/lift-gast-restriction.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff --git a/tensorflow/tools/pip_package/setup.py b/tensorflow/tools/pip_package/setup.py
-index 992f2eae22..d9386f9b13 100644
---- a/tensorflow/tools/pip_package/setup.py
-+++ b/tensorflow/tools/pip_package/setup.py
-@@ -54,5 +54,5 @@ REQUIRED_PACKAGES = [
-     'enum34 >= 1.1.6;python_version<"3.4"',
--    'gast == 0.2.2',
-+    'gast >= 0.2.2',
-     'google_pasta >= 0.1.6',
-     'keras_applications >= 1.0.8',
-     'keras_preprocessing >= 1.0.5',
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 885622b9be95..27f70b4c304e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6930,6 +6930,10 @@ in {
     inherit (pkgs.linuxPackages) nvidia_x11;
     cudatoolkit = pkgs.cudatoolkit_10;
     cudnn = pkgs.cudnn_cudatoolkit_10;
+
+    # needed for tensorflow <2.2
+    # see https://github.com/tensorflow/tensorflow/issues/38734
+    gast = self.gast_0_2_2;
   };
 
   tensorflow-bin_2 = callPackage ../development/python-modules/tensorflow/2/bin.nix {
@@ -6937,6 +6941,10 @@ in {
     inherit (pkgs.linuxPackages) nvidia_x11;
     cudatoolkit = pkgs.cudatoolkit_10;
     cudnn = pkgs.cudnn_cudatoolkit_10;
+
+    # needed for tensorflow <2.2
+    # see https://github.com/tensorflow/tensorflow/issues/38734
+    gast = self.gast_0_2_2;
   };
 
   tensorflow-build = self.tensorflow-build_1;
@@ -6949,6 +6957,10 @@ in {
     nccl = pkgs.nccl_cudatoolkit_10;
     openssl = pkgs.openssl_1_1;
     inherit (pkgs.darwin.apple_sdk.frameworks) Foundation Security;
+
+    # needed for tensorflow <2.2
+    # see https://github.com/tensorflow/tensorflow/issues/38734
+    gast = self.gast_0_2_2;
   };
 
   tensorflow-build_2 = callPackage ../development/python-modules/tensorflow/2 {
@@ -6959,6 +6971,10 @@ in {
     nccl = pkgs.nccl_cudatoolkit_10;
     openssl = pkgs.openssl_1_1;
     inherit (pkgs.darwin.apple_sdk.frameworks) Foundation Security;
+
+    # needed for tensorflow <2.2
+    # see https://github.com/tensorflow/tensorflow/issues/38734
+    gast = self.gast_0_2_2;
   };
 
   tensorflow = self.tensorflow_1;
@@ -7292,6 +7308,8 @@ in {
 
   gast = callPackage ../development/python-modules/gast { };
 
+  gast_0_2_2 = callPackage ../development/python-modules/gast/0_2_2.nix { };
+
   ibis = callPackage ../development/python-modules/ibis { };
 
   ibis-framework = callPackage ../development/python-modules/ibis-framework { };
