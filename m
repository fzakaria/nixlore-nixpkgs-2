From: =?utf-8?q?Manuel_B=C3=A4renz?= <programming@manuelbaerenz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] WIP
Date: Sat, 27 Jun 2020 10:47:13 +0000
Message-ID: <91662.patch.85da3a25d95f@nixpkgs.nixlore.dev>
In-Reply-To: <91662@nixpkgs.nixlore.dev>
References: <91662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91662/commits/85da3a25d95ffae1834114bdc1f64db505ea5f5c
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cassandra-driver/default.nix               | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
index 3af9630c65ef..c64be97d6f38 100644
--- a/pkgs/development/python-modules/cassandra-driver/default.nix
+++ b/pkgs/development/python-modules/cassandra-driver/default.nix
@@ -41,19 +41,23 @@ buildPythonPackage rec {
       # --ignore=tests/unit/io/test_eventletreactor.py \
   #     --ignore=tests/unit/io/test_asyncorereactor.py
   # '';
-  disabledTests = [
-    "test_libevreactor"
-    "test_eventletreactor"
-    "test_asyncorereactor"
-  ];
-  # Disabling them via disabledTests won't work because already building them seems to fail
+  # disabledTests = [
+  #   "test_libevreactor"
+  #   "test_eventletreactor"
+  #   "test_asyncorereactor"
+  #   "test_asyncioreactor"
+  #   "test_twistedreactor"
+  # ];
+  # Disabling them via disabledTests won't work because already building them seems to fail?
   pytestFlagsArray = [
     "--ignore=tests/unit/io/test_libevreactor.py"
     "--ignore=tests/unit/io/test_eventletreactor.py"
     "--ignore=tests/unit/io/test_asyncorereactor.py"
+    "--ignore=tests/unit/io/test_asyncioreactor.py"
+    "--ignore=tests/unit/io/test_twistedreactor.py"
   ];
   # TODO Maybe the flags were added much earlier back when there were only three tests in io
-  doCheck = false;
+  # doCheck = false;
 
   meta = with lib; {
     description = "A Python client driver for Apache Cassandra";
