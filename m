From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pysaml2: switch to pytestCheckHook
Date: Mon, 22 Nov 2021 16:17:24 +0000
Message-ID: <147014.patch.25bfb58ed0bd@nixpkgs.nixlore.dev>
In-Reply-To: <147014@nixpkgs.nixlore.dev>
References: <147014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147014/commits/25bfb58ed0bda9c0532d3c9c6a3ffad99b717f43
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysaml2/default.nix        | 63 ++++++++++---------
 1 file changed, 34 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/pysaml2/default.nix b/pkgs/development/python-modules/pysaml2/default.nix
index ce1fe4b936fc..bc21b0a309d1 100644
--- a/pkgs/development/python-modules/pysaml2/default.nix
+++ b/pkgs/development/python-modules/pysaml2/default.nix
@@ -1,22 +1,23 @@
 { lib
 , buildPythonPackage
-, pythonOlder
-, fetchFromGitHub
-, substituteAll
-, xmlsec
 , cryptography
 , defusedxml
-, pyopenssl
-, python-dateutil
-, pytz, requests
-, six
+, fetchFromGitHub
+, importlib-resources
 , mock
 , pyasn1
 , pymongo
-, pytest
+, pyopenssl
+, pytestCheckHook
+, python-dateutil
+, pythonOlder
+, pytz
+, requests
 , responses
+, six
+, substituteAll
 , xmlschema
-, importlib-resources
+, xmlsec
 }:
 
 buildPythonPackage rec {
@@ -33,18 +34,6 @@ buildPythonPackage rec {
     sha256 = "sha256-3Yl6j6KAlw7QQYnwU7+naY6D97IqX766zguekKAuic8=";
   };
 
-  patches = [
-    (substituteAll {
-      src = ./hardcode-xmlsec1-path.patch;
-      inherit xmlsec;
-    })
-  ];
-
-  postPatch = ''
-    # fix failing tests on systems with 32bit time_t
-    sed -i 's/2999\(-.*T\)/2029\1/g' tests/*.xml
-  '';
-
   propagatedBuildInputs = [
     cryptography
     python-dateutil
@@ -62,18 +51,34 @@ buildPythonPackage rec {
     mock
     pyasn1
     pymongo
-    pytest
+    pytestCheckHook
     responses
   ];
 
-  # Disabled tests try to access the network
-  checkPhase = ''
-    py.test -k "not test_load_extern_incommon \
-            and not test_load_remote_encoding \
-            and not test_load_external \
-            and not test_conf_syslog"
+  patches = [
+    (substituteAll {
+      src = ./hardcode-xmlsec1-path.patch;
+      inherit xmlsec;
+    })
+  ];
+
+  postPatch = ''
+    # fix failing tests on systems with 32bit time_t
+    sed -i 's/2999\(-.*T\)/2029\1/g' tests/*.xml
   '';
 
+  disabledTests = [
+    # Disabled tests try to access the network
+    "test_load_extern_incommon"
+    "test_load_remote_encoding"
+    "test_load_external"
+    "test_conf_syslog"
+  ];
+
+  pythonImportsCheck = [
+    "saml2"
+  ];
+
   meta = with lib; {
     description = "Python implementation of SAML Version 2 Standard";
     homepage = "https://github.com/IdentityPython/pysaml2";
