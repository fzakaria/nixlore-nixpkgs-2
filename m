From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/debug: throw functions that have been deprecated since 2018
Date: Thu, 06 Oct 2022 18:11:43 +0000
Message-ID: <194780.patch.cf1847c72cdd@nixpkgs.nixlore.dev>
In-Reply-To: <194780@nixpkgs.nixlore.dev>
References: <194780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194780/commits/cf1847c72cdd4dc4d6f8ef6c7493db39e42bdfa4
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

traceShowVal
traceShowValMarked
attrNamesToStr
showVal
traceXMLVal
traceXMLValMarked
traceCall
traceCall2
traceCall3
traceValIfNot
addErrorContextToAttrs
traceCallXml

they were deprecated in https://github.com/NixOS/nixpkgs/pull/38368
---
 lib/debug.nix                         | 139 +++++++++++---------------
 lib/default.nix                       |  13 ++-
 maintainers/scripts/find-tarballs.nix |   2 +-
 3 files changed, 67 insertions(+), 87 deletions(-)

diff --git a/lib/debug.nix b/lib/debug.nix
index e3ca3352397e..f754837b6ee7 100644
--- a/lib/debug.nix
+++ b/lib/debug.nix
@@ -206,86 +206,63 @@ rec {
 
   # -- DEPRECATED --
 
-  traceShowVal = x: trace (showVal x) x;
-  traceShowValMarked = str: x: trace (str + showVal x) x;
-
-  attrNamesToStr = a:
-    trace ( "Warning: `attrNamesToStr` is deprecated "
-          + "and will be removed in the next release. "
+  traceShowVal = _:
+    throw ( "`traceShowVal` is deprecated "
+          + "and will be removed in release 23.05. "
+          + "Please use `FILL IN`." );
+  traceShowValMarked = _:
+    throw ( "`traceShowValMarked` is deprecated "
+          + "and will be removed in release 23.05. "
+          + "Please use `FILL IN`." );
+
+  attrNamesToStr =  _:
+    throw ( "`attrNamesToStr` is deprecated "
+          + "and will be removed in release 23.05. "
           + "Please use more specific concatenation "
-          + "for your uses (`lib.concat(Map)StringsSep`)." )
-    (concatStringsSep "; " (map (x: "${x}=") (attrNames a)));
-
-  showVal =
-    trace ( "Warning: `showVal` is deprecated "
-          + "and will be removed in the next release, "
-          + "please use `traceSeqN`" )
-    (let
-      modify = v:
-        let pr = f: { __pretty = f; val = v; };
-        in   if isDerivation v then pr
-          (drv: "<δ:${drv.name}:${concatStringsSep ","
-                                 (attrNames drv)}>")
-        else if [] ==   v then pr (const "[]")
-        else if isList  v then pr (l: "[ ${go (head l)}, … ]")
-        else if isAttrs v then pr
-          (a: "{ ${ concatStringsSep ", " (attrNames a)} }")
-        else v;
-      go = x: generators.toPretty
-        { allowPrettyValues = true; }
-        (modify x);
-    in go);
-
-  traceXMLVal = x:
-    trace ( "Warning: `traceXMLVal` is deprecated "
-          + "and will be removed in the next release. "
-          + "Please use `traceValFn builtins.toXML`." )
-    (trace (builtins.toXML x) x);
-  traceXMLValMarked = str: x:
-    trace ( "Warning: `traceXMLValMarked` is deprecated "
-          + "and will be removed in the next release. "
-          + "Please use `traceValFn (x: str + builtins.toXML x)`." )
-    (trace (str + builtins.toXML x) x);
-
-  # trace the arguments passed to function and its result
-  # maybe rewrite these functions in a traceCallXml like style. Then one function is enough
-  traceCall  = n: f: a: let t = n2: x: traceShowValMarked "${n} ${n2}:" x; in t "result" (f (t "arg 1" a));
-  traceCall2 = n: f: a: b: let t = n2: x: traceShowValMarked "${n} ${n2}:" x; in t "result" (f (t "arg 1" a) (t "arg 2" b));
-  traceCall3 = n: f: a: b: c: let t = n2: x: traceShowValMarked "${n} ${n2}:" x; in t "result" (f (t "arg 1" a) (t "arg 2" b) (t "arg 3" c));
-
-  traceValIfNot = c: x:
-    trace ( "Warning: `traceValIfNot` is deprecated "
-          + "and will be removed in the next release. "
-          + "Please use `if/then/else` and `traceValSeq 1`.")
-    (if c x then true else traceSeq (showVal x) false);
-
-
-  addErrorContextToAttrs = attrs:
-    trace ( "Warning: `addErrorContextToAttrs` is deprecated "
-          + "and will be removed in the next release. "
-          + "Please use `builtins.addErrorContext` directly." )
-    (mapAttrs (a: v: addErrorContext "while evaluating ${a}" v) attrs);
-
-  # example: (traceCallXml "myfun" id 3) will output something like
-  # calling myfun arg 1: 3 result: 3
-  # this forces deep evaluation of all arguments and the result!
-  # note: if result doesn't evaluate you'll get no trace at all (FIXME)
-  #       args should be printed in any case
-  traceCallXml = a:
-    trace ( "Warning: `traceCallXml` is deprecated "
-          + "and will be removed in the next release. "
-          + "Please complain if you use the function regularly." )
-    (if !isInt a then
-      traceCallXml 1 "calling ${a}\n"
-    else
-      let nr = a;
-      in (str: expr:
-          if isFunction expr then
-            (arg:
-              traceCallXml (builtins.add 1 nr) "${str}\n arg ${builtins.toString nr} is \n ${builtins.toXML (builtins.seq arg arg)}" (expr arg)
-            )
-          else
-            let r = builtins.seq expr expr;
-            in trace "${str}\n result:\n${builtins.toXML r}" r
-      ));
+          + "for your uses (`lib.concat(Map)StringsSep`)." );
+
+  showVal = _:
+    throw ( "`showVal` is deprecated "
+          + "and will be removed in release 23.05. "
+          + "please use `traceSeqN`" );
+
+  traceXMLVal = _:
+    throw ( "`traceXMLVal` is deprecated "
+          + "and will be removed in release 23.05. "
+          + "Please use `traceValFn builtins.toXML`." );
+  traceXMLValMarked = _:
+    throw ( "`traceXMLValMarked` is deprecated "
+          + "and will be removed in release 23.05. "
+          + "Please use `traceValFn (x: str + builtins.toXML x)`." );
+
+  traceCall  = _:
+    throw ( "`traceCall` is deprecated "
+          + "and will be removed in release 23.05. "
+          + "Please use `FILL IN`." );
+
+  traceCall2 = _:
+    throw ( "`traceCall2` is deprecated "
+          + "and will be removed in release 23.05. "
+          + "Please use `FILL IN`." );
+
+  traceCall3 = _:
+    throw ( "`traceCall3` is deprecated "
+          + "and will be removed in release 23.05. "
+          + "Please use `FILL IN`." );
+
+  traceValIfNot = _:
+    throw ( "`traceValIfNot` is deprecated "
+          + "and will be removed in release 23.05. "
+          + "Please use `if/then/else` and `traceValSeq 1`.");
+
+
+  addErrorContextToAttrs = _:
+    throw ( "`addErrorContextToAttrs` is deprecated "
+          + "and will be removed in release 23.05. "
+          + "Please use `builtins.addErrorContext` directly." );
+
+  traceCallXml = _:
+    throw ( "`traceCallXml` is deprecated "
+          + "and will be removed in release 23.05. "
+          );
 }
diff --git a/lib/default.nix b/lib/default.nix
index 0c0e2d5e1021..f03caf9350f3 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -140,11 +140,14 @@ let
       isOptionType mkOptionType;
     inherit (self.asserts)
       assertMsg assertOneOf;
-    inherit (self.debug) addErrorContextToAttrs traceIf traceVal traceValFn
-      traceXMLVal traceXMLValMarked traceSeq traceSeqN traceValSeq
-      traceValSeqFn traceValSeqN traceValSeqNFn traceFnSeqN traceShowVal
-      traceShowValMarked showVal traceCall traceCall2 traceCall3
-      traceValIfNot runTests testAllTrue traceCallXml attrNamesToStr;
+    inherit (self.debug) traceIf traceVal traceValFn
+      traceSeq traceSeqN traceValSeq
+      traceValSeqFn traceValSeqN traceValSeqNFn traceFnSeqN
+      runTests testAllTrue
+      # Deprecated
+      traceShowVal traceShowValMarked attrNamesToStr showVal traceXMLVal traceXMLValMarked
+      traceCall traceCall2 traceCall3 traceValIfNot addErrorContextToAttrs traceCallXml
+      ;
     inherit (self.misc) maybeEnv defaultMergeArg defaultMerge foldArgs
       maybeAttrNullable maybeAttr ifEnable checkFlag getValue
       checkReqs uniqList uniqListExt condConcat lazyGenericClosure
diff --git a/maintainers/scripts/find-tarballs.nix b/maintainers/scripts/find-tarballs.nix
index 990185bbb3bc..e77d9215bfd4 100644
--- a/maintainers/scripts/find-tarballs.nix
+++ b/maintainers/scripts/find-tarballs.nix
@@ -31,7 +31,7 @@ let
     if !canEval x then []
     else if isDerivation x then optional (canEval x.drvPath) x
     else if isList x then concatLists (map derivationsIn' x)
-    else if isAttrs x then concatLists (mapAttrsToList (n: v: addErrorContext "while finding tarballs in '${n}':" (derivationsIn' v)) x)
+    else if isAttrs x then concatLists (mapAttrsToList (n: v: builtins.addErrorContext "while finding tarballs in '${n}':" (derivationsIn' v)) x)
     else [ ];
 
   keyDrv = drv: if canEval drv.drvPath then { key = drv.drvPath; value = drv; } else { };
