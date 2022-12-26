From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.wsgi-intercept: disable on older Python releases
Date: Mon, 26 Dec 2022 18:29:20 +0000
Message-ID: <207859.patch.ed7431f8ba4c@nixpkgs.nixlore.dev>
In-Reply-To: <207859@nixpkgs.nixlore.dev>
References: <207859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207859/commits/ed7431f8ba4c2919fa5f97bd57fd1ad53d7d85f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wsgi-intercept/default.nix | 35 +++++++++++++++----
 1 file changed, 29 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/wsgi-intercept/default.nix b/pkgs/development/python-modules/wsgi-intercept/default.nix
index ca7b3b06a39b..164cdbf01478 100644
--- a/pkgs/development/python-modules/wsgi-intercept/default.nix
+++ b/pkgs/development/python-modules/wsgi-intercept/default.nix
@@ -1,18 +1,39 @@
-{ lib, buildPythonPackage, fetchPypi, six, httplib2, py, pytestCheckHook, requests, urllib3 }:
+{ lib
+, buildPythonPackage
+, fetchPypi
+, six
+, httplib2
+, py
+, pytestCheckHook
+, pythonOlder
+, requests
+, urllib3
+}:
 
 buildPythonPackage rec {
   pname = "wsgi-intercept";
   version = "1.11.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     pname = "wsgi_intercept";
     inherit version;
-    sha256 = "sha256-KvrZs+EgeK7Du7ni6icKHfcF0W0RDde0W6Aj/EPZ2Hw=";
+    hash = "sha256-KvrZs+EgeK7Du7ni6icKHfcF0W0RDde0W6Aj/EPZ2Hw=";
   };
 
-  propagatedBuildInputs = [ six ];
+  propagatedBuildInputs = [
+    six
+  ];
 
-  checkInputs = [ httplib2 py pytestCheckHook requests urllib3 ];
+  checkInputs = [
+    httplib2
+    py
+    pytestCheckHook
+    requests
+    urllib3
+  ];
 
   disabledTests = [
     "test_http_not_intercepted"
@@ -20,10 +41,12 @@ buildPythonPackage rec {
     "test_https_no_ssl_verification_not_intercepted"
   ];
 
-  pythonImportsCheck = [ "wsgi_intercept" ];
+  pythonImportsCheck = [
+    "wsgi_intercept"
+  ];
 
   meta = with lib; {
-    description = "wsgi_intercept installs a WSGI application in place of a real URI for testing";
+    description = "Module that acts as a WSGI application in place of a real URI for testing";
     homepage = "https://github.com/cdent/wsgi-intercept";
     license = licenses.mit;
     maintainers = with maintainers; [ SuperSandro2000 ];
