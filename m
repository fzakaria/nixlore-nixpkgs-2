From: "Peter Willemsen" <peter@codebuffet.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/31] luksroot: replaced rm with shred
Date: Tue, 07 Dec 2021 04:25:24 +0000
Message-ID: <149241.patch.4bb65e5602c1@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241/commits/4bb65e5602c129bb787cc5eea34857fe152cc14d
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 4baff9a02051..f6830482a8a6 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -192,13 +192,13 @@ let
                 ${if luks.reusePassphrases then ''
                   # we don't rm here because we might reuse it for the next device
                 '' else ''
-                  rm -f /crypt-ramfs/passphrase
+                  shred /crypt-ramfs/passphrase
                 ''}
                 break
             else
                 echo " - failure"
                 # ask for a different one
-                rm -f /crypt-ramfs/passphrase
+                shred /crypt-ramfs/passphrase
             fi
         done
     }
@@ -293,7 +293,7 @@ let
                 ${if luks.reusePassphrases then ''
                   # We don't rm here because we might reuse it for the next device
                 '' else ''
-                  rm -f /crypt-ramfs/passphrase
+                  shred /crypt-ramfs/passphrase
                 ''}
                 break
             else
@@ -393,13 +393,13 @@ let
                 ${if luks.reusePassphrases then ''
                   # we don't rm here because we might reuse it for the next device
                 '' else ''
-                  rm -f /crypt-ramfs/passphrase
+                  shred /crypt-ramfs/passphrase
                 ''}
                 break
             else
                 echo " - failure"
                 # ask for a different one
-                rm -f /crypt-ramfs/passphrase
+                shred /crypt-ramfs/passphrase
             fi
         done
 
@@ -460,11 +460,11 @@ let
               ${optionalString dev.fido2.askForPin "--pin --pin-source=/crypt-ramfs/passphrase"} \
               --await-dev ${toString dev.fido2.gracePeriod} --salt string:$passphrase
         if [ $? -ne 0 ]; then
-          rm -f /crypt-ramfs/passphrase
+          shred /crypt-ramfs/passphrase
           echo "No FIDO2 key found, falling back to normal open procedure"
           open_normally
         fi
-        ${optionalString (!luks.reusePassphrases) "rm -f /crypt-ramfs/passphrase"}
+        ${optionalString (!luks.reusePassphrases) "shred /crypt-ramfs/passphrase"}
     }
     ''}
 
