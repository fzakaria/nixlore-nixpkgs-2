From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Package.celery-singleton: enable redis tests
Date: Wed, 04 Oct 2023 18:28:35 +0000
Message-ID: <259045.patch.9f8a5c59cc89@nixpkgs.nixlore.dev>
In-Reply-To: <259045@nixpkgs.nixlore.dev>
References: <259045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259045/commits/9f8a5c59cc89c55a8a4df13710244a060ea15fa2
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../celery-singleton/default.nix              | 20 +++++++++----------
 pkgs/top-level/python-packages.nix            |  4 +++-
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/celery-singleton/default.nix b/pkgs/development/python-modules/celery-singleton/default.nix
index bb3ac446a600..93e2588563cc 100644
--- a/pkgs/development/python-modules/celery-singleton/default.nix
+++ b/pkgs/development/python-modules/celery-singleton/default.nix
@@ -7,12 +7,13 @@
 , redis
 , pytestCheckHook
 , pytest-celery
+, redisServer
 }:
 
 buildPythonPackage rec {
   pname = "celery-singleton";
   version = "0.3.1";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "steinitzu";
@@ -54,15 +55,14 @@ buildPythonPackage rec {
 
   pytestFlagsArray = [ "tests" ];
 
-  # Tests require a running Redis backend
-  disabledTests = [
-    "TestLock"
-    "TestUnlock"
-    "TestClear"
-    "TestSimpleTask"
-    "TestRaiseOnDuplicateConfig"
-    "TestUniqueOn"
-  ];
+  preCheck = ''
+    ${redisServer}/bin/redis-server &
+    REDIS_PID=$!
+  '';
+
+  postCheck = ''
+    kill $REDIS_PID
+  '';
 
   pythonImportsCheck = [ "celery_singleton" ];
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 15a797492dbe..6246e0dc81d0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1817,7 +1817,9 @@ self: super: with self; {
 
   celery-redbeat = callPackage ../development/python-modules/celery-redbeat { };
 
-  celery-singleton = callPackage ../development/python-modules/celery-singleton { };
+  celery-singleton = callPackage ../development/python-modules/celery-singleton {
+    redisServer = pkgs.redis;
+  };
 
   celery-types = callPackage ../development/python-modules/celery-types { };
 
