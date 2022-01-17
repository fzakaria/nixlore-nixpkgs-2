From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pep517: 0.9.1 -> 0.12.0
Date: Mon, 17 Jan 2022 14:47:07 +0000
Message-ID: <155379.patch.35e70f2ccdb4@nixpkgs.nixlore.dev>
In-Reply-To: <155379@nixpkgs.nixlore.dev>
References: <155379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155379/commits/35e70f2ccdb4d3d7b7ce010002277df83b03f563
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pep517/default.nix         | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pep517/default.nix b/pkgs/development/python-modules/pep517/default.nix
index 90dc50461990..cdf4cae4109f 100644
--- a/pkgs/development/python-modules/pep517/default.nix
+++ b/pkgs/development/python-modules/pep517/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , flit-core
-, toml
+, tomli
 , pythonOlder
 , importlib-metadata
 , zipp
@@ -14,12 +14,13 @@
 
 buildPythonPackage rec {
   pname = "pep517";
-  version = "0.9.1";
+  version = "0.12.0";
   format = "pyproject";
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0zqidxah03qpnp6zkg3zd1kmd5f79hhdsfmlc0cldaniy80qddxf";
+    sha256 = "sha256-kxN42T0RspjPUR3WNM9epMskmijvhBYLMkfumvtOirA=";
   };
 
   nativeBuildInputs = [
@@ -27,7 +28,7 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
-    toml
+    tomli
   ] ++ lib.optionals (pythonOlder "3.8") [
     importlib-metadata zipp
   ];
@@ -41,9 +42,18 @@ buildPythonPackage rec {
 
   preCheck = ''
     rm pytest.ini # wants flake8
-    rm tests/test_meta.py # wants to run pip
   '';
 
+  disabledTests = [
+    # these import setuptools, which for some reason cannot be found
+    "test_issue_104"
+    "test_setup_py"
+    # skip these instead of removing test_meta.py
+    "test_meta_for_this_package"
+    "test_classic_package"
+    "test_meta_output"
+  ];
+
   meta = {
     description = "Wrappers to build Python packages using PEP 517 hooks";
     license = lib.licenses.mit;
