From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/81] pythonPackages.flask-restful: switch to pytestCheckHook
Date: Sun, 07 Mar 2021 01:13:15 +0000
Message-ID: <115303.patch.180d83550db8@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/180d83550db881ddc81f3a7d803b724337046dc6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-restful/default.nix       | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/flask-restful/default.nix b/pkgs/development/python-modules/flask-restful/default.nix
index d5b48fd0428a..da24d8d13df3 100644
--- a/pkgs/development/python-modules/flask-restful/default.nix
+++ b/pkgs/development/python-modules/flask-restful/default.nix
@@ -1,5 +1,5 @@
 { lib, buildPythonPackage, fetchPypi, fetchpatch, isPy3k
-, nose, mock, blinker, pytest
+, nose, mock, blinker, pytestCheckHook
 , flask, six, pytz, aniso8601, pycrypto
 }:
 
@@ -14,13 +14,17 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ flask six pytz aniso8601 pycrypto ];
 
-  checkInputs = [ pytest nose mock blinker ];
+  checkInputs = [ pytestCheckHook nose mock blinker ];
 
   # test_reqparse.py: werkzeug move Multidict location (only imported in tests)
   # handle_non_api_error isn't updated for addition encoding argument
-  checkPhase = ''
-    pytest --ignore=tests/test_reqparse.py -k 'not handle_non_api_error'
-  '';
+  disabledTestPaths = [
+    "tests/test_reqparse.py"
+  ];
+
+  disabledTests = [
+    "handle_non_api_error"
+  ];
 
   meta = with lib; {
     homepage = "https://flask-restful.readthedocs.io/";
