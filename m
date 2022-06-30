From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.hcloud: enable all tests
Date: Thu, 30 Jun 2022 16:34:44 +0000
Message-ID: <179725.patch.a046e6c8f31a@nixpkgs.nixlore.dev>
In-Reply-To: <179725@nixpkgs.nixlore.dev>
References: <179725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179725/commits/a046e6c8f31a4766d8374c5269ebb492f623072a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add pythonImportsCheck
- remove lint inputs
- disable on older Python releases
- add format
- update description
---
 .../python-modules/hcloud/default.nix         | 37 +++++++++++--------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/hcloud/default.nix b/pkgs/development/python-modules/hcloud/default.nix
index 6c79629919da..ad8e79b63fd1 100644
--- a/pkgs/development/python-modules/hcloud/default.nix
+++ b/pkgs/development/python-modules/hcloud/default.nix
@@ -2,39 +2,44 @@
 , buildPythonPackage
 , fetchPypi
 , future
-, requests
-, python-dateutil
-, flake8
-, isort
 , mock
-, pytest
-, isPy27
+, pytestCheckHook
+, python-dateutil
+, pythonOlder
+, requests
 }:
 
 buildPythonPackage rec {
   pname = "hcloud";
   version = "1.17.0";
-  disabled = isPy27;
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-+BQuBDi+J3xvod3uE67NXaFStIxt7H/Ulw3vG13CGeI=";
+    hash = "sha256-+BQuBDi+J3xvod3uE67NXaFStIxt7H/Ulw3vG13CGeI=";
   };
 
-  propagatedBuildInputs = [ future requests python-dateutil ];
+  propagatedBuildInputs = [
+    future
+    requests
+    python-dateutil
+  ];
 
-  checkInputs = [ flake8 isort mock pytest ];
+  checkInputs = [
+    mock
+    pytestCheckHook
+  ];
 
-  # Skip integration tests since they require a separate external fake API endpoint.
-  checkPhase = ''
-    pytest --ignore=tests/integration
-  '';
+  pythonImportsCheck = [
+    "hcloud"
+  ];
 
   meta = with lib; {
-    description = "Official Hetzner Cloud python library";
+    description = "Library for the Hetzner Cloud API";
     homepage = "https://github.com/hetznercloud/hcloud-python";
     license = licenses.mit;
-    platforms = platforms.all;
     maintainers = with maintainers; [ liff ];
   };
 }
