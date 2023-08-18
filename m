From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python311Packages.m2crypto: enable tests
Date: Fri, 18 Aug 2023 20:22:29 +0000
Message-ID: <250027.patch.39f8327e758f@nixpkgs.nixlore.dev>
In-Reply-To: <250027@nixpkgs.nixlore.dev>
References: <250027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250027/commits/39f8327e758fdd0f33558f4166694bf148eed6a6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add pythonImportsCheck
---
 .../python-modules/m2crypto/default.nix       | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/m2crypto/default.nix b/pkgs/development/python-modules/m2crypto/default.nix
index fb677db5fcd6..34e1ad184fc0 100644
--- a/pkgs/development/python-modules/m2crypto/default.nix
+++ b/pkgs/development/python-modules/m2crypto/default.nix
@@ -4,9 +4,9 @@
 , fetchPypi
 , openssl
 , parameterized
+, pytestCheckHook
 , pythonOlder
 , swig2
-, typing
 }:
 
 buildPythonPackage rec {
@@ -45,8 +45,23 @@ buildPythonPackage rec {
     })
   ];
 
-  nativeBuildInputs = [ swig2 openssl ];
-  buildInputs = [ openssl parameterized ];
+  nativeBuildInputs = [
+    swig2
+    openssl
+  ];
+
+  buildInputs = [
+    openssl
+    parameterized
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "M2Crypto"
+  ];
 
   meta = with lib; {
     description = "A Python crypto and SSL toolkit";
