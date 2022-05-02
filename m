From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pywinrm: 0.4.2 -> 0.4.3
Date: Mon, 02 May 2022 22:02:26 +0000
Message-ID: <171319.patch.eeb57890bb96@nixpkgs.nixlore.dev>
In-Reply-To: <171319@nixpkgs.nixlore.dev>
References: <171319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171319/commits/eeb57890bb962ef6a9998a5eb6c780016e8d3d3a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pywinrm/default.nix        | 40 +++++++++++++------
 1 file changed, 28 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pywinrm/default.nix b/pkgs/development/python-modules/pywinrm/default.nix
index 629c75bfeaf6..8830ee67e2d8 100644
--- a/pkgs/development/python-modules/pywinrm/default.nix
+++ b/pkgs/development/python-modules/pywinrm/default.nix
@@ -1,10 +1,10 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, isPy38
+, pythonOlder
 , kerberos
 , mock
-, pytest
+, pytestCheckHook
 , requests
 , requests_ntlm
 , six
@@ -13,25 +13,41 @@
 
 buildPythonPackage rec {
   pname = "pywinrm";
-  version = "0.4.2";
-  disabled = isPy38;
+  version = "0.4.3";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "e7865ec5e46e7fedb859c656cfaba4fcf669de7c042b5a7d8a759544636bcfb7";
+    hash = "sha256-mVZ0v1rGSyViycVlQEcxCeUw02veEMJi1aUpYSGtVWU=";
   };
 
-  checkInputs = [ mock pytest ];
-  propagatedBuildInputs = [ requests requests_ntlm six kerberos xmltodict ];
+  propagatedBuildInputs = [
+    requests
+    requests_ntlm
+    six
+    kerberos
+    xmltodict
+  ];
+
+  checkInputs = [
+    mock
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "winrm"
+  ];
+
+  pytestFlagsArray = [
+    "winrm/tests/"
+  ];
 
   meta = with lib; {
     description = "Python library for Windows Remote Management";
     homepage = "https://github.com/diyan/pywinrm";
     license = licenses.mit;
-    maintainers = with maintainers; [
-      elasticdog
-      kamadorueda
-    ];
-    platforms = platforms.all;
+    maintainers = with maintainers; [ elasticdog kamadorueda ];
   };
 }
