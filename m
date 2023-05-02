From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.lifelines: 0.27.4 -> 0.27.7
Date: Tue, 02 May 2023 08:57:43 +0000
Message-ID: <229438.patch.625ac9ae98a0@nixpkgs.nixlore.dev>
In-Reply-To: <229438@nixpkgs.nixlore.dev>
References: <229438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229438/commits/625ac9ae98a09de4e71b40a1d448035fad05c170
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CamDavidsonPilon/lifelines/compare/refs/tags/v0.27.4...v0.27.7

Changelog: https://github.com/CamDavidsonPilon/lifelines/blob/v0.27.7/CHANGELOG.md
---
 .../python-modules/lifelines/default.nix      | 59 +++++++++++--------
 1 file changed, 35 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/lifelines/default.nix b/pkgs/development/python-modules/lifelines/default.nix
index 7e2496d23046..450138fdde68 100644
--- a/pkgs/development/python-modules/lifelines/default.nix
+++ b/pkgs/development/python-modules/lifelines/default.nix
@@ -1,46 +1,48 @@
 { lib
+, autograd
+, autograd-gamma
 , buildPythonPackage
+, dill
 , fetchFromGitHub
-, pytestCheckHook
+, flaky
+, formulaic
+, jinja2
+, matplotlib
 , numpy
-, scipy
 , pandas
-, matplotlib
-, autograd
-, autograd-gamma
-, formulaic
+, psutil
+, pytestCheckHook
+, pythonOlder
 , scikit-learn
+, scipy
 , sybil
-, flaky
-, jinja2
-, dill
-, psutil
 }:
 
 buildPythonPackage rec {
   pname = "lifelines";
-  version = "0.27.4";
+  version = "0.27.7";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "CamDavidsonPilon";
     repo = "lifelines";
-    rev = "v${version}";
-    hash = "sha256-KDoXplqkTsk85dmcTBhbj2GDcC4ry+2z5C2QHAnBTw4=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-6ulg3R59QHy31CXit8tddi6F0vPKVRZDIu0zdS19xu0=";
   };
 
   propagatedBuildInputs = [
-    numpy
-    scipy
-    pandas
-    matplotlib
     autograd
     autograd-gamma
     formulaic
+    matplotlib
+    numpy
+    pandas
+    scipy
   ];
 
-  pythonImportsCheck = [ "lifelines" ];
-
-  checkInputs = [
+  nativeCheckInputs = [
     dill
     flaky
     jinja2
@@ -50,14 +52,23 @@ buildPythonPackage rec {
     sybil
   ];
 
+  pythonImportsCheck = [
+    "lifelines"
+  ];
+
   disabledTestPaths = [
     "lifelines/tests/test_estimation.py"
   ];
 
-  meta = {
-    homepage = "https://lifelines.readthedocs.io";
+  disabledTests = [
+    "test_datetimes_to_durations_with_different_frequencies"
+  ];
+
+  meta = with lib; {
     description = "Survival analysis in Python";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ swflint ];
+    homepage = "https://lifelines.readthedocs.io";
+    changelog = "https://github.com/CamDavidsonPilon/lifelines/blob/v${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ swflint ];
   };
 }
