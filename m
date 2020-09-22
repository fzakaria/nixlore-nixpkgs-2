From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib/debug: Switch traceSeqN to use toPretty's recursionLimit argument
Date: Tue, 22 Sep 2020 16:42:17 +0000
Message-ID: <98477.patch.7cf0c988d65d@nixpkgs.nixlore.dev>
In-Reply-To: <98477@nixpkgs.nixlore.dev>
References: <98477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98477/commits/7cf0c988d65dc1c35aa41e9d2c6cc686973e94e7
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/debug.nix | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/lib/debug.nix b/lib/debug.nix
index 2879f72ed2ba..51c04659a4ea 100644
--- a/lib/debug.nix
+++ b/lib/debug.nix
@@ -94,18 +94,7 @@ rec {
        trace: { a = { b = {…}; }; }
        => null
    */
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
+  traceSeqN = depth: x: y: trace (lib.generators.toPretty { recursionLimit = depth; } x) y;
 
   /* A combination of `traceVal` and `traceSeq` that applies a
      provided function to the value to be traced after `deepSeq`ing
