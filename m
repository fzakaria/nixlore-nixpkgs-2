From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.python-redis-lock: disable tests for linux
Date: Mon, 23 Jan 2023 14:13:12 +0000
Message-ID: <212270.patch.f40602a556c0@nixpkgs.nixlore.dev>
In-Reply-To: <212270@nixpkgs.nixlore.dev>
References: <212270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212270/commits/f40602a556c0277f17c919bd6c684b3e2af77809
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Remove vanschelven as maintainer, as requested by him.
---
 .../python-modules/python-redis-lock/default.nix     | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-redis-lock/default.nix b/pkgs/development/python-modules/python-redis-lock/default.nix
index 263e01bafd78..4393de7df3ce 100644
--- a/pkgs/development/python-modules/python-redis-lock/default.nix
+++ b/pkgs/development/python-modules/python-redis-lock/default.nix
@@ -5,8 +5,9 @@
 , redis
 , pytestCheckHook
 , process-tests
-, pkgs
 , withDjango ? false, django-redis
+, gevent
+, eventlet
 }:
 
 buildPythonPackage rec {
@@ -23,9 +24,11 @@ buildPythonPackage rec {
   ] ++ lib.optional withDjango django-redis;
 
   nativeCheckInputs = [
+    eventlet
+    gevent
     pytestCheckHook
     process-tests
-    pkgs.redis
+    redis
   ];
 
   disabledTests = [
@@ -37,10 +40,13 @@ buildPythonPackage rec {
     "test_reset_all_signalizes"
   ];
 
+  doCheck = !stdenv.isLinux;  # AttributeError: 'object' object has no attribute 'register_script'
+                              # FileNotFoundError: [Errno 2] No such file or directory: 'redis-server'
+
   meta = with lib; {
     homepage = "https://github.com/ionelmc/python-redis-lock";
     license = licenses.bsd2;
     description = "Lock context manager implemented via redis SETNX/BLPOP";
-    maintainers = with maintainers; [ vanschelven ];
+    maintainers = with maintainers; [ ];
   };
 }
