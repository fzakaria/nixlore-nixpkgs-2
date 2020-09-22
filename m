From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib/tests: Extend toPretty test for recursionLimit
Date: Tue, 22 Sep 2020 16:42:16 +0000
Message-ID: <98477.patch.72c6474a55b5@nixpkgs.nixlore.dev>
In-Reply-To: <98477@nixpkgs.nixlore.dev>
References: <98477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98477/commits/72c6474a55b583de3208edc8e0a388c7a22444ab
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 3a6db53c276d..05fa5fd8be72 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -486,7 +486,7 @@ runTests {
   };
 
   testToPrettyMultiline = {
-    expr = mapAttrs (const (generators.toPretty { })) rec {
+    expr = mapAttrs (const (generators.toPretty { recursionLimit = 3; })) rec {
       list = [ 3 4 [ false ] ];
       attrs = { foo = null; bar.foo = "baz"; };
       newlinestring = "\n";
@@ -499,6 +499,7 @@ runTests {
         hello
         there
         test'';
+      recursive = let x = { inherit x; }; in x;
     };
     expected = rec {
       list = ''
@@ -528,7 +529,14 @@ runTests {
           hello
           there
           test''''';
-
+      recursive = ''
+        {
+          x = {
+            x = {
+              x = { ... };
+            };
+          };
+        }'';
     };
   };
 
