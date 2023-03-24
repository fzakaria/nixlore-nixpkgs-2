From: "MaxHearnden" <maxoscarhearnden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.pysam: Use fetchpatch
Date: Fri, 24 Mar 2023 15:18:32 +0000
Message-ID: <222906.patch.d73dfc82a522@nixpkgs.nixlore.dev>
In-Reply-To: <222906@nixpkgs.nixlore.dev>
References: <222906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222906/commits/d73dfc82a522b46f1694c95ddd522259f9e576d6
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysam/1147.patch           | 31 -------------------
 .../python-modules/pysam/default.nix          |  6 +++-
 2 files changed, 5 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pysam/1147.patch

diff --git a/pkgs/development/python-modules/pysam/1147.patch b/pkgs/development/python-modules/pysam/1147.patch
deleted file mode 100644
index 3e35412ab4c4..000000000000
--- a/pkgs/development/python-modules/pysam/1147.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From e999314d9e0c8da067e8edcd0c81f42fa63c6ba5 Mon Sep 17 00:00:00 2001
-From: Nicolas Ochsner <nicolas.ochsner@env.ethz.ch>
-Date: Thu, 10 Nov 2022 12:05:09 +0100
-Subject: [PATCH] Get shared object suffix from `EXT_SUFFIX`
-
----
- cy_build.py | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/cy_build.py b/cy_build.py
-index 2726e947..ec65afd7 100644
---- a/cy_build.py
-+++ b/cy_build.py
-@@ -8,7 +8,7 @@
-     from setuptools.command.build_ext import build_ext
- 
- from distutils.extension import Extension
--from distutils.sysconfig import get_config_vars, get_python_version
-+from distutils.sysconfig import get_config_var, get_config_vars, get_python_version
- from pkg_resources import Distribution
- 
- 
-@@ -66,7 +66,7 @@ def build_extension(self, ext):
-             # @loader_path. This will allow Python packages to find the library
-             # in the expected place, while still giving enough flexibility to
-             # external applications to link against the library.
--            relative_module_path = ext.name.replace(".", os.sep) + get_config_vars()["SO"]
-+            relative_module_path = ext.name.replace(".", os.sep) + get_config_var("EXT_SUFFIX")
-             library_path = os.path.join(
-                 "@rpath", os.path.basename(relative_module_path)
-             )
diff --git a/pkgs/development/python-modules/pysam/default.nix b/pkgs/development/python-modules/pysam/default.nix
index 40d4d31e3e67..5ba9f45f4cfc 100644
--- a/pkgs/development/python-modules/pysam/default.nix
+++ b/pkgs/development/python-modules/pysam/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
 , bzip2
 , bcftools
 , curl
@@ -29,7 +30,10 @@ buildPythonPackage rec {
   };
 
   patches = [
-    ./1147.patch
+    (fetchpatch {
+      url = "https://github.com/pysam-developers/pysam/pull/1147.patch";
+      hash = "sha256-ANAcX26QwxlTgmarKobs+UKeRZ5OhbwZbnT9rsqBNKs=";
+    })
   ];
 
   nativeBuildInputs = [ samtools ];
