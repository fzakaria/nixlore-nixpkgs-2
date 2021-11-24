From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] temp
Date: Wed, 24 Nov 2021 16:48:40 +0000
Message-ID: <147272.patch.f01fe92ef7a5@nixpkgs.nixlore.dev>
In-Reply-To: <147272@nixpkgs.nixlore.dev>
References: <147272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147272/commits/f01fe92ef7a5a6c06777ea658c156a9993c6b728
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/nixos-rebuild/nixos-rebuild.sh      | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index d0697356deea..b0c07981ce49 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -10,20 +10,24 @@ shopt -s inherit_errexit
 export PATH=@path@:$PATH
 
 
-# open a new file descriptor called 3
-# save all '1>&3 2>&3' or piped to msgPipe or 'msg message' to systemd journal
+# save output piped to msgPipe or 'msg message' to systemd journal
 # 'journalctl -t nixos-rebuild' to inspect
 # tee is used so we still get output to the terminal
 # check if systemd-cat exists and if systemctl exits with 0. if it does not
 # then systemd isn't running(chroot) and we cannot use systemd-cat.
-command -v systemd-cat &>/dev/null && systemctl &>/dev/null && exec 3> >(tee >(systemd-cat -t nixos-rebuild)) || exec 3>&1
 
+# msg something
 msg() {
-  echo -e "$@" 1>&3 2>&3
+  if command -v systemd-cat &>/dev/null && systemctl &>/dev/null; then
+    echo -e "$@" | tee >(systemd-cat -t nixos-rebuild)
+  else
+    echo -e "$@"
+  fi
 }
 
+# echo something | msgPipe
 msgPipe() {
-  read -r in
+  in=$(cat)
   msg "$in"
 }
 
@@ -481,7 +485,7 @@ fi
 # or "boot"), or just build it and create a symlink "result" in the
 # current directory (for "build" and "test").
 if [ -z "$rollback" ]; then
-    echo "building the system configuration..." 1>&3 2>&3
+    msg "building the system configuration..."
     if [[ "$action" = switch || "$action" = boot ]]; then
         if [[ -z $flake ]]; then
             pathToConfig="$(nixBuild '<nixpkgs/nixos>' --no-out-link -A system "${extraBuildFlags[@]}")"
@@ -489,7 +493,7 @@ if [ -z "$rollback" ]; then
             pathToConfig="$(nixFlakeBuild "$flake#$flakeAttr.config.system.build.toplevel" "${extraBuildFlags[@]}" "${lockFlags[@]}")"
         fi
         copyToTarget "$pathToConfig"
-        targetHostCmd nix-env -p "$profile" --set "$pathToConfig" 1>&3 2>&3
+        targetHostCmd nix-env -p "$profile" --set "$pathToConfig" 2>&1 | msgPipe
     elif [[ "$action" = test || "$action" = build || "$action" = dry-build || "$action" = dry-activate ]]; then
         if [[ -z $flake ]]; then
             pathToConfig="$(nixBuild '<nixpkgs/nixos>' -A system -k "${extraBuildFlags[@]}")"
@@ -537,7 +541,7 @@ fi
 # If we're not just building, then make the new configuration the boot
 # default and/or activate it now.
 if [[ "$action" = switch || "$action" = boot || "$action" = test || "$action" = dry-activate ]]; then
-    if ! $(targetHostCmd "$pathToConfig/bin/switch-to-configuration" "$action" 1>&3 2>&3); then
+    if ! targetHostCmd "$pathToConfig/bin/switch-to-configuration" "$action" 2>&1 | msgPipe; then
         msg "warning: error(s) occurred while switching to the new configuration"
         exit 1
     fi
