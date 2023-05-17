From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openpyxl: 3.1.1 -> 3.1.2
Date: Wed, 17 May 2023 09:02:31 +0000
Message-ID: <232385.patch.c05dcbe188c9@nixpkgs.nixlore.dev>
In-Reply-To: <232385@nixpkgs.nixlore.dev>
References: <232385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232385/commits/c05dcbe188c92fcffe02067855845c6adfbbeb78
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openpyxl/default.nix       | 42 ++++++++++---------
 1 file changed, 22 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/openpyxl/default.nix b/pkgs/development/python-modules/openpyxl/default.nix
index f8286a92a546..6adab952b953 100644
--- a/pkgs/development/python-modules/openpyxl/default.nix
+++ b/pkgs/development/python-modules/openpyxl/default.nix
@@ -1,35 +1,37 @@
 { lib
 , buildPythonPackage
-, fetchPypi
-, isPy27
-, pytest
-, jdcal
+, fetchFromGitLab
+, pythonOlder
 , et_xmlfile
+, pytestCheckHook
 , lxml
+, pillow
 }:
 
 buildPythonPackage rec {
   pname = "openpyxl";
-  version = "3.1.1";
-  disabled = isPy27; # 2.6.4 was final python2 release
+  version = "3.1.2";
+  format = "setuptools";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-8G1E4slzeBBovOXs+GCgm82xx/XOH6zV6aqCySyTrnI=";
-  };
+  disabled = pythonOlder "3.6";
 
-  nativeCheckInputs = [ pytest ];
-  propagatedBuildInputs = [ jdcal et_xmlfile lxml ];
+  src = fetchFromGitLab {
+    domain = "foss.heptapod.net";
+    owner = pname;
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-SWRbjA83AOLrfe6on2CSb64pH5EWXkfyYcTqWJNBEP0=";
+  };
 
-  postPatch = ''
-    # LICENSE.rst is missing, and setup.cfg currently doesn't contain anything useful anyway
-    # This should likely be removed in the next update
-    rm setup.cfg
-  '';
+  propagatedBuildInputs = [
+    et_xmlfile
+  ];
 
-  # Tests are not included in archive.
-  # https://bitbucket.org/openpyxl/openpyxl/issues/610
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+    lxml
+    pillow
+  ];
 
   meta = {
     description = "A Python library to read/write Excel 2007 xlsx/xlsm files";
