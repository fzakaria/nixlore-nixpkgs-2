From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/luksroot: Do not echo reads
Date: Fri, 07 Jan 2022 19:23:07 +0000
Message-ID: <153885.patch.c6234d24cf07@nixpkgs.nixlore.dev>
In-Reply-To: <153885@nixpkgs.nixlore.dev>
References: <153885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153885/commits/c6234d24cf07a17ebd3c3f6c17b5138256b39be3
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 097805c33f93..29d82bc82674 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -172,7 +172,7 @@ let
                     echo -n "${dev.device}" > /crypt-ramfs/device
 
                     # and try reading it from /dev/console with a timeout
-                    IFS= read -t 1 -r passphrase
+                    IFS= read -t 1 -rs passphrase
                     if [ -n "$passphrase" ]; then
                        ${if luks.reusePassphrases then ''
                          # remember it for the next device
@@ -265,7 +265,7 @@ let
                     break
                 else
                     # Try reading it from /dev/console with a timeout
-                    IFS= read -t 1 -r k_user
+                    IFS= read -t 1 -rs k_user
                     if [ -n "$k_user" ]; then
                        ${if luks.reusePassphrases then ''
                          # Remember it for the next device
@@ -373,7 +373,7 @@ let
                     break
                 else
                     # and try reading it from /dev/console with a timeout
-                    IFS= read -t 1 -r pin
+                    IFS= read -t 1 -rs pin
                     if [ -n "$pin" ]; then
                        ${if luks.reusePassphrases then ''
                          # remember it for the next device
