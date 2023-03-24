From: "MaxHearnden" <maxoscarhearnden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.pysam: Get shared object suffix from EXT_SUFFIX
Date: Fri, 24 Mar 2023 15:18:31 +0000
Message-ID: <222906.patch.1369b66978a3@nixpkgs.nixlore.dev>
In-Reply-To: <222906@nixpkgs.nixlore.dev>
References: <222906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222906/commits/1369b66978a361b75516486f038e5bdc17d772cc
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysam/1147.patch           | 31 +++++++++++++++++++
 .../python-modules/pysam/default.nix          |  4 +++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysam/1147.patch

diff --git a/pkgs/development/python-modules/pysam/1147.patch b/pkgs/development/python-modules/pysam/1147.patch
new file mode 100644
index 000000000000..3e35412ab4c4
--- /dev/null
+++ b/pkgs/development/python-modules/pysam/1147.patch
@@ -0,0 +1,31 @@
+From e999314d9e0c8da067e8edcd0c81f42fa63c6ba5 Mon Sep 17 00:00:00 2001
+From: Nicolas Ochsner <nicolas.ochsner@env.ethz.ch>
+Date: Thu, 10 Nov 2022 12:05:09 +0100
+Subject: [PATCH] Get shared object suffix from `EXT_SUFFIX`
+
+---
+ cy_build.py | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/cy_build.py b/cy_build.py
+index 2726e947..ec65afd7 100644
+--- a/cy_build.py
++++ b/cy_build.py
+@@ -8,7 +8,7 @@
+     from setuptools.command.build_ext import build_ext
+ 
+ from distutils.extension import Extension
+-from distutils.sysconfig import get_config_vars, get_python_version
++from distutils.sysconfig import get_config_var, get_config_vars, get_python_version
+ from pkg_resources import Distribution
+ 
+ 
+@@ -66,7 +66,7 @@ def build_extension(self, ext):
+             # @loader_path. This will allow Python packages to find the library
+             # in the expected place, while still giving enough flexibility to
+             # external applications to link against the library.
+-            relative_module_path = ext.name.replace(".", os.sep) + get_config_vars()["SO"]
++            relative_module_path = ext.name.replace(".", os.sep) + get_config_var("EXT_SUFFIX")
+             library_path = os.path.join(
+                 "@rpath", os.path.basename(relative_module_path)
+             )
diff --git a/pkgs/development/python-modules/pysam/default.nix b/pkgs/development/python-modules/pysam/default.nix
index acc75c7fa3c6..40d4d31e3e67 100644
--- a/pkgs/development/python-modules/pysam/default.nix
+++ b/pkgs/development/python-modules/pysam/default.nix
@@ -28,6 +28,10 @@ buildPythonPackage rec {
     hash = "sha256-7yEZJ+iIw4qOxsanlKQlqt1bfi8MvyYjGJWiVDmXBrc=";
   };
 
+  patches = [
+    ./1147.patch
+  ];
+
   nativeBuildInputs = [ samtools ];
   buildInputs = [
     bzip2
