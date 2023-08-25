From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python311Packages.logbook: 1.5.3 -> 1.6.0
Date: Fri, 25 Aug 2023 12:08:13 +0000
Message-ID: <251354.patch.17c37b2c4452@nixpkgs.nixlore.dev>
In-Reply-To: <251354@nixpkgs.nixlore.dev>
References: <251354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251354/commits/17c37b2c4452ca349ab1f19b4b5798892ced2fd3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/getlogbook/logbook/blob/1.6.0/CHANGES
---
 .../python-modules/logbook/default.nix        | 75 +++++++++++++++----
 1 file changed, 59 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/logbook/default.nix b/pkgs/development/python-modules/logbook/default.nix
index f21bf3e1ce257..d8251a40099f0 100644
--- a/pkgs/development/python-modules/logbook/default.nix
+++ b/pkgs/development/python-modules/logbook/default.nix
@@ -1,31 +1,69 @@
 { lib
+, brotli
 , buildPythonPackage
-, fetchPypi
-, isPy3k
+, cython
+, execnet
+, fetchFromGitHub
+, jinja2
 , pytestCheckHook
-, mock
-, brotli
+, pythonOlder
+, pyzmq
+, redis
+, setuptools
+, sqlalchemy
 }:
 
 buildPythonPackage rec {
   pname = "logbook";
-  version = "1.5.3";
+  version = "1.6.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    pname = "Logbook";
-    inherit version;
-    sha256 = "1s1gyfw621vid7qqvhddq6c3z2895ci4lq3g0r1swvpml2nm9x36";
+  src = fetchFromGitHub {
+    owner = "getlogbook";
+    repo = "logbook";
+    rev = "refs/tags/${version}";
+    hash = "sha256-2K6fM6MFrh3l0smhSz8RFd79AIOXQZJQbNLTJM4WZUo=";
   };
 
-  nativeCheckInputs = [
-    pytestCheckHook
-  ] ++ lib.optionals (!isPy3k) [
-    mock
+  nativeBuildInputs = [
+    cython
+    setuptools
   ];
 
-  propagatedBuildInputs = [
-    brotli
-  ];
+  passthru.optional-dependencies = {
+    execnet = [
+      execnet
+    ];
+    sqlalchemy = [
+      sqlalchemy
+    ];
+    redis = [
+      redis
+    ];
+    zmq = [
+      pyzmq
+    ];
+    compression = [
+      brotli
+    ];
+    jinja = [
+      jinja2
+    ];
+    all = [
+      brotli
+      execnet
+      jinja2
+      pyzmq
+      redis
+      sqlalchemy
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
 
   # Some of the tests use localhost networking.
   __darwinAllowLocalNetworking = true;
@@ -34,6 +72,11 @@ buildPythonPackage rec {
     "logbook"
   ];
 
+  disabledTests = [
+    # Test require Redis instance
+    "test_redis_handler"
+  ];
+
   meta = with lib; {
     description = "A logging replacement for Python";
     homepage = "https://logbook.readthedocs.io/";
