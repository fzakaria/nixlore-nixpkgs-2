From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lib/tests: add test for callLocklessFlake
Date: Sat, 09 Apr 2022 00:21:35 +0000
Message-ID: <167947.patch.cc052779fba0@nixpkgs.nixlore.dev>
In-Reply-To: <167947@nixpkgs.nixlore.dev>
References: <167947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167947/commits/cc052779fba0d9f0efa5980f42661798598b2ed1
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index fcccf89cc888..9ca1d7ca50c7 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -22,6 +22,15 @@ in
 
 runTests {
 
+# FLAKES
+
+  testCallLocklessFlake = {
+    expr = callLocklessFlake {
+      path = ./..;
+      inputs = {};
+    };
+    expected = { lib = import ./..; outPath = ./..; };
+  };
 
 # TRIVIAL
 
