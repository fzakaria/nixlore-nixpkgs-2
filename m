From: "Eli Kogan-Wang" <elikowa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Prevent build result from being garbage-collected in nixos-rebuild switch
Date: Fri, 09 Apr 2021 23:43:12 +0000
Message-ID: <118946.patch.f064f3ffac69@nixpkgs.nixlore.dev>
In-Reply-To: <118946@nixpkgs.nixlore.dev>
References: <118946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118946/commits/f064f3ffac69e3c50613767c1483380715b6d48c
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When not using the flake, create a result link in the temp dir
to protect the built system. The flake case already does this.

Co-authored-by: Tobias Stenzel <ts@flyingcircus.io>
---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index ebbb596f91f6..f9d5f4274124 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -512,9 +512,13 @@ if [ -z "$rollback" ]; then
     log "building the system configuration..."
     if [[ "$action" = switch || "$action" = boot ]]; then
         if [[ -z $flake ]]; then
-            pathToConfig="$(nixBuild '<nixpkgs/nixos>' --no-out-link -A system "${extraBuildFlags[@]}")"
+            # Saving a temporary result link prevents garbage collection mid-switch.
+            # The flake case does the same in nixFlakeBuild.
+            outLink=$tmpDir/result
+            nixBuild '<nixpkgs/nixos>' --out-link $outLink -A system "${extraBuildFlags[@]}"
+            pathToConfig="$(readlink -f $outLink)"
         else
-            pathToConfig="$(nixFlakeBuild "$flake#$flakeAttr.config.system.build.toplevel" "${extraBuildFlags[@]}" "${lockFlags[@]}")"
+            nixFlakeBuild "$flake#$flakeAttr.config.system.build.toplevel" "${extraBuildFlags[@]}" "${lockFlags[@]}"
         fi
         copyToTarget "$pathToConfig"
         targetHostCmd nix-env -p "$profile" --set "$pathToConfig"
