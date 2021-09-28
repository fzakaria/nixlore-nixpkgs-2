From: "Antoine Roy-Gobeil" <antoine@plot.ly>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python38Packages.dash: 1.21.0 -> 2.0.0
Date: Tue, 28 Sep 2021 16:07:58 +0000
Message-ID: <139778.patch.69ba6afac1e9@nixpkgs.nixlore.dev>
In-Reply-To: <139778@nixpkgs.nixlore.dev>
References: <139778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139778/commits/69ba6afac1e9ebf4a6525e0b5649573b60fa1200
X-GitHub-Login: antoinerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dash/default.nix           | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
index 807a08de67ec..c4ee753a1d15 100644
--- a/pkgs/development/python-modules/dash/default.nix
+++ b/pkgs/development/python-modules/dash/default.nix
@@ -9,20 +9,21 @@
 , dash-renderer
 , dash-html-components
 , dash-table
-, pytest
+, setuptools
 , pytest-mock
+, pytestCheckHook
 , mock
 }:
 
 buildPythonPackage rec {
   pname = "dash";
-  version = "1.21.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "plotly";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-X2yRlW6aXgRgKgRxLNBUHjkjMaw7K4iydzpWLBNt+Y8=";
+    sha256 = "1f5r2cqwa659rc61qa7zl1nqn7i1pr2ychydrfr92h1hm7kc06yi";
   };
 
   propagatedBuildInputs = [
@@ -34,23 +35,22 @@ buildPythonPackage rec {
     dash-renderer
     dash-html-components
     dash-table
+    setuptools
   ];
 
   checkInputs = [
-    pytest
-    pytest-mock
+    pytestCheckHook
     mock
+    pytest-mock
   ];
 
-  checkPhase = ''
-    pytest tests/unit/test_{configs,fingerprint,resources}.py \
-      tests/unit/dash/
-  '';
-
-  pythonImportsCheck = [
-    "dash"
+  pytestFlagsArray = [
+    "tests/unit/test_{configs,fingerprint,resources}.py"
+    "tests/unit/dash"
   ];
 
+  pythonImportsCheck = ["dash"];
+
   meta = with lib; {
     description = "Python framework for building analytical web applications";
     homepage = "https://dash.plot.ly/";
