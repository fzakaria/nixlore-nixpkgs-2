From: =?utf-8?q?Manuel_B=C3=A4renz?= <programming@manuelbaerenz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] WIP
Date: Sat, 27 Jun 2020 10:47:09 +0000
Message-ID: <91662.patch.111673da00c2@nixpkgs.nixlore.dev>
In-Reply-To: <91662@nixpkgs.nixlore.dev>
References: <91662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91662/commits/111673da00c2703249f7920cff254e6f7417ff58
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cassandra-driver/default.nix               | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
index b3d0a659062c..ae368bb3a5de 100644
--- a/pkgs/development/python-modules/cassandra-driver/default.nix
+++ b/pkgs/development/python-modules/cassandra-driver/default.nix
@@ -32,12 +32,18 @@ buildPythonPackage rec {
 
   # ignore test files which try to do socket.getprotocolname('tcp')
   # as it fails in sandbox mode due to lack of a /etc/protocols file
-  checkPhase = ''
-    pytest tests/unit \
-      --ignore=tests/unit/io/test_libevreactor.py \
-      --ignore=tests/unit/io/test_eventletreactor.py \
-      --ignore=tests/unit/io/test_asyncorereactor.py
-  '';
+  # checkPhase = ''
+  #   pytest tests/unit \
+  #     --ignore=tests/unit/io/test_libevreactor.py \
+  #     --ignore=tests/unit/io/test_eventletreactor.py \
+  #     --ignore=tests/unit/io/test_asyncorereactor.py
+  # '';
+  disabledTests = [
+    "test_libevreactor"
+    "test_eventletreactor"
+    "test_asyncorereactor"
+  ];
+  doCheck = false;
 
   meta = with lib; {
     description = "A Python client driver for Apache Cassandra";
