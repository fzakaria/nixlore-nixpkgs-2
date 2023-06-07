From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.sseclient: remove pytest-runner
Date: Wed, 07 Jun 2023 22:39:27 +0000
Message-ID: <236542.patch.50c3a639b621@nixpkgs.nixlore.dev>
In-Reply-To: <236542@nixpkgs.nixlore.dev>
References: <236542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236542/commits/50c3a639b62175f7a4c9efc5a14b73b2fccd04b6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
- add format
---
 .../python-modules/sseclient/default.nix      | 34 +++++++++++++------
 1 file changed, 24 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/sseclient/default.nix b/pkgs/development/python-modules/sseclient/default.nix
index 0c3e597952d0..b0a3fac3f328 100644
--- a/pkgs/development/python-modules/sseclient/default.nix
+++ b/pkgs/development/python-modules/sseclient/default.nix
@@ -1,24 +1,38 @@
-{ lib, buildPythonPackage, fetchPypi, isPy27
-, requests, six
-, backports_unittest-mock, pytestCheckHook, pytest-runner }:
+{ lib
+, backports_unittest-mock
+, buildPythonPackage
+, fetchPypi
+, pytestCheckHook
+, pythonOlder
+, requests
+, six
+}:
 
 buildPythonPackage rec {
   pname = "sseclient";
   version = "0.0.27";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "b2fe534dcb33b1d3faad13d60c5a7c718e28f85987f2a034ecf5ec279918c11c";
+    hash = "sha256-sv5TTcszsdP6rRPWDFp8cY4o+FmH8qA07PXsJ5kYwRw=";
   };
 
-  propagatedBuildInputs = [ requests six ];
+  propagatedBuildInputs = [
+    requests
+    six
+  ];
 
-  # some tests use python3 strings
-  doCheck = !isPy27;
-  nativeCheckInputs = [ backports_unittest-mock pytestCheckHook pytest-runner ];
+  nativeCheckInputs = [
+    backports_unittest-mock
+    pytestCheckHook
+  ];
 
-  # tries to open connection to wikipedia
-  disabledTests = [ "event_stream" ];
+  disabledTests = [
+    "event_stream"
+  ];
 
   meta = with lib; {
     description = "Client library for reading Server Sent Event streams";
