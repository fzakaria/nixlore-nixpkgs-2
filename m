From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python310Packages.chainer: supress DeprecationWarning
Date: Tue, 26 Apr 2022 22:03:37 +0000
Message-ID: <170517.patch.7c5880fa73aa@nixpkgs.nixlore.dev>
In-Reply-To: <170517@nixpkgs.nixlore.dev>
References: <170517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170517/commits/7c5880fa73aaaea012e380d7a3eb31d48f52b7ad
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chainer/default.nix        | 48 ++++++++++++++-----
 1 file changed, 36 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/chainer/default.nix b/pkgs/development/python-modules/chainer/default.nix
index 1b40d506abc1..e81729f6b348 100644
--- a/pkgs/development/python-modules/chainer/default.nix
+++ b/pkgs/development/python-modules/chainer/default.nix
@@ -1,14 +1,25 @@
-{ config, lib, buildPythonPackage, fetchFromGitHub, isPy3k
-, filelock, protobuf, numpy, pytestCheckHook, mock, typing-extensions
-, cupy, cudaSupport ? config.cudaSupport or false
+{ lib
+, config
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, filelock
+, protobuf
+, numpy
+, pytestCheckHook
+, mock
+, typing-extensions
+, cupy
+, cudaSupport ? config.cudaSupport or false
 }:
 
 buildPythonPackage rec {
   pname = "chainer";
   version = "7.8.1";
-  disabled = !isPy3k; # python2.7 abandoned upstream
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
-  # no tests in Pypi tarball
   src = fetchFromGitHub {
     owner = "chainer";
     repo = "chainer";
@@ -16,19 +27,32 @@ buildPythonPackage rec {
     sha256 = "1n07zjzc4g92m1sbgxvnansl0z00y4jnhma2mw06vnahs7s9nrf6";
   };
 
-  checkInputs = [
-    pytestCheckHook
-    mock
-  ];
-
   propagatedBuildInputs = [
     filelock
     protobuf
     numpy
     typing-extensions
-  ] ++ lib.optionals cudaSupport [ cupy ];
+  ] ++ lib.optionals cudaSupport [
+    cupy
+  ];
 
-  pytestFlagsArray = [ "tests/chainer_tests/utils_tests" ];
+  checkInputs = [
+    pytestCheckHook
+    mock
+  ];
+
+  postPatch = ''
+    # distutils issue
+    substituteInPlace setup.cfg \
+      --replace "ignore::chainer.warnings.PerformanceWarning" "" \
+      --replace "ignore::chainer.backends.cuda._PerformanceWarning" ""
+  '';
+
+  pytestFlagsArray = [
+    "-W"
+    "ignore::DeprecationWarning"
+    "tests/chainer_tests/utils_tests"
+  ];
 
   disabledTests = [
     "gpu"
