From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pyreadability: make alias of readability-lxml
Date: Tue, 24 May 2022 03:57:57 +0000
Message-ID: <174225.patch.26e554d7a425@nixpkgs.nixlore.dev>
In-Reply-To: <174225@nixpkgs.nixlore.dev>
References: <174225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174225/commits/26e554d7a4258e78ecf053a5ba4678ab3224f158
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The former is an unmaintained fork of the latter.
---
 .../python-modules/pyreadability/default.nix  | 25 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 27 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyreadability/default.nix

diff --git a/pkgs/development/python-modules/pyreadability/default.nix b/pkgs/development/python-modules/pyreadability/default.nix
deleted file mode 100644
index 9aa87d238ec9..000000000000
--- a/pkgs/development/python-modules/pyreadability/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, fetchPypi, buildPythonPackage
-, requests, chardet, cssselect, lxml
-}:
-
-buildPythonPackage rec {
-  pname   = "PyReadability";
-  version = "0.4.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1k6fq416pdmjcdqh6gdxl0y0k8kj1zlpzwp5574xsvsha18p2zpn";
-  };
-
-  propagatedBuildInputs = [ requests chardet cssselect lxml ];
-
-  # ModuleNotFoundError: No module named 'tests'
-  doCheck = false;
-
-  meta = {
-    homepage = "https://github.com/hyperlinkapp/python-readability";
-    description = "fast python port of arc90's readability tool, updated to match latest readability.js!";
-    license = lib.licenses.asl20;
-  };
-
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 5e421b9c3369..5684867cad0b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -105,6 +105,7 @@ mapAliases ({
   pycallgraph = throw "pycallgraph has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2022-01-18
   pylibgen = throw "pylibgen is unmaintained upstreamed, and removed from nixpkgs"; # added 2020-06-20
   pymssql = throw "pymssql has been abandoned upstream."; # added 2020-05-04
+  pyreadability = readability-lxml; # added 2022-05-24
   pysmart-smartx = pysmart; # added 2021-10-22
   pytest_6 = pytest; # added 2022-02-10
   pytestcov = pytest-cov; # added 2021-01-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 34a318a6e077..e265c10a01c5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7800,8 +7800,6 @@ in {
 
   pyramid_multiauth = callPackage ../development/python-modules/pyramid_multiauth { };
 
-  pyreadability = callPackage ../development/python-modules/pyreadability { };
-
   pyrealsense2 = toPythonModule (pkgs.librealsense.override {
     enablePython = true;
     pythonPackages = self;
