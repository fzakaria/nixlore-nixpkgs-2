From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lib/tests: use subflake to test callLocklessFlake
Date: Sat, 09 Apr 2022 00:21:36 +0000
Message-ID: <167947.patch.ec59145c3b8d@nixpkgs.nixlore.dev>
In-Reply-To: <167947@nixpkgs.nixlore.dev>
References: <167947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167947/commits/ec59145c3b8d69bf1e270fdcfa651348880ad8e4
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/flakes/subflakeTest/flake.nix          | 8 ++++++++
 lib/tests/flakes/subflakeTest/subflake/flake.nix | 5 +++++
 lib/tests/misc.nix                               | 6 +++---
 3 files changed, 16 insertions(+), 3 deletions(-)
 create mode 100644 lib/tests/flakes/subflakeTest/flake.nix
 create mode 100644 lib/tests/flakes/subflakeTest/subflake/flake.nix

diff --git a/lib/tests/flakes/subflakeTest/flake.nix b/lib/tests/flakes/subflakeTest/flake.nix
new file mode 100644
index 000000000000..3dca262cace6
--- /dev/null
+++ b/lib/tests/flakes/subflakeTest/flake.nix
@@ -0,0 +1,8 @@
+{
+  inputs = {
+    subflake.url = "path:subflake";
+  };
+  outputs = { self, subflake }: {
+    x = subflake;
+  };
+}
diff --git a/lib/tests/flakes/subflakeTest/subflake/flake.nix b/lib/tests/flakes/subflakeTest/subflake/flake.nix
new file mode 100644
index 000000000000..9ae32d72ef6f
--- /dev/null
+++ b/lib/tests/flakes/subflakeTest/subflake/flake.nix
@@ -0,0 +1,5 @@
+{
+  outputs = { self }: {
+    y = 1;
+  };
+}
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 9ca1d7ca50c7..e11fe648cc92 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -26,10 +26,10 @@ runTests {
 
   testCallLocklessFlake = {
     expr = callLocklessFlake {
-      path = ./..;
-      inputs = {};
+      path = ./flakes/subflakeTest;
+      inputs = { subflake = ./flakes/subflakeTest/subflake; };
     };
-    expected = { lib = import ./..; outPath = ./..; };
+    expected = { x = ./flakes/subflakeTest/subflake; outPath = ./flakes/subflakeTest; };
   };
 
 # TRIVIAL
