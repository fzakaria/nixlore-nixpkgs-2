From: "Puck Meerburg" <puck@puck.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/zfs: use stage-1 hooks for requesting passphrases
Date: Sun, 24 May 2020 16:18:57 +0000
Message-ID: <88789.patch.ef0867ec6503@nixpkgs.nixlore.dev>
In-Reply-To: <88789@nixpkgs.nixlore.dev>
References: <88789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88789/commits/ef0867ec6503a8dd580d84ba276f3db9fe220278
X-GitHub-Login: puckipedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 43347161a84c..bfa9b10077a0 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -421,8 +421,29 @@ in
               fi
               poolImported "${pool}" || poolImport "${pool}"  # Try one last time, e.g. to import a degraded pool.
             fi
-            ${lib.optionalString cfgZfs.requestEncryptionCredentials ''
-              zfs load-key -a
+            ${optionalString cfgZfs.requestEncryptionCredentials ''
+                zfs list -r -H -o encryptionroot,keystatus,keylocation "${pool}" | sort | uniq | while IFS="	" read encryptionroot keystatus keylocation; do
+                    if [ "$keystatus" != "unavailable" -o "$keylocation" == "none" ]; then
+                        continue
+                    fi
+
+                    if [ "$keylocation" != "prompt" ]; then
+                        "${packages.zfsUser}/bin/zfs" load-key "$encryptionroot" || die "Failed to load key for $encryptionroot"
+                        continue
+                    fi
+
+                    success=
+                    for i in $(seq 1 3); do
+                        if askPassword "Enter key for $encryptionroot: " | zfs load-key "$encryptionroot"; then
+                            success=1
+                            break
+                        fi
+                    done
+
+                    if [ -z "$success" ]; then
+                        die "Failed to load key for $encryptionroot"
+                    fi
+                done
             ''}
         '') rootPools));
       };
