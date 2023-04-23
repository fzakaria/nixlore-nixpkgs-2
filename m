From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.tinycss: disable on unsupported Python releases
Date: Sun, 23 Apr 2023 08:29:49 +0000
Message-ID: <227751.patch.b49aa4221b33@nixpkgs.nixlore.dev>
In-Reply-To: <227751@nixpkgs.nixlore.dev>
References: <227751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227751/commits/b49aa4221b330db57f08936b1dfac88f38f8b712
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add format
- use hash
- replace pkgs with lib
---
 pkgs/development/python-modules/tinycss/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tinycss/default.nix b/pkgs/development/python-modules/tinycss/default.nix
index ac59b9a310f3..2f69fedb2476 100644
--- a/pkgs/development/python-modules/tinycss/default.nix
+++ b/pkgs/development/python-modules/tinycss/default.nix
@@ -1,4 +1,4 @@
-{ pkgs
+{ lib
 , buildPythonPackage
 , fetchPypi
 , pytest
@@ -6,15 +6,19 @@
 , cython
 , cssutils
 , isPyPy
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "tinycss";
   version = "0.4";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "12306fb50e5e9e7eaeef84b802ed877488ba80e35c672867f548c0924a76716e";
+    hash = "sha256-EjBvtQ5enn6u74S4Au2HdIi6gONcZyhn9UjAkkp2cW4=";
   };
 
   nativeCheckInputs = [ pytest ];
@@ -38,7 +42,7 @@ buildPythonPackage rec {
   # Disable Cython tests for PyPy
   TINYCSS_SKIP_SPEEDUPS_TESTS = pkgs.lib.optional isPyPy true;
 
-  meta = with pkgs.lib; {
+  meta = with lib; {
     description = "Complete yet simple CSS parser for Python";
     homepage = "https://tinycss.readthedocs.io";
     changelog = "https://github.com/Kozea/tinycss/releases/tag/v${version}";
