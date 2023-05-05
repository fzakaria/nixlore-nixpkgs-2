From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.pyzmq: 24.0.1 -> 25.0.2
Date: Fri, 05 May 2023 22:56:58 +0000
Message-ID: <230222.patch.182f52ef342d@nixpkgs.nixlore.dev>
In-Reply-To: <230222@nixpkgs.nixlore.dev>
References: <230222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230222/commits/182f52ef342d17e2a48f7708809139a155ecc33c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zeromq/pyzmq/blob/v25.0.2/docs/source/changelog.md
---
 .../python-modules/pyzmq/default.nix            | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyzmq/default.nix b/pkgs/development/python-modules/pyzmq/default.nix
index 74f5b3afc1d6..80c2a06cf134 100644
--- a/pkgs/development/python-modules/pyzmq/default.nix
+++ b/pkgs/development/python-modules/pyzmq/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , py
+, pytest-asyncio
 , pytestCheckHook
 , python
 , pythonOlder
@@ -11,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pyzmq";
-  version = "24.0.1";
+  version = "25.0.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-IW9dfbtnFmdZ5ZsEebyoK4rPm+1gFbUmuOsQFD+wjnc=";
+    hash = "sha256-a4wbu3DoaNyIgBqlMsrmvU47UjN4RpK3hvF60pYuUUk=";
   };
 
   buildInputs = [
@@ -30,6 +31,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    pytest-asyncio
     pytestCheckHook
     tornado
   ];
@@ -51,6 +53,14 @@ buildPythonPackage rec {
     # Test fails
     "test_mockable"
     # Issues with the sandbox
+    "test_callable_check"
+    "test_on_recv_wake"
+    "test_deny"
+    "test_allow"
+    "test_on_recv_basic"
+    "test_on_recv_async"
+    "TestThreadAuthentication"
+    "TestAsyncioAuthentication"
     "TestFutureSocket"
     "TestIOLoop"
     "TestPubLog"
@@ -62,6 +72,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python bindings for ØMQ";
     homepage = "https://pyzmq.readthedocs.io/";
+    changelog = "https://github.com/zeromq/pyzmq/blob/v${version}/docs/source/changelog.md";
     license = with licenses; [ bsd3 /* or */ lgpl3Only ];
     maintainers = with maintainers; [ ];
   };
