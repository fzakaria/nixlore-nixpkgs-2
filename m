From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scons.setupHook: enable parallel builds by default
Date: Sun, 30 Oct 2022 19:13:02 +0000
Message-ID: <198704.patch.fa332d02dce1@nixpkgs.nixlore.dev>
In-Reply-To: <198704@nixpkgs.nixlore.dev>
References: <198704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198704/commits/fa332d02dce1429a42d1823fe5260128bdbf9232
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scons is designed to support parallel builds, so we should enable these by default.
This matches the behavior we have for other build tools which support parallel builds well.
Parallel builds can still be disabled by setting enableParallelBuilding=false.
---
 pkgs/by-name/sc/scons/setup-hook.sh | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/sc/scons/setup-hook.sh b/pkgs/by-name/sc/scons/setup-hook.sh
index 3cdb7da42453..996a8281eeb6 100644
--- a/pkgs/by-name/sc/scons/setup-hook.sh
+++ b/pkgs/by-name/sc/scons/setup-hook.sh
@@ -1,5 +1,16 @@
 # shellcheck shell=bash disable=SC2206
 
+sconsConfigurePhase() {
+    runHook preConfigure
+
+    if ! [[ -v enableParallelBuilding ]]; then
+        enableParallelBuilding=1
+        echo "scons/setup-hook: enabled parallel building"
+    fi
+
+    runHook postConfigure
+}
+
 sconsBuildPhase() {
     runHook preBuild
 
@@ -70,6 +81,10 @@ sconsCheckPhase() {
     runHook postCheck
 }
 
+if [ -z "${dontUseSconsConfigure-}" ] && [ -z "${configurePhase-}" ]; then
+    configurePhase=sconsConfigurePhase
+fi
+
 if [ -z "${dontUseSconsBuild-}" ] && [ -z "${buildPhase-}" ]; then
     buildPhase=sconsBuildPhase
 fi
