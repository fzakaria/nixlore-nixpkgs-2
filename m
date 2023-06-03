From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.atpublic: 3.1.1 -> 3.1.2
Date: Sat, 03 Jun 2023 15:00:46 +0000
Message-ID: <235776.patch.3521257d37c8@nixpkgs.nixlore.dev>
In-Reply-To: <235776@nixpkgs.nixlore.dev>
References: <235776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235776/commits/3521257d37c8e43c5c40ec98a3157ea9e0b5f237
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/atpublic/default.nix       | 23 ++++++++-----------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/atpublic/default.nix b/pkgs/development/python-modules/atpublic/default.nix
index d856aa544cb1..2226850c6ea3 100644
--- a/pkgs/development/python-modules/atpublic/default.nix
+++ b/pkgs/development/python-modules/atpublic/default.nix
@@ -3,29 +3,28 @@
 , fetchPypi
 , pytestCheckHook
 , pythonOlder
-, pdm-pep517
+, pdm-backend
 , sybil
-, typing-extensions
 }:
 
 buildPythonPackage rec {
   pname = "atpublic";
-  version = "3.1.1";
+  version = "3.1.2";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-MJjuEtAQfMUAnWH06A5e3PrEzaK9qgRkSvdYJ8sSGxg=";
+    hash = "sha256-iP933eDs2SG7ejH5FPqvixD+wEeL9KiZjzvpxcobR9o=";
   };
 
-  nativeBuildInputs = [
-    pdm-pep517
-  ];
+  postPatch = ''
+    sed -i '/cov=public/d' pyproject.toml
+  '';
 
-  propagatedBuildInputs = lib.optionals (pythonOlder "3.8") [
-    typing-extensions
+  nativeBuildInputs = [
+    pdm-backend
   ];
 
   nativeCheckInputs = [
@@ -33,10 +32,6 @@ buildPythonPackage rec {
     sybil
   ];
 
-  postPatch = ''
-    sed -i '/cov=public/d' pyproject.toml
-  '';
-
   pythonImportsCheck = [
     "public"
   ];
