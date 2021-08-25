From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-randomly: 3.6.0 -> 3.10.1
Date: Wed, 25 Aug 2021 11:46:50 +0000
Message-ID: <135660.patch.e89bbb7c6fc6@nixpkgs.nixlore.dev>
In-Reply-To: <135660@nixpkgs.nixlore.dev>
References: <135660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135660/commits/e89bbb7c6fc66ad3677961fc2fcd68cdf4665ae1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-randomly/default.nix               | 30 ++++++++++++++-----
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-randomly/default.nix b/pkgs/development/python-modules/pytest-randomly/default.nix
index 0020a4bf433f..4defeb6d2a60 100644
--- a/pkgs/development/python-modules/pytest-randomly/default.nix
+++ b/pkgs/development/python-modules/pytest-randomly/default.nix
@@ -1,24 +1,35 @@
-{ lib, buildPythonPackage, fetchFromGitHub, pythonOlder
-, factory_boy, faker, numpy, backports-entry-points-selectable
-, pytestCheckHook, pytest-xdist
+{ lib
+, buildPythonPackage
+, factory_boy
+, faker
+, fetchFromGitHub
+, importlib-metadata
+, numpy
+, pytest
+, pytest-xdist
+, pytestCheckHook
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "pytest-randomly";
-  version = "3.6.0";
+  version = "3.10.1";
 
   disabled = pythonOlder "3.6";
 
-  # fetch from GitHub as pypi tarball doesn't include tests
   src = fetchFromGitHub {
     repo = pname;
     owner = "pytest-dev";
     rev = version;
-    sha256 = "17s7gx8b7sl7mp77f5dxzwbb32qliz9awrp6xz58bhjqp7pcsa5h";
+    sha256 = "sha256-c8Alt3FjhDZ2CrGTe/rEFrDwwA0mjhCK0wA1j7KG54M=";
   };
 
+  buildInputs = [
+    pytest
+  ];
+
   propagatedBuildInputs = [
-    backports-entry-points-selectable
+    importlib-metadata
   ];
 
   checkInputs = [
@@ -28,13 +39,16 @@ buildPythonPackage rec {
     factory_boy
     faker
   ];
+
   # needs special invocation, copied from tox.ini
   pytestFlagsArray = [ "-p" "no:randomly" ];
 
+  pythonImportsCheck = [ "pytest_randomly" ];
+
   meta = with lib; {
     description = "Pytest plugin to randomly order tests and control random.seed";
     homepage = "https://github.com/pytest-dev/pytest-randomly";
     license = licenses.bsd3;
-    maintainers = [ maintainers.sternenseemann ];
+    maintainers = with maintainers; [ sternenseemann ];
   };
 }
