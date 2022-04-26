From: "Timothy DeHerrera" <tim@nrdxp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: always call sudo when not root
Date: Tue, 26 Apr 2022 21:04:30 +0000
Message-ID: <170501.patch.4cedd8849761@nixpkgs.nixlore.dev>
In-Reply-To: <170501@nixpkgs.nixlore.dev>
References: <170501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170501/commits/4cedd884976114a34b859f6ffb4859a62500a344
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Root access is necessary to rebuild the system, so the only scenario
where we don't need `sudo` is when calling `nixos-rebuild` as root.

Fixes #169193
---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 795bedb99d4d..d747969e5f30 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -30,7 +30,6 @@ upgrade_all=
 profile=/nix/var/nix/profiles/system
 buildHost=localhost
 targetHost=
-remoteSudo=
 verboseScript=
 noFlake=
 # comma separated list of vars to preserve when using sudo
@@ -113,9 +112,6 @@ while [ "$#" -gt 0 ]; do
         targetHost="$1"
         shift 1
         ;;
-      --use-remote-sudo)
-        remoteSudo=1
-        ;;
       --flake)
         flake="$1"
         flakeFlags=(--extra-experimental-features 'nix-command flakes')
@@ -143,7 +139,7 @@ while [ "$#" -gt 0 ]; do
     esac
 done
 
-if [[ -n "$SUDO_USER" || -n $remoteSudo ]]; then
+if [[ "$UID" != 0 ]]; then
     maybeSudo=(sudo --preserve-env="$preservedSudoVars" --)
 fi
 
