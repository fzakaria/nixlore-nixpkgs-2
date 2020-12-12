From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tensorflow_2: relax h5py dependency
Date: Sat, 12 Dec 2020 17:54:13 +0000
Message-ID: <106769.patch.bc6577767183@nixpkgs.nixlore.dev>
In-Reply-To: <106769@nixpkgs.nixlore.dev>
References: <106769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106769/commits/bc6577767183e3047a0398c1c996a7d35a5f8653
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorflow/2/default.nix      |  2 +-
 .../tensorflow/2/lift-gast-restriction.patch     | 11 -----------
 .../tensorflow/2/relax-dependencies.patch        | 16 ++++++++++++++++
 3 files changed, 17 insertions(+), 12 deletions(-)
 delete mode 100644 pkgs/development/python-modules/tensorflow/2/lift-gast-restriction.patch
 create mode 100644 pkgs/development/python-modules/tensorflow/2/relax-dependencies.patch

diff --git a/pkgs/development/python-modules/tensorflow/2/default.nix b/pkgs/development/python-modules/tensorflow/2/default.nix
index bcf693691785..68c983c05941 100644
--- a/pkgs/development/python-modules/tensorflow/2/default.nix
+++ b/pkgs/development/python-modules/tensorflow/2/default.nix
@@ -110,7 +110,7 @@ let
       # Fixes for NixOS jsoncpp
       ../system-jsoncpp.patch
 
-      ./lift-gast-restriction.patch
+      ./relax-dependencies.patch
 
       # see https://github.com/tensorflow/tensorflow/issues/40688
       (fetchpatch {
diff --git a/pkgs/development/python-modules/tensorflow/2/lift-gast-restriction.patch b/pkgs/development/python-modules/tensorflow/2/lift-gast-restriction.patch
deleted file mode 100644
index 7b1b3b135bb0..000000000000
--- a/pkgs/development/python-modules/tensorflow/2/lift-gast-restriction.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff --git a/tensorflow/tools/pip_package/setup.py b/tensorflow/tools/pip_package/setup.py
-index 992f2eae22..d9386f9b13 100644
---- a/tensorflow/tools/pip_package/setup.py
-+++ b/tensorflow/tools/pip_package/setup.py
-@@ -56,5 +56,5 @@ REQUIRED_PACKAGES = [
-     'astunparse == 1.6.3',
--    'gast == 0.3.3',
-+    'gast >= 0.3.3',
-     'google_pasta >= 0.1.8',
-     'h5py >= 2.10.0, < 2.11.0',
-     'keras_preprocessing >= 1.1.1, < 1.2',
diff --git a/pkgs/development/python-modules/tensorflow/2/relax-dependencies.patch b/pkgs/development/python-modules/tensorflow/2/relax-dependencies.patch
new file mode 100644
index 000000000000..fc11a04cbdc5
--- /dev/null
+++ b/pkgs/development/python-modules/tensorflow/2/relax-dependencies.patch
@@ -0,0 +1,16 @@
+diff --git a/tensorflow/tools/pip_package/setup.py b/tensorflow/tools/pip_package/setup.py
+index 594e74f40c0..bfbf010144f 100644
+--- a/tensorflow/tools/pip_package/setup.py
++++ b/tensorflow/tools/pip_package/setup.py
+@@ -54,9 +54,9 @@ _VERSION = '2.3.1'
+ REQUIRED_PACKAGES = [
+     'absl-py >= 0.7.0',
+     'astunparse == 1.6.3',
+-    'gast == 0.3.3',
++    'gast >= 0.3.3',
+     'google_pasta >= 0.1.8',
+-    'h5py >= 2.10.0, < 2.11.0',
++    'h5py >= 2.10.0',
+     'keras_preprocessing >= 1.1.1, < 1.2',
+     # TODO(mihaimaruseac): numpy 1.19.0 has ABI breakage
+     # https://github.com/numpy/numpy/pull/15355
