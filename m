From: =?utf-8?q?Manuel_B=C3=A4renz?= <programming@manuelbaerenz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] wip
Date: Sat, 27 Jun 2020 10:47:10 +0000
Message-ID: <91662.patch.a4bb9bbe55dc@nixpkgs.nixlore.dev>
In-Reply-To: <91662@nixpkgs.nixlore.dev>
References: <91662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91662/commits/a4bb9bbe55dc3a1d68aa264219d02ea10389d726
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cassandra-driver/default.nix | 17 ++++++++++-------
 pkgs/top-level/python-packages.nix              |  2 ++
 2 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
index ae368bb3a5de..9124915a6f92 100644
--- a/pkgs/development/python-modules/cassandra-driver/default.nix
+++ b/pkgs/development/python-modules/cassandra-driver/default.nix
@@ -12,6 +12,9 @@
 , scales
 , six
 , sure
+, gremlinpython
+, gevent
+, twisted
 }:
 
 buildPythonPackage rec {
@@ -28,7 +31,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ six geomet ]
     ++ lib.optionals (pythonOlder "3.4") [ futures ];
 
-  checkInputs = [ eventlet mock nose pytest pytz pyyaml sure ];
+  checkInputs = [ eventlet mock nose pytest pytz pyyaml sure scales gremlinpython gevent twisted ];
 
   # ignore test files which try to do socket.getprotocolname('tcp')
   # as it fails in sandbox mode due to lack of a /etc/protocols file
@@ -38,12 +41,12 @@ buildPythonPackage rec {
   #     --ignore=tests/unit/io/test_eventletreactor.py \
   #     --ignore=tests/unit/io/test_asyncorereactor.py
   # '';
-  disabledTests = [
-    "test_libevreactor"
-    "test_eventletreactor"
-    "test_asyncorereactor"
-  ];
-  doCheck = false;
+  # disabledTests = [
+  #   "test_libevreactor"
+  #   "test_eventletreactor"
+  #   "test_asyncorereactor"
+  # ];
+  # doCheck = false;
 
   meta = with lib; {
     description = "A Python client driver for Apache Cassandra";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 11d3c8ef7571..43d909e80cb4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2520,6 +2520,8 @@ in {
 
   grequests = callPackage ../development/python-modules/grequests { };
 
+  gremlinpython = callPackage ../development/python-modules/gremlinpython { };
+
   grib-api = disabledIf (!isPy27) (toPythonModule (pkgs.grib-api.override {
     enablePython = true;
     pythonPackages = self;
