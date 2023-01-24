From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.particle: add changelog to meta
Date: Tue, 24 Jan 2023 17:19:55 +0000
Message-ID: <212463.patch.2c3e1e152717@nixpkgs.nixlore.dev>
In-Reply-To: <212463@nixpkgs.nixlore.dev>
References: <212463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212463/commits/2c3e1e15271759534b7b4a8d569c93fb2fe5c1ba
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/particle/default.nix       | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/particle/default.nix b/pkgs/development/python-modules/particle/default.nix
index 1564a4c21761..42896aeb0e60 100644
--- a/pkgs/development/python-modules/particle/default.nix
+++ b/pkgs/development/python-modules/particle/default.nix
@@ -19,6 +19,7 @@ buildPythonPackage rec {
     inherit pname version;
     sha256 = "sha256-SDdIg05+gfLNaQ+glitTf3Z/6K9HBci62mjIu9rIoX0=";
   };
+
   nativeBuildInputs = [
     setuptools-scm
   ];
@@ -29,6 +30,12 @@ buildPythonPackage rec {
     hepunits
   ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+    tabulate
+    pandas
+  ];
+
   pythonImportsCheck = [
     "particle"
   ];
@@ -41,16 +48,13 @@ buildPythonPackage rec {
     rm tests/particle/test_performance.py
   '';
 
-  nativeCheckInputs = [
-    pytestCheckHook
-    tabulate
-    pandas
-  ];
 
-  meta = {
-    description = "Package to deal with particles, the PDG particle data table, PDGIDs, etc.";
+
+  meta = with lib; {
+    description = "Package to deal with particles, the PDG particle data table and others";
     homepage = "https://github.com/scikit-hep/particle";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ doronbehar ];
+    changelog = "https://github.com/scikit-hep/particle/releases/tag/v${version}";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ doronbehar ];
   };
 }
