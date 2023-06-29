From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.netio: 1.0.7 -> 1.0.10
Date: Thu, 29 Jun 2023 11:53:08 +0000
Message-ID: <240523.patch.700a63bc255a@nixpkgs.nixlore.dev>
In-Reply-To: <240523@nixpkgs.nixlore.dev>
References: <240523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240523/commits/700a63bc255adaa9b0fda245eb96f32c6c366ab6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/netioproducts/PyNetio/blob/v1.0.10/CHANGELOG.md
---
 .../python-modules/netio/default.nix          | 25 +++++++++----------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/netio/default.nix b/pkgs/development/python-modules/netio/default.nix
index 46186fbab750..82e5d1641fd8 100644
--- a/pkgs/development/python-modules/netio/default.nix
+++ b/pkgs/development/python-modules/netio/default.nix
@@ -1,35 +1,34 @@
 { lib
 , buildPythonPackage
-, fetchFromGitHub
+, fetchPypi
 , pyopenssl
 , pythonOlder
 , requests
+, setuptools
 }:
 
 buildPythonPackage rec {
   pname = "netio";
-  version = "1.0.7";
-  format = "setuptools";
+  version = "1.0.10";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
-  src = fetchFromGitHub {
-    owner = "netioproducts";
-    repo = "PyNetio";
-    rev = "v${version}";
-    hash = "sha256-07GzT9j27KmrTQ7naIdlIz7HB9knHpjH4mQhlwUKucU=";
+  src = fetchPypi {
+    pname ="Netio";
+    inherit version;
+    hash = "sha256-+fGs7ZwvspAW4GlO5Hx+gNb+7Mhl9HC4pijHyk+8PYs=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [
     requests
     pyopenssl
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "import py2exe" ""
-  '';
-
   pythonImportsCheck = [
     "Netio"
   ];
