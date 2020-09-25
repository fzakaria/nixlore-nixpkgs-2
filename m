From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lib/debug: Switch traceSeqN to new toPretty features
Date: Fri, 25 Sep 2020 14:31:55 +0000
Message-ID: <98761.patch.580ca0013723@nixpkgs.nixlore.dev>
In-Reply-To: <98761@nixpkgs.nixlore.dev>
References: <98761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98761/commits/580ca00137239772d4ece04dbd9b9db6b6bc3a47
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/debug.nix | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/lib/debug.nix b/lib/debug.nix
index 2879f72ed2ba..6626126fec6c 100644
--- a/lib/debug.nix
+++ b/lib/debug.nix
@@ -93,19 +93,12 @@ rec {
        traceSeqN 2 { a.b.c = 3; } null
        trace: { a = { b = {…}; }; }
        => null
-   */
-  traceSeqN = depth: x: y: with lib;
-    let snip = v: if      isList  v then noQuotes "[…]" v
-                  else if isAttrs v then noQuotes "{…}" v
-                  else v;
-        noQuotes = str: v: { __pretty = const str; val = v; };
-        modify = n: fn: v: if (n == 0) then fn v
-                      else if isList  v then map (modify (n - 1) fn) v
-                      else if isAttrs v then mapAttrs
-                        (const (modify (n - 1) fn)) v
-                      else v;
-    in trace (generators.toPretty { allowPrettyValues = true; }
-               (modify depth snip x)) y;
+  */
+  traceSeqN = depth: x: y: lib.generators.toPretty {
+    nextState = builtins.trace;
+    initialState = y;
+    recursionLimit = depth;
+  } x;
 
   /* A combination of `traceVal` and `traceSeq` that applies a
      provided function to the value to be traced after `deepSeq`ing
