From: =?utf-8?q?Samuel_Gr=C3=A4fenstein?= <git@samuelgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: fix creating ./result symlink for flakes
Date: Tue, 15 Jun 2021 15:21:31 +0000
Message-ID: <126960.patch.044a0d06c736@nixpkgs.nixlore.dev>
In-Reply-To: <126960@nixpkgs.nixlore.dev>
References: <126960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126960/commits/044a0d06c736e94dcbb33fd6ece6bfb5be15caff
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 531dc2e0f12673cce9cc6ea3dc5fd8bfef39c9bf)
---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)
 mode change 100644 => 100755 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
old mode 100644
new mode 100755
index 2b94f18f5386..890c070a27aa
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -215,7 +215,12 @@ nixBuild() {
 }
 
 nixFlakeBuild() {
-    if [ -z "$buildHost" ]; then
+    if [[ -z "$buildHost" && -z "$targetHost" ]] &&
+       ! [ "$action" = switch -o "$action" = boot ]
+    then
+        nix "${flakeFlags[@]}" build "$@"
+        readlink -f ./result
+    elif [ -z "$buildHost" ]; then
         nix "${flakeFlags[@]}" build "$@" --out-link "${tmpDir}/result"
         readlink -f "${tmpDir}/result"
     else
