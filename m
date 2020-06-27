From: =?utf-8?q?Manuel_B=C3=A4renz?= <programming@manuelbaerenz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] WIP
Date: Sat, 27 Jun 2020 10:47:12 +0000
Message-ID: <91662.patch.fa285593af21@nixpkgs.nixlore.dev>
In-Reply-To: <91662@nixpkgs.nixlore.dev>
References: <91662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91662/commits/fa285593af21b1887b06db22cce1a4ee5d6a947e
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cassandra-driver/default.nix              | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
index 9124915a6f92..3af9630c65ef 100644
--- a/pkgs/development/python-modules/cassandra-driver/default.nix
+++ b/pkgs/development/python-modules/cassandra-driver/default.nix
@@ -38,15 +38,22 @@ buildPythonPackage rec {
   # checkPhase = ''
   #   pytest tests/unit \
   #     --ignore=tests/unit/io/test_libevreactor.py \
-  #     --ignore=tests/unit/io/test_eventletreactor.py \
+      # --ignore=tests/unit/io/test_eventletreactor.py \
   #     --ignore=tests/unit/io/test_asyncorereactor.py
   # '';
-  # disabledTests = [
-  #   "test_libevreactor"
-  #   "test_eventletreactor"
-  #   "test_asyncorereactor"
-  # ];
-  # doCheck = false;
+  disabledTests = [
+    "test_libevreactor"
+    "test_eventletreactor"
+    "test_asyncorereactor"
+  ];
+  # Disabling them via disabledTests won't work because already building them seems to fail
+  pytestFlagsArray = [
+    "--ignore=tests/unit/io/test_libevreactor.py"
+    "--ignore=tests/unit/io/test_eventletreactor.py"
+    "--ignore=tests/unit/io/test_asyncorereactor.py"
+  ];
+  # TODO Maybe the flags were added much earlier back when there were only three tests in io
+  doCheck = false;
 
   meta = with lib; {
     description = "A Python client driver for Apache Cassandra";
