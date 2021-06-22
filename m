From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/38] setup.sh: remove bash empty array old hack
Date: Tue, 22 Jun 2021 01:33:15 +0000
Message-ID: <127736.patch.d685a680e74a@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736/commits/d685a680e74a65354d0700410877bfb350b2dca6
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 973ac7fae247..aa102149b85d 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -558,12 +558,12 @@ _addToEnv() {
                 #
                 # TODO(@Ericson2314): Don't special-case native compilation
                 for pkg in \
-                    ${pkgsBuildBuild+"${pkgsBuildBuild[@]}"} \
-                    ${pkgsBuildHost+"${pkgsBuildHost[@]}"} \
-                    ${pkgsBuildTarget+"${pkgsBuildTarget[@]}"} \
-                    ${pkgsHostHost+"${pkgsHostHost[@]}"} \
-                    ${pkgsHostTarget+"${pkgsHostTarget[@]}"} \
-                    ${pkgsTargetTarget+"${pkgsTargetTarget[@]}"}
+                    "${pkgsBuildBuild[@]}" \
+                    "${pkgsBuildHost[@]}" \
+                    "${pkgsBuildTarget[@]}" \
+                    "${pkgsHostHost[@]}" \
+                    "${pkgsHostTarget[@]}" \
+                    "${pkgsTargetTarget[@]}"
                 do
                     if [[ "$visitedPkgs" = *"$pkg"* ]]; then
                         continue
@@ -1008,7 +1008,7 @@ configurePhase() {
         IFS=" " read -r -a configureFlagsTemp <<< "$configureFlags"
         local -a flagsArray=(
             "${configureFlagsTemp[@]}"
-            ${configureFlagsArray+"${configureFlagsArray[@]}"}
+            "${configureFlagsArray[@]}"
         )
         echoCmd 'configure flags' "${flagsArray[@]}"
         # shellcheck disable=SC2086
@@ -1039,9 +1039,9 @@ buildPhase() {
             ${enableParallelBuilding:+-j${NIX_BUILD_CORES} -l${NIX_BUILD_CORES}}
             SHELL="$SHELL"
             "${makeFlagsTemp[@]}"
-            ${makeFlagsArray+"${makeFlagsArray[@]}"}
+            "${makeFlagsArray[@]}"
             "${buildFlagsTemp[@]}"
-            ${buildFlagsArray+"${buildFlagsArray[@]}"}
+            "${buildFlagsArray[@]}"
         )
 
         echoCmd 'build flags' "${flagsArray[@]}"
@@ -1081,9 +1081,9 @@ checkPhase() {
             ${enableParallelChecking:+-j${NIX_BUILD_CORES} -l${NIX_BUILD_CORES}}
             SHELL="$SHELL"
             "${makeFlagsTemp[@]}"
-            ${makeFlagsArray+"${makeFlagsArray[@]}"}
+            "${makeFlagsArray[@]}"
             "${checkFlagsTemp[@]}"
-            ${checkFlagsArray+"${checkFlagsArray[@]}"}
+            "${checkFlagsArray[@]}"
             "${checkTargetTemp[@]}"
         )
 
@@ -1111,9 +1111,9 @@ installPhase() {
     local -a flagsArray=(
         SHELL="$SHELL"
         "${makeFlagsTemp[@]}"
-        ${makeFlagsArray+"${makeFlagsArray[@]}"}
+        "${makeFlagsArray[@]}"
         "${installFlagsTemp[@]}"
-        ${installFlagsArray+"${installFlagsArray[@]}"}
+        "${installFlagsArray[@]}"
         "${installTargetsTemp[@]}"
     )
 
@@ -1227,9 +1227,9 @@ installCheckPhase() {
             ${enableParallelChecking:+-j${NIX_BUILD_CORES} -l${NIX_BUILD_CORES}}
             SHELL="$SHELL"
             "${makeFlagsTemp[@]}"
-            ${makeFlagsArray+"${makeFlagsArray[@]}"}
+            "${makeFlagsArray[@]}"
             "${installCheckFlagsTemp[@]}"
-            ${installCheckFlagsArray+"${installCheckFlagsArray[@]}"}
+            "${installCheckFlagsArray[@]}"
             "${installCheckTargetTemp[@]}"
         )
 
