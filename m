From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/38] shellcheck disable=SC2154
Date: Tue, 22 Jun 2021 01:32:56 +0000
Message-ID: <127736.patch.1f23a29af142@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736/commits/1f23a29af142eab11faccddd44abc5f733280600
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/koalaman/shellcheck/wiki/SC2154
---
 pkgs/stdenv/generic/setup.sh | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 85b9235c3a62..ae0482751706 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -135,6 +135,7 @@ exitHandler() {
         # normally.  Otherwise, return the original exit code.
         if [ -n "${succeedOnFailure:-}" ]; then
             echo "build failed with exit code $exitCode (ignored)"
+            # shellcheck disable=SC2154
             mkdir -p "$out/nix-support"
             printf "%s" "$exitCode" > "$out/nix-support/failed"
             exit 0
@@ -239,6 +240,7 @@ shopt -s nullglob
 # Set up the initial path.
 PATH=
 HOST_PATH=
+# shellcheck disable=SC2154
 for i in $initialPath; do
     if [ "$i" = / ]; then i=; fi
     addToSearchPath PATH "$i/bin"
@@ -1025,6 +1027,7 @@ buildPhase() {
     else
         foundMakefile=1
         IFS=" " read -r -a makeFlagsTemp <<< "$makeFlags"
+        # shellcheck disable=SC2154
         IFS=" " read -r -a buildFlagsTemp <<< "$buildFlags"
         local -a flagsArray=(
             ${enableParallelBuilding:+-j${NIX_BUILD_CORES} -l${NIX_BUILD_CORES}}
@@ -1095,7 +1098,9 @@ installPhase() {
         mkdir -p "$prefix"
     fi
     IFS=" " read -r -a makeFlagsTemp <<< "$makeFlags"
+    # shellcheck disable=SC2154
     IFS=" " read -r -a installFlagsTemp <<< "$installFlags"
+    # shellcheck disable=SC2154
     IFS=" " read -r -a installTargetsTemp <<< "${installTargets:-install}"
     local -a flagsArray=(
         SHELL="$SHELL"
@@ -1158,6 +1163,7 @@ fixupPhase() {
 
         [[ "${!propagatedInputsSlice}" ]] || continue
 
+        # shellcheck disable=SC2154
         mkdir -p "${!outputDev}/nix-support"
         # shellcheck disable=SC2086
         printWords ${!propagatedInputsSlice} > "${!outputDev}/nix-support/$propagatedInputsFile"
@@ -1185,6 +1191,7 @@ fixupPhase() {
     # Propagate user-env packages into the output with binaries, TODO?
 
     if [ -n "${propagatedUserEnvPkgs:-}" ]; then
+        # shellcheck disable=SC2154
         mkdir -p "${!outputBin}/nix-support"
         # shellcheck disable=SC2086
         printWords $propagatedUserEnvPkgs > "${!outputBin}/nix-support/propagated-user-env-packages"
@@ -1205,6 +1212,7 @@ installCheckPhase() {
         echo "no installcheck target in ${makefile:-Makefile}, doing nothing"
     else
         IFS=" " read -r -a makeFlagsTemp <<< "$makeFlags"
+        # shellcheck disable=SC2154
         IFS=" " read -r -a installCheckFlagsTemp <<< "$installCheckFlags"
         IFS=" " read -r -a installCheckTargetTemp <<< "${installCheckTarget:-installcheck}"
         local -a flagsArray=(
@@ -1229,6 +1237,7 @@ installCheckPhase() {
 distPhase() {
     runHook preDist
 
+    # shellcheck disable=SC2154
     IFS=" " read -r -a distFlagsTemp <<< "$distFlags"
 
     local flagsArray=(
