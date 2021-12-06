From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: Treat any build/target host as non-local
Date: Mon, 06 Dec 2021 08:02:54 +0000
Message-ID: <148921.patch.ea0126458c3c@nixpkgs.nixlore.dev>
In-Reply-To: <148921@nixpkgs.nixlore.dev>
References: <148921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148921/commits/ea0126458c3c9d22ec40a2782db353f750593c58
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #148918.
---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index e5e40dca086e..bc6babf1056c 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -28,7 +28,7 @@ rollback=
 upgrade=
 upgrade_all=
 profile=/nix/var/nix/profiles/system
-buildHost=localhost
+buildHost=
 targetHost=
 remoteSudo=
 # comma separated list of vars to preserve when using sudo
@@ -136,12 +136,6 @@ fi
 if [[ -z "$buildHost" && -n "$targetHost" ]]; then
     buildHost="$targetHost"
 fi
-if [ "$targetHost" = localhost ]; then
-    targetHost=
-fi
-if [ "$buildHost" = localhost ]; then
-    buildHost=
-fi
 
 buildHostCmd() {
     if [ -z "$buildHost" ]; then
