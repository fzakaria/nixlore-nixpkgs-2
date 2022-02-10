From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rapidfuzz: 1.9.1 -> 2.0.2
Date: Thu, 10 Feb 2022 03:53:10 +0000
Message-ID: <158881.patch.8e0af95fe009@nixpkgs.nixlore.dev>
In-Reply-To: <158881@nixpkgs.nixlore.dev>
References: <158881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158881/commits/8e0af95fe009dd8d9aacda2c2a8b9eac757801e6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/maxbachmann/RapidFuzz/blob/v2.0.2/CHANGELOG.md
---
 .../python-modules/rapidfuzz/default.nix      | 26 ++++++++++++++-----
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/rapidfuzz/default.nix b/pkgs/development/python-modules/rapidfuzz/default.nix
index 19ee86e93ab6..bdd56e4fdc7b 100644
--- a/pkgs/development/python-modules/rapidfuzz/default.nix
+++ b/pkgs/development/python-modules/rapidfuzz/default.nix
@@ -2,34 +2,48 @@
 , buildPythonPackage
 , pythonOlder
 , fetchFromGitHub
-, pytestCheckHook
+, cmake
+, cython
+, scikit-build
+, python
+, numpy
 , hypothesis
 , pandas
-, numpy
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "rapidfuzz";
-  version = "1.9.1";
+  version = "2.0.2";
 
-  disabled = pythonOlder "3.5";
+  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "maxbachmann";
     repo = "RapidFuzz";
     rev = "v${version}";
     fetchSubmodules = true;
-    sha256 = "sha256-aZqsQHrxmPqZARkqR1hWaj7XndOlCJjmWk1Cosx4skA=";
+    sha256 = "sha256-4gUh1GM5u1LuHAkMLz2iEpZDQvviAXenDbiOBE6cgjU=";
   };
 
+  nativeBuildInputs = [
+    cmake
+    cython
+    scikit-build
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_MODULE_PATH=${scikit-build}/${python.sitePackages}/skbuild/resources/cmake"
+  ];
+
   propagatedBuildInputs = [
     numpy
   ];
 
   checkInputs = [
-    pytestCheckHook
     hypothesis
     pandas
+    pytestCheckHook
   ];
 
   disabledTests = [
