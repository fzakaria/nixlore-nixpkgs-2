From: "vawvaw" <valentin@vaw-valentin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix yubikey password retries
Date: Sat, 19 Nov 2022 14:18:50 +0000
Message-ID: <201908.patch.60c22cd52e8c@nixpkgs.nixlore.dev>
In-Reply-To: <201908@nixpkgs.nixlore.dev>
References: <201908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201908/commits/60c22cd52e8c03874dbca78883e537955f4bde4f
X-GitHub-Login: VAWVAW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 03d03cb348e8..e4f85b44c460 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -176,12 +176,6 @@ let
                     # and try reading it from /dev/console with a timeout
                     IFS= read -t 1 -r passphrase
                     if [ -n "$passphrase" ]; then
-                       ${if luks.reusePassphrases then ''
-                         # remember it for the next device
-                         echo -n "$passphrase" > /crypt-ramfs/passphrase
-                       '' else ''
-                         # Don't save it to ramfs. We are very paranoid
-                       ''}
                        echo
                        break
                     fi
@@ -192,9 +186,10 @@ let
             if [ $? == 0 ]; then
                 echo " - success"
                 ${if luks.reusePassphrases then ''
-                  # we don't rm here because we might reuse it for the next device
+                  # remember it for the next device
+                  echo -n "$passphrase" > /crypt-ramfs/passphrase
                 '' else ''
-                  rm -f /crypt-ramfs/passphrase
+                  # Don't save it to ramfs. We are very paranoid
                 ''}
                 break
             else
@@ -269,12 +264,6 @@ let
                     # Try reading it from /dev/console with a timeout
                     IFS= read -t 1 -r k_user
                     if [ -n "$k_user" ]; then
-                       ${if luks.reusePassphrases then ''
-                         # Remember it for the next device
-                         echo -n "$k_user" > /crypt-ramfs/passphrase
-                       '' else ''
-                         # Don't save it to ramfs. We are very paranoid
-                       ''}
                        echo
                        break
                     fi
@@ -293,9 +282,10 @@ let
             if [ $? == 0 ]; then
                 opened=true
                 ${if luks.reusePassphrases then ''
-                  # We don't rm here because we might reuse it for the next device
+                  # Remember it for the next device
+                  echo -n "$k_user" > /crypt-ramfs/passphrase
                 '' else ''
-                  rm -f /crypt-ramfs/passphrase
+                  # Don't save it to ramfs. We are very paranoid
                 ''}
                 break
             else
