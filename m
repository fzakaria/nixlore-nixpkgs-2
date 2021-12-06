From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: Construct SSH options using arrays
Date: Mon, 06 Dec 2021 07:07:34 +0000
Message-ID: <148906.patch.eee6f545e49c@nixpkgs.nixlore.dev>
In-Reply-To: <148906@nixpkgs.nixlore.dev>
References: <148906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148906/commits/eee6f545e49cf5f82a431045a70e5e2c7a7011ba
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows options to include spaces and globbing characters, and fixes
ShellCheck issue <https://github.com/koalaman/shellcheck/wiki/SC2086>.

Co-authored-by: Anders Kaseorg <andersk@mit.edu>
---
 .../linux/nixos-rebuild/nixos-rebuild.sh      | 26 +++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index c4766a7e685d..23bfcdb7e274 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -229,9 +229,9 @@ buildHostCmd() {
     if [ -z "$buildHost" ]; then
         runCmd "$@"
     elif [ -n "$remoteNix" ]; then
-        runCmd ssh $SSHOPTS "$buildHost" "${c[@]}" env PATH="$remoteNix":'$PATH' "$@"
+        runCmd ssh "${SSHOPTS[@]}" "$buildHost" "${c[*]@Q} env PATH=${remoteNix@Q}:\"\$PATH\" ${*@Q}"
     else
-        runCmd ssh $SSHOPTS "$buildHost" "${c[@]}" "$@"
+        runCmd ssh "${SSHOPTS[@]}" "$buildHost" "${c[*]@Q} ${*@Q}"
     fi
 }
 
@@ -246,7 +246,7 @@ targetHostCmd() {
     if [ -z "$targetHost" ]; then
         runCmd "${c[@]}" "$@"
     else
-        runCmd ssh $SSHOPTS "$targetHost" "${c[@]}" "$@"
+        runCmd ssh "${SSHOPTS[@]}" "$targetHost" "${c[*]@Q} ${*@Q}"
     fi
 }
 
@@ -257,23 +257,23 @@ targetHostSudoCmd() {
     fi
 
     if [ -n "$remoteSudo" ]; then
-        useSudo=1 SSHOPTS="$SSHOPTS $t" targetHostCmd "$@"
+        useSudo=1 SSHOPTS="${SSHOPTS[@]}"" $t" targetHostCmd "$@"
     else
         # While a tty might not be necessary, we apply it to be consistent with
         # sudo usage, and an experience that is more consistent with local deployment.
         # But if the user really doesn't want it, don't do it.
-        SSHOPTS="$SSHOPTS $t" targetHostCmd "$@"
+        SSHOPTS="${SSHOPTS[@]}"" $t" targetHostCmd "$@"
     fi
 }
 
 copyToTarget() {
     if ! [ "$targetHost" = "$buildHost" ]; then
         if [ -z "$targetHost" ]; then
-            logVerbose "Running nix-copy-closure with these NIX_SSHOPTS: $SSHOPTS"
-            NIX_SSHOPTS=$SSHOPTS runCmd nix-copy-closure "${copyFlags[@]}" --from "$buildHost" "$1"
+            logVerbose "Running nix-copy-closure with these NIX_SSHOPTS: ${SSHOPTS[*]}"
+            NIX_SSHOPTS=("${SSHOPTS[@]}" runCmd nix-copy-closure "${copyFlags[@]}" --from "$buildHost" "$1")
         elif [ -z "$buildHost" ]; then
-            logVerbose "Running nix-copy-closure with these NIX_SSHOPTS: $SSHOPTS"
-            NIX_SSHOPTS=$SSHOPTS runCmd nix-copy-closure "${copyFlags[@]}" --to "$targetHost" "$1"
+            logVerbose "Running nix-copy-closure with these NIX_SSHOPTS: ${SSHOPTS[*]}"
+            NIX_SSHOPTS=("${SSHOPTS[@]}" runCmd nix-copy-closure "${copyFlags[@]}" --to "$targetHost" "$1")
         else
             buildHostCmd nix-copy-closure "${copyFlags[@]}" --to "$targetHost" "$1"
         fi
@@ -322,8 +322,8 @@ nixBuild() {
 
         drv="$(runCmd nix-instantiate "${instArgs[@]}" "${extraBuildFlags[@]}")"
         if [ -a "$drv" ]; then
-            logVerbose "Running nix-copy-closure with these NIX_SSHOPTS: $SSHOPTS"
-            NIX_SSHOPTS=$SSHOPTS runCmd nix-copy-closure --to "$buildHost" "$drv"
+            logVerbose "Running nix-copy-closure with these NIX_SSHOPTS: ${SSHOPTS[*]}"
+            NIX_SSHOPTS=("${SSHOPTS[@]}" runCmd nix-copy-closure --to "$buildHost" "$drv")
             buildHostCmd nix-store -r "$drv" "${buildArgs[@]}"
         else
             log "nix-instantiate failed"
@@ -373,8 +373,8 @@ nixFlakeBuild() {
 
         drv="$(runCmd nix "${flakeFlags[@]}" eval --raw "${attr}.drvPath" "${evalArgs[@]}" "${extraBuildFlags[@]}")"
         if [ -a "$drv" ]; then
-            logVerbose "Running nix with these NIX_SSHOPTS: $SSHOPTS"
-            NIX_SSHOPTS=$SSHOPTS runCmd nix "${flakeFlags[@]}" copy "${copyFlags[@]}" --derivation --to "ssh://$buildHost" "$drv"
+            logVerbose "Running nix with these NIX_SSHOPTS: ${SSHOPTS[*]}"
+            NIX_SSHOPTS=("${SSHOPTS[@]}" runCmd nix "${flakeFlags[@]}" copy "${copyFlags[@]}" --derivation --to "ssh://$buildHost" "$drv")
             buildHostCmd nix-store -r "$drv" "${buildArgs[@]}"
         else
             log "nix eval failed"
