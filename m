From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python310Packages.sigtools: add pythonImportsCheck
Date: Wed, 16 Nov 2022 07:42:25 +0000
Message-ID: <201459.patch.7ea97bf4afd8@nixpkgs.nixlore.dev>
In-Reply-To: <201459@nixpkgs.nixlore.dev>
References: <201459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201459/commits/7ea97bf4afd8436ab958f7f3fbf32d601fd1f2df
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update meta
---
 .../python-modules/sigtools/default.nix       | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/sigtools/default.nix b/pkgs/development/python-modules/sigtools/default.nix
index ac3417ca0c3d..a41bdbf184bd 100644
--- a/pkgs/development/python-modules/sigtools/default.nix
+++ b/pkgs/development/python-modules/sigtools/default.nix
@@ -1,13 +1,13 @@
 { lib
+, attrs
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
-, sphinx
 , mock
+, pythonOlder
 , repeated-test
-, unittestCheckHook
-, attrs
 , setuptools-scm
+, sphinx
+, unittestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -19,7 +19,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-S44TWpzU0uoA2mcMCTNy105nK6OruH9MmNjnPepURFw=";
+    hash = "sha256-S44TWpzU0uoA2mcMCTNy105nK6OruH9MmNjnPepURFw=";
   };
 
   nativeBuildInputs = [
@@ -37,10 +37,14 @@ buildPythonPackage rec {
     unittestCheckHook
   ];
 
+  pythonImportsCheck = [
+    "sigtools"
+  ];
+
   meta = with lib; {
-    description = "Utilities for working with 3.3's inspect.Signature objects.";
-    homepage = "https://pypi.python.org/pypi/sigtools";
+    description = "Utilities for working with inspect.Signature objects";
+    homepage = "https://sigtools.readthedocs.io/";
     license = licenses.mit;
+    maintainers = with maintainers; [ ];
   };
-
 }
