From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/swapDevices: faster allocation
Date: Fri, 24 Jun 2022 07:15:56 +0000
Message-ID: <178839.patch.84f727634fb2@nixpkgs.nixlore.dev>
In-Reply-To: <178839@nixpkgs.nixlore.dev>
References: <178839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178839/commits/84f727634fb233c9d7c279bf674eb5de89cd9b7a
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Using `dd` can be slow on large swap files,
  whereas `truncate`-ing or `fallocate`-ing the
  file is a very fast operation
- This saves my boot process ~15 seconds for a 16GB swap.
  On an slower device we would have better gains.
---
 nixos/modules/config/swap.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index 2b94b954cb80..d51758bd0dae 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -221,11 +221,13 @@ in
               ''
                 ${optionalString (sw.size != null) ''
                   currentSize=$(( $(stat -c "%s" "${sw.device}" 2>/dev/null || echo 0) / 1024 / 1024 ))
-                  if [ "${toString sw.size}" != "$currentSize" ]; then
-                    dd if=/dev/zero of="${sw.device}" bs=1M count=${toString sw.size}
-                    chmod 0600 ${sw.device}
-                    ${optionalString (!sw.randomEncryption.enable) "mkswap ${sw.realDevice}"}
+                  if test "${toString sw.size}" -gt "$currentSize"; then
+                    fallocate --length="${toString sw.size}M" --zero-range "${sw.device}"
+                  else
+                    truncate --size="${toString sw.size}M" "${sw.device}"
                   fi
+                  chmod 0600 ${sw.device}
+                  ${optionalString (!sw.randomEncryption.enable) "mkswap ${sw.realDevice}"}
                 ''}
                 ${optionalString sw.randomEncryption.enable ''
                   cryptsetup plainOpen -c ${sw.randomEncryption.cipher} -d ${sw.randomEncryption.source} \
