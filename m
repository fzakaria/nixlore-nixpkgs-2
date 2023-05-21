From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.yapf: 0.32.0 -> 0.33.0
Date: Sun, 21 May 2023 20:02:35 +0000
Message-ID: <233297.patch.477ee9341878@nixpkgs.nixlore.dev>
In-Reply-To: <233297@nixpkgs.nixlore.dev>
References: <233297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233297/commits/477ee93418789493fa8cb562f5f6491780f8e340
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/google/yapf/blob/v0.33.0/CHANGELOG
---
 pkgs/development/python-modules/yapf/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yapf/default.nix b/pkgs/development/python-modules/yapf/default.nix
index f5cba78a2026..f50bd5754e1e 100644
--- a/pkgs/development/python-modules/yapf/default.nix
+++ b/pkgs/development/python-modules/yapf/default.nix
@@ -3,17 +3,26 @@
 , fetchPypi
 , isPyPy
 , nose
+, pythonOlder
+, tomli
 }:
 
 buildPythonPackage rec {
   pname = "yapf";
-  version = "0.32.0";
+  version = "0.33.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-o/UIXTfvfj4ATEup+bPkDFT/GQHNER8FFFrjE6fGfRs=";
+    hash = "sha256-2mK9/qPfNnNVM1HmJGq+0m2f5ngOVIpa+ecPbStPW5o=";
   };
 
+  nativeBuildInputs = [
+    tomli
+  ];
+
   # nose is unavailable on pypy
   doCheck = !isPyPy;
 
@@ -23,6 +32,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     homepage = "https://github.com/google/yapf";
+    changelog = "https://github.com/google/yapf/blob/v${version}/CHANGELOG";
     description = "Yet Another Python Formatter";
     longDescription = ''
       Most of the current formatters for Python --- e.g., autopep8, and pep8ify
