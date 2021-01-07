From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyairvisual: add pythonImportsCheck and update pytestFlagsArray
Date: Thu, 07 Jan 2021 14:28:07 +0000
Message-ID: <108677.patch.dc7bca1a3232@nixpkgs.nixlore.dev>
In-Reply-To: <108677@nixpkgs.nixlore.dev>
References: <108677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108677/commits/dc7bca1a3232203ec31446e24269a0035673a24d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyairvisual/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyairvisual/default.nix b/pkgs/development/python-modules/pyairvisual/default.nix
index 83f82dd26d04..93146b99ec27 100644
--- a/pkgs/development/python-modules/pyairvisual/default.nix
+++ b/pkgs/development/python-modules/pyairvisual/default.nix
@@ -43,13 +43,13 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [
-    "tests"
-  ];
+  # Ignore the examples as they are prefixed with test_
+  pytestFlagsArray = [ "--ignore examples/" ];
+  pythonImportsCheck = [ "pyairvisual" ];
 
   meta = with lib; {
     description = "A simple, clean, well-tested Python library for interacting with AirVisual©";
-    license = licenses.mit;
+    license = licenses.mit;	
     homepage = "https://github.com/bachya/pyairvisual";
   };
 }
