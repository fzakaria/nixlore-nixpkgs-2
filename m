From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: remove bash array compatibility hack
Date: Sat, 27 Nov 2021 22:54:36 +0000
Message-ID: <147629.patch.d961770c2f3e@nixpkgs.nixlore.dev>
In-Reply-To: <147629@nixpkgs.nixlore.dev>
References: <147629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147629/commits/d961770c2f3ee5bbb743a608f2db2ef51d73dfc0
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 2951813c0f71..ecaa304e7987 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -31,7 +31,7 @@ runHook() {
     local hook
     # Hack around old bash being bad and thinking empty arrays are
     # undefined.
-    for hook in "_callImplicitHook 0 $hookName" ${!hooksSlice+"${!hooksSlice}"}; do
+    for hook in "_callImplicitHook 0 $hookName" ${!hooksSlice}; do
         _eval "$hook" "$@"
     done
 
@@ -48,7 +48,7 @@ runOneHook() {
 
     local hook ret=1
     # Hack around old bash like above
-    for hook in "_callImplicitHook 1 $hookName" ${!hooksSlice+"${!hooksSlice}"}; do
+    for hook in "_callImplicitHook 1 $hookName" ${!hooksSlice}; do
         if _eval "$hook" "$@"; then
             ret=0
             break
@@ -547,7 +547,7 @@ _activatePkgs() {
             (( hostOffset <= targetOffset )) || continue
             local pkgsRef="${pkgsVar}[$targetOffset - $hostOffset]"
             local pkgsSlice="${!pkgsRef}[@]"
-            for pkg in ${!pkgsSlice+"${!pkgsSlice}"}; do
+            for pkg in ${!pkgsSlice}; do
                 activatePackage "$pkg" "$hostOffset" "$targetOffset"
             done
         done
@@ -601,7 +601,7 @@ _addToEnv() {
             else
                 local pkgsRef="${pkgsVar}[$depTargetOffset - $depHostOffset]"
                 local pkgsSlice="${!pkgsRef}[@]"
-                for pkg in ${!pkgsSlice+"${!pkgsSlice}"}; do
+                for pkg in ${!pkgsSlice}; do
                     runHook "${!hookRef}" "$pkg"
                 done
             fi
