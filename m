From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.pybids: 0.15.5 -> 0.15.6; unbreak
Date: Tue, 25 Apr 2023 18:08:33 +0000
Message-ID: <228171.patch.daa0521a3140@nixpkgs.nixlore.dev>
In-Reply-To: <228171@nixpkgs.nixlore.dev>
References: <228171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228171/commits/daa0521a3140ccc8310913844f0087e05b96654b
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pybids/default.nix         | 29 +++++++++++++++----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pybids/default.nix b/pkgs/development/python-modules/pybids/default.nix
index 862cff1b8daf..33660d9165e8 100644
--- a/pkgs/development/python-modules/pybids/default.nix
+++ b/pkgs/development/python-modules/pybids/default.nix
@@ -1,6 +1,8 @@
 { buildPythonPackage
 , lib
 , fetchPypi
+, fetchpatch
+, formulaic
 , click
 , num2words
 , numpy
@@ -11,19 +13,36 @@
 , bids-validator
 , sqlalchemy
 , pytestCheckHook
+, versioneer
+, pythonRelaxDepsHook
 }:
 
 buildPythonPackage rec {
-  version = "0.15.5";
+  version = "0.15.6";
   pname = "pybids";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ryIiWpFoh0KSmyLI4LDn+EkXEYwDIr8/A7opoZJ+bo4=";
+    hash = "sha256-OjWW08tyVDHkF0X3Pa+10HYD/7Gysp5DkEt9LaVxsdM=";
   };
 
+  patches = [
+    # remove after next release
+    (fetchpatch {
+      name = "fix-pybids-sqlalchemy-dep";
+      url = "https://github.com/bids-standard/pybids/commit/5f008dfc282394ef94a68d47dba37ceead9eac9a.patch";
+      hash = "sha256-gx6w35XqDBZ8cTGHeY/mz2xNQqza9E5z8bRJR7mbPcg=";
+      excludes = [ "pyproject.toml" ];  # not in PyPI dist
+    })
+  ];
+
+  nativeBuildInputs = [ pythonRelaxDepsHook ];
+
+  pythonRelaxDeps = [ "sqlalchemy" ];
+
   propagatedBuildInputs = [
     click
+    formulaic
     num2words
     numpy
     scipy
@@ -32,18 +51,18 @@ buildPythonPackage rec {
     patsy
     bids-validator
     sqlalchemy
+    versioneer
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
   pythonImportsCheck = [ "bids" ];
+  # looks for missing data:
+  disabledTests = [ "test_config_filename" ];
 
   meta = with lib; {
     description = "Python tools for querying and manipulating BIDS datasets";
     homepage = "https://github.com/bids-standard/pybids";
     license = licenses.mit;
     maintainers = with maintainers; [ jonringer ];
-    # Doesn't support sqlalchemy >=1.4
-    # See https://github.com/bids-standard/pybids/issues/680
-    broken = true;
   };
 }
