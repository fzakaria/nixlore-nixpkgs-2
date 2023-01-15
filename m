From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.logutils: Fix tests
Date: Sun, 15 Jan 2023 09:55:06 +0000
Message-ID: <210868.patch.8ceba79d54eb@nixpkgs.nixlore.dev>
In-Reply-To: <210868@nixpkgs.nixlore.dev>
References: <210868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210868/commits/8ceba79d54eb1b2a0fd711166a4a10d51f10d2b1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/logutils/default.nix       | 22 ++++++++++++++++++-
 pkgs/top-level/python-packages.nix            |  4 +++-
 2 files changed, 24 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/logutils/default.nix b/pkgs/development/python-modules/logutils/default.nix
index 0a49262647e9..dbc52c48a47b 100644
--- a/pkgs/development/python-modules/logutils/default.nix
+++ b/pkgs/development/python-modules/logutils/default.nix
@@ -1,21 +1,41 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchPypi
+, pytestCheckHook
+, redis
+, redis-server
 }:
 
 buildPythonPackage rec {
   pname = "logutils";
   version = "0.3.5";
+  format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "bc058a25d5c209461f134e1f03cab637d66a7a5ccc12e593db56fbb279899a82";
   };
 
+  checkInputs = [
+    pytestCheckHook
+    redis
+    redis-server
+  ];
+
+  disabledTests = [
+    # https://bitbucket.org/vinay.sajip/logutils/issues/4/035-pytest-test-suite-warnings-and-errors
+    "test_hashandlers"
+  ];
+
+  disabledTestPaths = lib.optionals (stdenv.isDarwin) [
+    # Exception: unable to connect to Redis server
+    "tests/test_redis.py"
+  ];
+
   meta = with lib; {
     description = "Logging utilities";
     homepage = "https://bitbucket.org/vinay.sajip/logutils/";
     license = licenses.bsd0;
   };
-
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ecc9bab1b2d..b4b340a42ba5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5505,7 +5505,9 @@ self: super: with self; {
 
   loguru = callPackage ../development/python-modules/loguru { };
 
-  logutils = callPackage ../development/python-modules/logutils { };
+  logutils = callPackage ../development/python-modules/logutils {
+    redis-server = pkgs.redis;
+  };
 
   logzero = callPackage ../development/python-modules/logzero { };
 
