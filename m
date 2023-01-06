From: "David Houston" <houstdav000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lib/attrsets: Fix genAttrs tests
Date: Fri, 06 Jan 2023 20:51:03 +0000
Message-ID: <209376.patch.a7efc997c9af@nixpkgs.nixlore.dev>
In-Reply-To: <209376@nixpkgs.nixlore.dev>
References: <209376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209376/commits/a7efc997c9af2d885c84fed253d77ae643eccc5e
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change names and orderings such that tests should now pass.
---
 lib/tests/misc.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 83c59623016b..b387a5136c21 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -514,8 +514,24 @@ runTests {
     };
   };
 
-  testGenAttrs' = {
-    expr = genAttrs' (v: nameValuePair "key-${v}" "val-${v}") [ "foo" "bar" ];
+  testGenAttrs = {
+    expr = genAttrs [ "foo" "bar" ] (v: "val-${v}");
+    expected = {
+      foo = "val-foo";
+      bar = "val-bar";
+    };
+  };
+
+  testMapListToAttrs = {
+    expr = mapListToAttrs (v: "val-${v}") [ "foo" "bar" ];
+    expected = {
+      foo = "val-foo";
+      bar = "val-bar";
+    };
+  };
+
+  testMapListToAttrs' = {
+    expr = mapListToAttrs' (v: nameValuePair "key-${v}" "val-${v}") [ "foo" "bar" ];
     expected = {
       key-foo = "val-foo";
       key-bar = "val-bar";
