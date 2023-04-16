From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python310Packages.html5-parser: 0.4.10 -> 0.4.11
Date: Sun, 16 Apr 2023 15:50:37 +0000
Message-ID: <226496.patch.e9583cc89d33@nixpkgs.nixlore.dev>
In-Reply-To: <226496@nixpkgs.nixlore.dev>
References: <226496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226496/commits/e9583cc89d33d8f7e36035f9ac2a6f4704d0590e
X-GitHub-Login: mokrinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/html5-parser/default.nix        | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/html5-parser/default.nix b/pkgs/development/python-modules/html5-parser/default.nix
index 3909c352185f..2a8078f1f5ad 100644
--- a/pkgs/development/python-modules/html5-parser/default.nix
+++ b/pkgs/development/python-modules/html5-parser/default.nix
@@ -1,18 +1,24 @@
-{ lib, buildPythonPackage, fetchPypi, pkgs, pkg-config, chardet, lxml }:
+{ lib, buildPythonPackage, fetchPypi, pkgs, pkg-config, chardet, lxml, beautifulsoup4 }:
 
 buildPythonPackage rec {
   pname = "html5-parser";
-  version = "0.4.10";
+  version = "0.4.11";
+
+  format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "f9294418c0da95c2d5facc19d3dc32941093a6b8e3b3e4b36cc7b5a1697fbca4";
+    sha256 = "sha256-hbsW+qPN88bGhC4Mss4CgHy678bjuw87jhjavlEHB2M=";
   };
 
   nativeBuildInputs = [ pkg-config ];
   propagatedBuildInputs = [ chardet lxml pkgs.libxml2 ];
 
-  doCheck = false; # No such file or directory: 'run_tests.py'
+  nativeCheckInputs = [ beautifulsoup4 ];
+
+  pythonImportsCheck = [
+    "html5_parser"
+  ];
 
   meta = with lib; {
     description = "Fast C based HTML 5 parsing for python";
