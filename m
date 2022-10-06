From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.uproot: disable on older Python releases
Date: Thu, 06 Oct 2022 08:33:12 +0000
Message-ID: <194724.patch.1c69b719efcf@nixpkgs.nixlore.dev>
In-Reply-To: <194724@nixpkgs.nixlore.dev>
References: <194724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194724/commits/1c69b719efcf0bc6d4a8ef1ad8ef4d1323862bf5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add missing input
- update meta
---
 .../python-modules/uproot/default.nix         | 39 ++++++++++++-------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/uproot/default.nix b/pkgs/development/python-modules/uproot/default.nix
index 4745546aad7c..784d02dafa42 100644
--- a/pkgs/development/python-modules/uproot/default.nix
+++ b/pkgs/development/python-modules/uproot/default.nix
@@ -1,62 +1,75 @@
 { lib
-, fetchFromGitHub
-, buildPythonPackage
 , awkward
-, numpy
+, buildPythonPackage
+, fetchFromGitHub
+, importlib-metadata
 , lz4
-, setuptools
-, xxhash
-, zstandard
+, numpy
+, packaging
 , pytestCheckHook
+, pythonOlder
 , scikit-hep-testdata
+, xxhash
+, zstandard
 }:
 
 buildPythonPackage rec {
   pname = "uproot";
   version = "4.3.6";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
-  # fetch from github for tests
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = "uproot4";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-Te4D2tHVD5fD8DH2njjQMGnTUvLQdcGBzApklnGn6g8=";
+    hash = "sha256-Te4D2tHVD5fD8DH2njjQMGnTUvLQdcGBzApklnGn6g8=";
   };
 
   propagatedBuildInputs = [
     awkward
     numpy
     lz4
-    setuptools
+    packaging
     xxhash
     zstandard
+  ]  ++ lib.optionals (pythonOlder "3.8") [
+    importlib-metadata
   ];
 
   checkInputs = [
     pytestCheckHook
     scikit-hep-testdata
   ];
+
   preCheck = ''
     export HOME="$(mktemp -d)"
   '';
+
   disabledTests = [
-    # tests that try to download files
+    # Tests that try to download files
     "test_http"
     "test_no_multipart"
     "test_fallback"
     "test_pickle_roundtrip_http"
   ];
+
   disabledTestPaths = [
-    # tests that try to download files
+    # Tests that try to download files
     "tests/test_0066-fix-http-fallback-freeze.py"
     "tests/test_0088-read-with-http.py"
     "tests/test_0220-contiguous-byte-ranges-in-http.py"
   ];
-  pythonImportsCheck = [ "uproot" ];
+
+  pythonImportsCheck = [
+    "uproot"
+  ];
 
   meta = with lib; {
-    homepage = "https://github.com/scikit-hep/uproot5";
     description = "ROOT I/O in pure Python and Numpy";
+    homepage = "https://github.com/scikit-hep/uproot5";
+    changelog = "https://github.com/scikit-hep/uproot5/releases/tag/v${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ veprbl ];
   };
