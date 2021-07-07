From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] shellcheck disable=SC2154
Date: Wed, 07 Jul 2021 06:49:22 +0000
Message-ID: <129506.patch.422579f718ba@nixpkgs.nixlore.dev>
In-Reply-To: <129506@nixpkgs.nixlore.dev>
References: <129506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129506/commits/422579f718bae4ca3fb708116ce76c8d3499eaa3
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/koalaman/shellcheck/wiki/SC2154
---
 pkgs/stdenv/generic/setup.sh | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 06bdaeaab2ba..730a043b9597 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -141,6 +141,7 @@ exitHandler() {
         # normally.  Otherwise, return the original exit code.
         if [ -n "${succeedOnFailure:-}" ]; then
             echo "build failed with exit code $exitCode (ignored)"
+            # shellcheck disable=SC2154
             mkdir -p "$out/nix-support"
             printf "%s" "$exitCode" > "$out/nix-support/failed"
             exit 0
@@ -245,6 +246,7 @@ shopt -s nullglob
 # Set up the initial path.
 PATH=
 HOST_PATH=
+# shellcheck disable=SC2154
 for i in $initialPath; do
     if [ "$i" = / ]; then i=; fi
     addToSearchPath PATH "$i/bin"
@@ -1031,6 +1033,7 @@ buildPhase() {
     else
         foundMakefile=1
         IFS=" " read -r -a makeFlagsTemp <<< "$makeFlags"
+        # shellcheck disable=SC2154
         IFS=" " read -r -a buildFlagsTemp <<< "$buildFlags"
         local -a flagsArray=(
             ${enableParallelBuilding:+-j${NIX_BUILD_CORES} -l${NIX_BUILD_CORES}}
@@ -1101,7 +1104,9 @@ installPhase() {
         mkdir -p "$prefix"
     fi
     IFS=" " read -r -a makeFlagsTemp <<< "$makeFlags"
+    # shellcheck disable=SC2154
     IFS=" " read -r -a installFlagsTemp <<< "$installFlags"
+    # shellcheck disable=SC2154
     IFS=" " read -r -a installTargetsTemp <<< "${installTargets:-install}"
     local -a flagsArray=(
         SHELL="$SHELL"
@@ -1164,6 +1169,7 @@ fixupPhase() {
 
         [[ "${!propagatedInputsSlice}" ]] || continue
 
+        # shellcheck disable=SC2154
         mkdir -p "${!outputDev}/nix-support"
         # shellcheck disable=SC2086
         printWords ${!propagatedInputsSlice} > "${!outputDev}/nix-support/$propagatedInputsFile"
@@ -1191,6 +1197,7 @@ fixupPhase() {
     # Propagate user-env packages into the output with binaries, TODO?
 
     if [ -n "${propagatedUserEnvPkgs:-}" ]; then
+        # shellcheck disable=SC2154
         mkdir -p "${!outputBin}/nix-support"
         # shellcheck disable=SC2086
         printWords $propagatedUserEnvPkgs > "${!outputBin}/nix-support/propagated-user-env-packages"
@@ -1211,6 +1218,7 @@ installCheckPhase() {
         echo "no installcheck target in ${makefile:-Makefile}, doing nothing"
     else
         IFS=" " read -r -a makeFlagsTemp <<< "$makeFlags"
+        # shellcheck disable=SC2154
         IFS=" " read -r -a installCheckFlagsTemp <<< "$installCheckFlags"
         IFS=" " read -r -a installCheckTargetTemp <<< "${installCheckTarget:-installcheck}"
         local -a flagsArray=(
@@ -1235,6 +1243,7 @@ installCheckPhase() {
 distPhase() {
     runHook preDist
 
+    # shellcheck disable=SC2154
     IFS=" " read -r -a distFlagsTemp <<< "$distFlags"
 
     local flagsArray=(
