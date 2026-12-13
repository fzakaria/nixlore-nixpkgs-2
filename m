From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle: pass every element of gradle task lists
Date: Sun, 13 Dec 2026 22:17:50 +0000
Message-ID: <602076.patch.6f78e5ca2a55@nixpkgs.nixlore.dev>
In-Reply-To: <602076@nixpkgs.nixlore.dev>
References: <602076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602076/commits/6f78e5ca2a55da04533795c7496584d2fd4c5f04
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../tools/build-managers/gradle/setup-hook.sh        | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/setup-hook.sh b/pkgs/development/tools/build-managers/gradle/setup-hook.sh
index 73aa2a1f190a..6dcae5f0933a 100644
--- a/pkgs/development/tools/build-managers/gradle/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/gradle/setup-hook.sh
@@ -37,7 +37,9 @@ gradle() {
 gradleBuildPhase() {
     runHook preBuild
 
-    gradle ${enableParallelBuilding:+--parallel} ${gradleBuildTask:-assemble}
+    local -a tasks=()
+    concatTo tasks gradleBuildTask=assemble
+    gradle ${enableParallelBuilding:+--parallel} "${tasks[@]}"
 
     runHook postBuild
 }
@@ -45,7 +47,9 @@ gradleBuildPhase() {
 gradleCheckPhase() {
     runHook preCheck
 
-    gradle ${enableParallelChecking:+--parallel} ${gradleCheckTask:-test}
+    local -a tasks=()
+    concatTo tasks gradleCheckTask=test
+    gradle ${enableParallelChecking:+--parallel} "${tasks[@]}"
 
     runHook postCheck
 }
@@ -54,7 +58,9 @@ gradleUpdateScript() {
     runHook preBuild
     runHook preGradleUpdate
 
-    gradle ${enableParallelUpdating:+--parallel} ${gradleUpdateTask:-nixDownloadDeps}
+    local -a tasks=()
+    concatTo tasks gradleUpdateTask=nixDownloadDeps
+    gradle ${enableParallelUpdating:+--parallel} "${tasks[@]}"
 
     runHook postGradleUpdate
 }
