From: "Arian van Putten" <arian@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: add --system argument to switch|build|boot|test
Date: Sat, 11 Mar 2023 17:43:34 +0000
Message-ID: <220705.patch.a87256e29162@nixpkgs.nixlore.dev>
In-Reply-To: <220705@nixpkgs.nixlore.dev>
References: <220705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220705/commits/a87256e29162d6e844ecb59eda22d53fabea494d
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works similarly to the --system argument for nixos-install.

When provided; nixos-rebuild will use the provided closure instead
of trying to build a configuration.
---
 .../linux/nixos-rebuild/nixos-rebuild.sh      | 24 ++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index f90da9db3bf8..23331d4da783 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -34,6 +34,7 @@ targetHost=
 remoteSudo=
 verboseScript=
 noFlake=
+pathToConfig=
 # comma separated list of vars to preserve when using sudo
 preservedSudoVars=NIXOS_INSTALL_BOOTLOADER
 
@@ -146,6 +147,9 @@ while [ "$#" -gt 0 ]; do
         k="$1"; shift 1
         lockFlags+=("$i" "$j" "$k")
         ;;
+      --system|--closure)
+        pathToConfig="$1"; shift 1
+        ;;
       *)
         log "$0: unknown option \`$i'"
         exit 1
@@ -514,18 +518,22 @@ fi
 if [ -z "$rollback" ]; then
     log "building the system configuration..."
     if [[ "$action" = switch || "$action" = boot ]]; then
-        if [[ -z $flake ]]; then
-            pathToConfig="$(nixBuild '<nixpkgs/nixos>' --no-out-link -A system "${extraBuildFlags[@]}")"
-        else
-            pathToConfig="$(nixFlakeBuild "$flake#$flakeAttr.config.system.build.toplevel" "${extraBuildFlags[@]}" "${lockFlags[@]}")"
+        if [[ -z $pathToConfig ]]; then
+            if [[ -z $flake ]]; then
+                pathToConfig="$(nixBuild '<nixpkgs/nixos>' --no-out-link -A system "${extraBuildFlags[@]}")"
+            else
+                pathToConfig="$(nixFlakeBuild "$flake#$flakeAttr.config.system.build.toplevel" "${extraBuildFlags[@]}" "${lockFlags[@]}")"
+            fi
         fi
         copyToTarget "$pathToConfig"
         targetHostCmd nix-env -p "$profile" --set "$pathToConfig"
     elif [[ "$action" = test || "$action" = build || "$action" = dry-build || "$action" = dry-activate ]]; then
-        if [[ -z $flake ]]; then
-            pathToConfig="$(nixBuild '<nixpkgs/nixos>' -A system -k "${extraBuildFlags[@]}")"
-        else
-            pathToConfig="$(nixFlakeBuild "$flake#$flakeAttr.config.system.build.toplevel" "${extraBuildFlags[@]}" "${lockFlags[@]}")"
+        if [[ -z $pathToConfig ]];
+            if [[ -z $flake ]]; then
+                pathToConfig="$(nixBuild '<nixpkgs/nixos>' -A system -k "${extraBuildFlags[@]}")"
+            else
+                pathToConfig="$(nixFlakeBuild "$flake#$flakeAttr.config.system.build.toplevel" "${extraBuildFlags[@]}" "${lockFlags[@]}")"
+            fi
         fi
     elif [ "$action" = build-vm ]; then
         if [[ -z $flake ]]; then
