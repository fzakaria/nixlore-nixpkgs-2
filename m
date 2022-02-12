From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ipython: disable clipboard test on darwin
Date: Sat, 12 Feb 2022 13:55:16 +0000
Message-ID: <159516.c1037232552@nixpkgs.nixlore.dev>
In-Reply-To: <159516@nixpkgs.nixlore.dev>
References: <159516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159516#issuecomment-1037232552
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wondering if the solution is as simple as

```patch
diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
index 0f708f88829..26aa614426e 100644
--- a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
@@ -33,12 +33,12 @@ function pytestCheckPhase() {
 
     # Compose arguments
     args=" -m pytest"
-    if [ -n "$disabledTests" ]; then
+    if [ "${#disabledTests[@]}" -gt 0 ]; then
         disabledTestsString=$(_pytestComputeDisabledTestsString "${disabledTests[@]}")
       args+=" -k \""$disabledTestsString"\""
     fi
 
-    if [ -n "${disabledTestPaths-}" ]; then
+    if [ "${#disabledTestPaths[@]}" -gt 0 ]; then
         eval "disabledTestPaths=($disabledTestPaths)"
     fi
 
```

Edit: nope, isn't.
