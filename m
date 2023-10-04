From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rq: enable redis tests
Date: Wed, 04 Oct 2023 20:20:28 +0000
Message-ID: <259059.patch.c0fc913a5f38@nixpkgs.nixlore.dev>
In-Reply-To: <259059@nixpkgs.nixlore.dev>
References: <259059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259059/commits/c0fc913a5f383ce1291e4f33d26ea4e2b04415bd
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/rq/default.nix | 29 +++++++++++++++++--
 pkgs/top-level/python-packages.nix            |  4 ++-
 2 files changed, 29 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
index b8e19d46f790..1016a9d02546 100644
--- a/pkgs/development/python-modules/rq/default.nix
+++ b/pkgs/development/python-modules/rq/default.nix
@@ -4,6 +4,10 @@
 , pythonOlder
 , click
 , redis
+, redisServer
+, pytestCheckHook
+, psutil
+, sentry-sdk
 }:
 
 buildPythonPackage rec {
@@ -25,8 +29,27 @@ buildPythonPackage rec {
     redis
   ];
 
-  # Tests require a running Redis rerver
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+    psutil
+    sentry-sdk
+  ];
+
+  pytestFlagsArray = [
+    "tests/test_worker.py"
+  ];
+
+  preCheck = ''
+    ${redisServer}/bin/redis-server &
+    REDIS_PID=$!
+
+    substituteInPlace tests/test_worker.py \
+      --replace "'rqworker'" "'$out/bin/rqworker'"
+  '';
+
+  postCheck = ''
+    kill $REDIS_PID
+  '';
 
   pythonImportsCheck = [
     "rq"
@@ -34,7 +57,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Library for creating background jobs and processing them";
-    homepage = "https://github.com/nvie/rq/";
+    homepage = "https://github.com/rq/rq/";
     changelog = "https://github.com/rq/rq/releases/tag/v${version}";
     license = licenses.bsd2;
     maintainers = with maintainers; [ mrmebelman ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a3e8bb1255b9..d17f940c51ce 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12291,7 +12291,9 @@ self: super: with self; {
 
   rpyc = callPackage ../development/python-modules/rpyc { };
 
-  rq = callPackage ../development/python-modules/rq { };
+  rq = (callPackage ../development/python-modules/rq {
+    redisServer = pkgs.redis;
+  });
 
   rsa = callPackage ../development/python-modules/rsa { };
 
