From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: refactor package builder in separate expression
Date: Mon, 07 Aug 2023 17:09:59 +0000
Message-ID: <247550.rc1286171502@nixpkgs.nixlore.dev>
In-Reply-To: <247550.rc1285247735@nixpkgs.nixlore.dev>
References: <247550@nixpkgs.nixlore.dev> <247550.rc1285247735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247550#discussion_r1286171502
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
> @@ -0,0 +1,144 @@
> [...]
> +  # mirrors
> +, texliveMirrors
> +}:
> +
> +pname:
> +
> +{ revision
> +, version ? toString revision

This doesn't really affect the eval performance that much. When instantiating `texlive.combined.scheme-full` with NIX_SHOW_STATS=1, the counters are slightly lower for the string version but cpuTime really is a tossup.
```patch
--- rev-int	2023-08-07 19:04:15.787714194 +0200
+++ rev-string	2023-08-07 19:03:36.381784589 +0200
@@ -1,6 +1,6 @@
 warning: you did not specify '--add-root'; the result might be removed by the garbage collector
 {
-  "cpuTime": 1.6834319829940796,
+  "cpuTime": 1.6877000331878662,
   "envs": {
     "bytes": 102700800,
     "elements": 5518694,
@@ -8,20 +8,20 @@
   },
   "gc": {
     "heapSize": 402976768,
-    "totalBytes": 556993968
+    "totalBytes": 556585280
   },
   "list": {
     "bytes": 12032672,
     "concats": 213548,
     "elements": 1504084
   },
-  "nrAvoided": 4542424,
+  "nrAvoided": 4520078,
   "nrFunctionCalls": 3402597,
   "nrLookups": 2688855,
   "nrOpUpdateValuesCopied": 8227231,
   "nrOpUpdates": 509776,
-  "nrPrimOpCalls": 1786462,
-  "nrThunks": 5364736,
+  "nrPrimOpCalls": 1763192,
+  "nrThunks": 5363812,
   "sets": {
     "bytes": 184097232,
     "elements": 10708881,
@@ -38,7 +38,7 @@
     "number": 50927
   },
   "values": {
-    "bytes": 144933528,
-    "number": 6038897
+    "bytes": 144911352,
+    "number": 6037973
   }
 }
 ```
