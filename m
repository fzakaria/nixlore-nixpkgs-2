From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.cliff: disable on unsupported Python releases
Date: Wed, 05 Jul 2023 08:59:01 +0000
Message-ID: <241637.patch.d5c1ca40999f@nixpkgs.nixlore.dev>
In-Reply-To: <241637@nixpkgs.nixlore.dev>
References: <241637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241637/commits/d5c1ca40999f9e8ac5a0c20b87f4f6b68cead8a8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cliff/default.nix           | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cliff/default.nix b/pkgs/development/python-modules/cliff/default.nix
index 978c1c3f62f8..fe7e5fb3461f 100644
--- a/pkgs/development/python-modules/cliff/default.nix
+++ b/pkgs/development/python-modules/cliff/default.nix
@@ -1,23 +1,27 @@
 { lib
-, buildPythonPackage
-, fetchPypi
 , autopage
+, buildPythonPackage
+, callPackage
 , cmd2
+, fetchPypi
 , importlib-metadata
 , installShellFiles
 , openstackdocstheme
 , pbr
 , prettytable
 , pyparsing
+, pythonOlder
 , pyyaml
-, stevedore
 , sphinx
-, callPackage
+, stevedore
 }:
 
 buildPythonPackage rec {
   pname = "cliff";
   version = "4.3.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
@@ -52,10 +56,12 @@ buildPythonPackage rec {
     installManPage doc/build/man/cliff.1
   '';
 
-  # check in passthru.tests.pytest to escape infinite recursion with stestr
+  # Check is done in passthru.tests.pytest to escape infinite recursion with stestr
   doCheck = false;
 
-  pythonImportsCheck = [ "cliff" ];
+  pythonImportsCheck = [
+    "cliff"
+  ];
 
   passthru.tests = {
     pytest = callPackage ./tests.nix { };
