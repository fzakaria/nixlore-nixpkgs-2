From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.packet-python: remove pytest-runner
Date: Sat, 10 Jun 2023 16:47:21 +0000
Message-ID: <237076.patch.9cfb08f439eb@nixpkgs.nixlore.dev>
In-Reply-To: <237076@nixpkgs.nixlore.dev>
References: <237076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237076/commits/9cfb08f439eb01f5bd37c7ed26cb251cec35f33c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add format
- add chagnelog to meta
- add pythonImportsCheck
- switch to pytestCheckHook
- disable on unsupported Python releases
---
 .../python-modules/packet-python/default.nix  | 43 +++++++++++--------
 1 file changed, 26 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/packet-python/default.nix b/pkgs/development/python-modules/packet-python/default.nix
index 2d33c3f57233..8c88e6dc6ea7 100644
--- a/pkgs/development/python-modules/packet-python/default.nix
+++ b/pkgs/development/python-modules/packet-python/default.nix
@@ -1,38 +1,47 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, pytestCheckHook
+, pythonOlder
 , requests
-, python
-
-# For tests/setup.py
-, pytest
-, pytest-runner
 , requests-mock
 }:
 
 buildPythonPackage rec {
   pname = "packet-python";
   version = "1.44.3";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-WVfMELOoml7Hx78jy6TAwlFRLuSQu9dtsb6Khs6/cgI=";
   };
-  nativeBuildInputs = [ pytest-runner ];
-  propagatedBuildInputs = [ requests ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "pytest-runner" ""
+  '';
+
+  propagatedBuildInputs = [
+    requests
+  ];
+
   nativeCheckInputs = [
-    pytest
-    pytest-runner
+    pytestCheckHook
     requests-mock
   ];
 
-  checkPhase = ''
-    ${python.interpreter} setup.py test
-  '';
+  pythonImportsCheck = [
+    "packet"
+  ];
 
-  meta = {
-    description = "A Python client for the Packet API.";
-    homepage    = "https://github.com/packethost/packet-python";
-    license     = lib.licenses.lgpl3;
-    maintainers = with lib.maintainers; [ dipinhora ];
+  meta = with lib; {
+    description = "Python client for the Packet API";
+    homepage = "https://github.com/packethost/packet-python";
+    changelog = "https://github.com/packethost/packet-python/blob/v${version}/CHANGELOG.md";
+    license = licenses.lgpl3Only;
+    maintainers = with maintainers; [ dipinhora ];
   };
 }
