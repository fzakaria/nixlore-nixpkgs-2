From: "Jean-Philippe Braun" <eon@patapon.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/nixos-rebuild: pass use substitutes option to nix copy
Date: Wed, 15 Mar 2023 08:48:56 +0000
Message-ID: <221288.patch.d184833ce26a@nixpkgs.nixlore.dev>
In-Reply-To: <221288@nixpkgs.nixlore.dev>
References: <221288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221288/commits/d184833ce26a8466df004d18de916870bdeddfbc
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix copy can take --substitute-on-destination / -s while
nix-copy-closure takes --use-substitutes / -s

We always pass -s to nix copy when nixos-rebuild is called with
--use-substitutes or -s.
---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index f90da9db3bf8..f32577072803 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -18,6 +18,7 @@ showSyntax() {
 # Parse the command line.
 origArgs=("$@")
 copyClosureFlags=()
+copyFlags=()
 extraBuildFlags=()
 lockFlags=()
 flakeFlags=(--extra-experimental-features 'nix-command flakes')
@@ -76,6 +77,7 @@ while [ "$#" -gt 0 ]; do
         ;;
       --use-substitutes|-s)
         copyClosureFlags+=("$i")
+        copyFlags+=("-s")
         ;;
       -I|--max-jobs|-j|--cores|--builders)
         j="$1"; shift 1
@@ -292,7 +294,7 @@ nixFlakeBuild() {
         drv="$(runCmd nix "${flakeFlags[@]}" eval --raw "${attr}.drvPath" "${evalArgs[@]}" "${extraBuildFlags[@]}")"
         if [ -a "$drv" ]; then
             logVerbose "Running nix with these NIX_SSHOPTS: $SSHOPTS"
-            NIX_SSHOPTS=$SSHOPTS runCmd nix "${flakeFlags[@]}" copy --derivation --to "ssh://$buildHost" "$drv"
+            NIX_SSHOPTS=$SSHOPTS runCmd nix "${flakeFlags[@]}" copy "${copyFlags[@]}" --derivation --to "ssh://$buildHost" "$drv"
             buildHostCmd nix-store -r "$drv" "${buildArgs[@]}"
         else
             log "nix eval failed"
