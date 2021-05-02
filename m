From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Sun, 02 May 2021 21:55:58 +0000
Message-ID: <119942.c830904795@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-830904795
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the docs. It now includes this example which I think is particularly nice:

```
    passthru.appendPackages = packages':
      self.overrideAttrs (newSelf: super: {
        packages = super.packages ++ packages';
      });
```


> Also, I would check out the saga of #27319 PR, which had similar goals long before, but ended up being reverted for perf reasons (IIRC).

This is quite different and I've checked performance with `bench` aka `criterion` on an idle machine.

```
bench -L 1800 'nix-instantiate -A hello -A pandoc -A cassandra -A rabbitmq-server'
```

master:

```
benchmarking nix-instantiate -A hello -A pandoc -A cassandra -A rabbitmq-server
time                 2.206 s    (2.205 s .. 2.207 s)
                     1.000 R²   (1.000 R² .. 1.000 R²)
mean                 2.205 s    (2.204 s .. 2.206 s)
std dev              2.875 ms   (1.878 ms .. 4.684 ms)
```

overridable:

```
benchmarking nix-instantiate -A hello -A pandoc -A cassandra -A rabbitmq-server
time                 2.216 s    (2.215 s .. 2.217 s)
                     1.000 R²   (1.000 R² .. 1.000 R²)
mean                 2.216 s    (2.215 s .. 2.216 s)
std dev              1.822 ms   (1.462 ms .. 2.350 ms)
```

So the slowdown is only 0.45%, which seems like a fair price to pay for correctness.

Memory usage has increased slightly as well.

```diff
--- master.stats        2021-05-02 23:46:59.409895694 +0200
+++ overridable.stats   2021-05-02 23:47:12.699873034 +0200
@@ -1,27 +1,27 @@
 {
-  "cpuTime": 1.72167,
+  "cpuTime": 1.70415, # noisy; ignore; see proper stats above
   "envs": {
-    "number": 565107,
-    "elements": 1036066,
-    "bytes": 17330240
+    "number": 587547,
+    "elements": 1063062,
+    "bytes": 17905248
   },
   "list": {
-    "elements": 364943,
-    "bytes": 2919544,
+    "elements": 373857,
+    "bytes": 2990856,
     "concats": 53359
   },
   "values": {
-    "number": 2043552,
-    "bytes": 49045248
+    "number": 2058343,
+    "bytes": 49400232
   },
   "symbols": {
-    "number": 92751,
-    "bytes": 2812685
+    "number": 92755,
+    "bytes": 2812733
   },
   "sets": {
-    "number": 189351,
-    "bytes": 175026936,
-    "elements": 7229672
+    "number": 198270,
+    "bytes": 177275760,
+    "elements": 7320400
   },
   "sizes": {
     "Env": 16,
@@ -29,15 +29,15 @@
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
+  "nrOpUpdates": 109755,
+  "nrOpUpdateValuesCopied": 6205698,
+  "nrThunks": 1559996,
+  "nrAvoided": 989027,
+  "nrLookups": 601181,
+  "nrPrimOpCalls": 387046,
+  "nrFunctionCalls": 517808,
   "gc": {
     "heapSize": 402915328,
-    "totalBytes": 287925024
+    "totalBytes": 292058624
   }
 }
```
