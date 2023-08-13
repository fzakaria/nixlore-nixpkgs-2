From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.ibm-watson: remove postPatch section
Date: Sun, 13 Aug 2023 10:04:22 +0000
Message-ID: <248893.patch.4f9ae918e3d8@nixpkgs.nixlore.dev>
In-Reply-To: <248893@nixpkgs.nixlore.dev>
References: <248893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248893/commits/4f9ae918e3d8fb92cf1806c602d4d685ea54f573
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ibm-watson/default.nix     | 23 ++++++++-----------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/ibm-watson/default.nix b/pkgs/development/python-modules/ibm-watson/default.nix
index d7666abf58dd..522b7b13cc1c 100644
--- a/pkgs/development/python-modules/ibm-watson/default.nix
+++ b/pkgs/development/python-modules/ibm-watson/default.nix
@@ -1,15 +1,15 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, responses
+, ibm-cloud-sdk-core
+, pytest-rerunfailures
 , pytestCheckHook
+, python-dateutil
 , python-dotenv
-, pytest-rerunfailures
+, pythonOlder
 , requests
-, python-dateutil
+, responses
 , websocket-client
-, ibm-cloud-sdk-core
-, pythonOlder
 }:
 
 buildPythonPackage rec {
@@ -27,24 +27,19 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    requests
+    ibm-cloud-sdk-core
     python-dateutil
+    requests
     websocket-client
-    ibm-cloud-sdk-core
   ];
 
   nativeCheckInputs = [
-    responses
+    pytest-rerunfailures
     pytestCheckHook
     python-dotenv
-    pytest-rerunfailures
+    responses
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace websocket-client==1.1.0 websocket-client>=1.1.0
-  '';
-
   pythonImportsCheck = [
     "ibm_watson"
   ];
