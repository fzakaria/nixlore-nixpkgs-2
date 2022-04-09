From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lib/tests: evaluate value from subflake with callLocklessFlake
Date: Sat, 09 Apr 2022 00:21:37 +0000
Message-ID: <167947.patch.3f128cc0247a@nixpkgs.nixlore.dev>
In-Reply-To: <167947@nixpkgs.nixlore.dev>
References: <167947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167947/commits/3f128cc0247a95cfdcbb34a96c230422706b1715
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/flakes/subflakeTest/flake.nix          | 10 +++++-----
 lib/tests/flakes/subflakeTest/subflake/flake.nix |  2 +-
 lib/tests/misc.nix                               |  4 ++--
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/lib/tests/flakes/subflakeTest/flake.nix b/lib/tests/flakes/subflakeTest/flake.nix
index 3dca262cace6..3a8edd5e8c50 100644
--- a/lib/tests/flakes/subflakeTest/flake.nix
+++ b/lib/tests/flakes/subflakeTest/flake.nix
@@ -1,8 +1,8 @@
 {
-  inputs = {
-    subflake.url = "path:subflake";
-  };
-  outputs = { self, subflake }: {
-    x = subflake;
+  outputs = { self, subflake, callLocklessFlake }: rec {
+    x = (callLocklessFlake {
+      path = subflake;
+      inputs = {};
+    }).subflakeOutput;
   };
 }
diff --git a/lib/tests/flakes/subflakeTest/subflake/flake.nix b/lib/tests/flakes/subflakeTest/subflake/flake.nix
index 9ae32d72ef6f..41566b52090c 100644
--- a/lib/tests/flakes/subflakeTest/subflake/flake.nix
+++ b/lib/tests/flakes/subflakeTest/subflake/flake.nix
@@ -1,5 +1,5 @@
 {
   outputs = { self }: {
-    y = 1;
+    subflakeOutput = 1;
   };
 }
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index e11fe648cc92..dcb56d0c1fc6 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -27,9 +27,9 @@ runTests {
   testCallLocklessFlake = {
     expr = callLocklessFlake {
       path = ./flakes/subflakeTest;
-      inputs = { subflake = ./flakes/subflakeTest/subflake; };
+      inputs = { subflake = ./flakes/subflakeTest/subflake; inherit callLocklessFlake; };
     };
-    expected = { x = ./flakes/subflakeTest/subflake; outPath = ./flakes/subflakeTest; };
+    expected = { x = 1; outPath = ./flakes/subflakeTest; };
   };
 
 # TRIVIAL
