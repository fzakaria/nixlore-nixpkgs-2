From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/syncoid: fix dynamic users cleanup when there's no dataset
Date: Thu, 08 Jun 2023 19:43:49 +0000
Message-ID: <236729.patch.098dba42c16f@nixpkgs.nixlore.dev>
In-Reply-To: <236729@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729/commits/098dba42c16f7197a778e3d8fad382177c700064
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/syncoid.nix | 32 ++++++++++++-----------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
index cdf7d176e412..6ddb286155de 100644
--- a/nixos/modules/services/backup/syncoid.nix
+++ b/nixos/modules/services/backup/syncoid.nix
@@ -288,21 +288,23 @@ in
                     dataset:
                     "+"
                     + pkgs.writeShellScript "zfs-unallow-unused-dynamic-users" ''
-                      set -eu
-                      zfs allow "$1" |
-                      sed -ne 's/^\t\(user\|group\) (unknown: \([0-9]\+\)).*/\1 \2/p' |
-                      {
-                        declare -A uids
-                        while read -r role id; do
-                          if [ "$id" -ge 61184 ] && [ "$id" -le 65519 ]; then
-                            case "$role" in
-                              (user) uids["$id"]=1;;
-                            esac
-                          fi
-                        done
-                        unset uids["$USER"]
-                        zfs unallow -r -u "$(printf %s, "''${!uids[@]}")" "$1"
-                      }
+                      set -eux
+                      if zpool status "$1" 2>/dev/null; then
+                        zfs allow "$1" |
+                        sed -ne 's/^\t\(user\|group\) (unknown: \([0-9]\+\)).*/\1 \2/p' |
+                        {
+                          declare -A uids
+                          while read -r role id; do
+                            if [ "$id" -ge 61184 ] && [ "$id" -le 65519 ]; then
+                              case "$role" in
+                                (user) uids["$id"]=1;;
+                              esac
+                            fi
+                          done
+                          unset uids["$USER"]
+                          zfs unallow -r -u "$(printf %s, "''${!uids[@]}")" "$1"
+                        }
+                      fi
                     ''
                     + " "
                     + lib.escapeShellArg dataset
