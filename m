From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybind11: fix cross-compiling across word-sizes
Date: Fri, 11 Nov 2022 22:48:46 +0000
Message-ID: <200772.patch.7d8fa65662eb@nixpkgs.nixlore.dev>
In-Reply-To: <200772@nixpkgs.nixlore.dev>
References: <200772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200772/commits/7d8fa65662ebc13729766021dac335b42e43f4e8
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compiling using the build platform Python headers works unless with
host platform word size differs. pybind11 find Python's headers using the
sysconfig module, which doesn't fully respect _PYTHON_SYSCONFIGDATA_NAME
(unlike distutils.sysconfig). sysconfig constructs the include path from
sys.base_prefix, which always points to build Python.

Ideally, this would be fixed upstream in the sysconfig module, but for now the
best solution is to manually specify the paths to host Python.
---
 pkgs/development/python-modules/pybind11/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
index e97db8beefe0..713e8572a0e9 100644
--- a/pkgs/development/python-modules/pybind11/default.nix
+++ b/pkgs/development/python-modules/pybind11/default.nix
@@ -37,7 +37,11 @@ buildPythonPackage rec {
     "-DBoost_INCLUDE_DIR=${lib.getDev boost}/include"
     "-DEIGEN3_INCLUDE_DIR=${lib.getDev eigen}/include/eigen3"
     "-DBUILD_TESTING=on"
+    # Need to be explicity specifed for cross-compiling
     "-DPYTHON_EXECUTABLE:FILEPATH=${python.pythonForBuild.interpreter}"
+    "-DPYTHON_PREFIX:FILEPATH=${python}"
+    "-DPYTHON_INCLUDE_DIR:FILEPATH=${python}/include/python${python.pythonVersion}"
+    "-DPYTHON_SITE_PACKAGES:FILEPATH=${python}/${python.sitePackages}"
   ] ++ lib.optionals (python.isPy3k && !stdenv.cc.isClang) [
     "-DPYBIND11_CXX_STANDARD=-std=c++17"
   ];
