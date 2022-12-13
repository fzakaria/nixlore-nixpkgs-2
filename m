From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pytest-filter-subpackage: add changelog to meta
Date: Tue, 13 Dec 2022 01:46:17 +0000
Message-ID: <205863.patch.81503a91c8b7@nixpkgs.nixlore.dev>
In-Reply-To: <205863@nixpkgs.nixlore.dev>
References: <205863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205863/commits/81503a91c8b74fa2a4dfd2c21c2232d00dce8d34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-filter-subpackage/default.nix       | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-filter-subpackage/default.nix b/pkgs/development/python-modules/pytest-filter-subpackage/default.nix
index a66f26275fc6..9142d3d62792 100644
--- a/pkgs/development/python-modules/pytest-filter-subpackage/default.nix
+++ b/pkgs/development/python-modules/pytest-filter-subpackage/default.nix
@@ -5,23 +5,29 @@
 , pytest-cov
 , pytest-doctestplus
 , pytestCheckHook
+, pythonOlder
 , setuptools-scm
 }:
 
 buildPythonPackage rec {
   pname = "pytest-filter-subpackage";
   version = "0.1.2";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-H66jZxeAPlJFiNbBCdJtINOzRCLo1qloEnWJd9ygF4I=";
+    hash = "sha256-H66jZxeAPlJFiNbBCdJtINOzRCLo1qloEnWJd9ygF4I=";
   };
 
   nativeBuildInputs = [
     setuptools-scm
   ];
 
-  buildInputs = [ pytest ];
+  buildInputs = [
+    pytest
+  ];
 
   propagatedBuildInputs = [
     pytest-doctestplus
@@ -33,11 +39,15 @@ buildPythonPackage rec {
   ];
 
   # missing some files
-  disabledTests = [ "with_rst" ];
+  disabledTests = [
+    "with_rst"
+  ];
 
   meta = with lib; {
     description = "Meta-package containing dependencies for testing";
-    homepage = "https://astropy.org";
+    homepage = "https://github.com/astropy/pytest-filter-subpackage";
+    changelog = "https://github.com/astropy/pytest-filter-subpackage/blob/v${version}/CHANGES.rst";
     license = licenses.bsd3;
+    maintainers = with maintainers; [ ];
   };
 }
