From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/tests: add tests for `lib.trivial.mapNullable`
Date: Tue, 18 Jul 2023 21:30:51 +0000
Message-ID: <244222.patch.8843cd607d68@nixpkgs.nixlore.dev>
In-Reply-To: <244222@nixpkgs.nixlore.dev>
References: <244222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244222/commits/8843cd607d68c61c912f784702ea2928108f425e
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index ce980436c1bc..99c26d9d60cc 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -146,6 +146,16 @@ runTests {
     expected = { x = false; };
   };
 
+  testMapNullableNull = {
+    expr = mapNullable (x: x + 1) null;
+    expected = null;
+  };
+
+  testMapNullableValue = {
+    expr = mapNullable (x: x + 1) 22;
+    expected = 23;
+  };
+
 # STRINGS
 
   testConcatMapStrings = {
