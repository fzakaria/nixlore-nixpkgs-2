From: "Justin Gerhardt" <justin@gerhardt.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ZFS: fix selective decryption for non-root pools
Date: Fri, 08 Oct 2021 12:23:02 +0000
Message-ID: <140974.patch.2e9dfd39dd9d@nixpkgs.nixlore.dev>
In-Reply-To: <140974@nixpkgs.nixlore.dev>
References: <140974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140974/commits/2e9dfd39dd9d70f4507f6c62721d6851802437d8
X-GitHub-Login: justin-gerhardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 2c03ef7ba7e0..0bd772145b42 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -563,7 +563,7 @@ in
                   ${cfgZfs.package}/sbin/zfs list -rHo name,keylocation ${pool} | while IFS=$'\t' read ds kl; do
                     (${optionalString (!isBool cfgZfs.requestEncryptionCredentials) ''
                          if ! echo '${concatStringsSep "\n" cfgZfs.requestEncryptionCredentials}' | grep -qFx "$ds"; then
-                           continue
+                           exit
                          fi
                        ''}
                     case "$kl" in
