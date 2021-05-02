From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Sun, 02 May 2021 23:33:41 +0000
Message-ID: <119942.c830926270@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-830926270
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated stats after optimization:

```diff
-    "totalBytes": 287925024
+    "totalBytes": 288061888
```

Full stats

```diff
--- master.stats        2021-05-03 01:06:09.010757018 +0200
+++ overridable-positional-removedAttrs-extends-specialized.stats       2021-05-03 01:26:35.772202431 +0200
@@ -5,29 +5,29 @@
 /nix/store/ajsbx332p1rylbysvas25p6wasy86g4z-cassandra-3.11.10.drv
 /nix/store/n7y0pnm6kkdvx48p92dadl6f613zxzqg-rabbitmq-server-3.8.9.drv
 {
-  "cpuTime": 1.67284,
+  "cpuTime": 1.71675,  # noisy; ignore. Will post new benchmark.
   "envs": {
-    "number": 565107,
-    "elements": 1036066,
-    "bytes": 17330240
+    "number": 581776,
+    "elements": 1052930,
+    "bytes": 17731856
   },
   "list": {
-    "elements": 364943,
-    "bytes": 2919544,
+    "elements": 320901,
+    "bytes": 2567208,
     "concats": 53359
   },
   "values": {
-    "number": 2043552,
-    "bytes": 49045248
+    "number": 2041929,
+    "bytes": 49006296
   },
   "symbols": {
-    "number": 92751,
-    "bytes": 2812685
+    "number": 92757,
+    "bytes": 2812770
   },
   "sets": {
-    "number": 189351,
-    "bytes": 175026936,
-    "elements": 7229672
+    "number": 189356,
+    "bytes": 175032496,
+    "elements": 7229902
   },
   "sizes": {
     "Env": 16,
@@ -35,15 +35,15 @@
     "Bindings": 8,
     "Attr": 24
   },
-  "nrOpUpdates": 105296,
-  "nrOpUpdateValuesCopied": 6123991,
-  "nrThunks": 1545207,
-  "nrAvoided": 963446,
-  "nrLookups": 596064,
-  "nrPrimOpCalls": 382588,
-  "nrFunctionCalls": 501801,
+  "nrOpUpdates": 105298,
+  "nrOpUpdateValuesCopied": 6124018,
+  "nrThunks": 1543582,
+  "nrAvoided": 942353,
+  "nrLookups": 600523,
+  "nrPrimOpCalls": 387046,
+  "nrFunctionCalls": 516493,
   "gc": {
     "heapSize": 402915328,
-    "totalBytes": 287925024
+    "totalBytes": 288061888
   }
 }
```
