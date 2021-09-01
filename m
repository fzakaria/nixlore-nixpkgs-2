From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wafHook does not correctly honor NIX_BUILD_CORES
Date: Wed, 01 Sep 2021 11:05:36 +0000
Message-ID: <136368.c910175545@nixpkgs.nixlore.dev>
In-Reply-To: <136368@nixpkgs.nixlore.dev>
References: <136368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136368#issuecomment-910175545
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggestion for a patch. Always sets a `-j <NUM>` flag, either `1` if parallel building is disabled or `NIX_BUILD_CORES` otherwise.
```patch
diff --git a/pkgs/development/tools/build-managers/wafHook/setup-hook.sh b/pkgs/development/tools/build-managers/wafHook/setup-hook.sh
index 439350c3abc..8d39e47a12d 100644
--- a/pkgs/development/tools/build-managers/wafHook/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/wafHook/setup-hook.sh
@@ -34,8 +34,12 @@ wafBuildPhase () {
     # set to empty if unset
     : ${wafFlags=}
 
+    local ncores=${enableParallelBuilding:+${NIX_BUILD_CORES}}
+    if [ -z "${ncores}" ]; then
+        ncores=1
+    fi
     local flagsArray=(
-      ${enableParallelBuilding:+-j ${NIX_BUILD_CORES}}
+      -j ${ncores}
       $wafFlags ${wafFlagsArray[@]}
       $buildFlags ${buildFlagsArray[@]}
       ${buildTargets:-build}
```
