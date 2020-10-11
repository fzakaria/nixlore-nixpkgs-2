From: "Ruud van Asseldonk" <dev@veniogames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.proto-plus: run tests
Date: Sun, 11 Oct 2020 20:34:09 +0000
Message-ID: <100275.patch.ba59dad56b5a@nixpkgs.nixlore.dev>
In-Reply-To: <100275@nixpkgs.nixlore.dev>
References: <100275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100275/commits/ba59dad56b5acfd4a582a424791154dc8ed8d3dc
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As risicle pointed out, the tests were not being run previously, because
they failed to discover any tests. Add the Pytest hook to fix this. This
also reveals that the package needs Python 3.
---
 pkgs/development/python-modules/proto-plus/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/proto-plus/default.nix b/pkgs/development/python-modules/proto-plus/default.nix
index 6048f393d87e..17a02673cc3a 100644
--- a/pkgs/development/python-modules/proto-plus/default.nix
+++ b/pkgs/development/python-modules/proto-plus/default.nix
@@ -1,7 +1,10 @@
 { stdenv
 , buildPythonPackage
 , fetchPypi
+, pytestCheckHook
+, isPy3k
 , protobuf
+, google_api_core
 }:
 
 buildPythonPackage rec {
@@ -13,7 +16,11 @@ buildPythonPackage rec {
     sha256 = "0n8ia51jg2dkab2sf0qnh39bssqhz65ybcqr78f3zzf7ja923lkr";
   };
 
-  propagatedBuildInputs = [ protobuf ];
+  # The tests import unittest.mock, introduced in Python 3.3.
+  disabled = !isPy3k;
+
+  checkInputs = [ pytestCheckHook ];
+  propagatedBuildInputs = [ protobuf google_api_core ];
 
   meta = with stdenv.lib; {
     description = "Beautiful, idiomatic protocol buffers in Python";
