From: "Charles Gallay" <cg@visium.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/luksroot: add renewKey option
Date: Wed, 16 Dec 2020 15:58:58 +0000
Message-ID: <107038.patch.01beccd54d0e@nixpkgs.nixlore.dev>
In-Reply-To: <107038@nixpkgs.nixlore.dev>
References: <107038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107038/commits/01beccd54d0e483aba1cfd9f7dc0215f7679b09b
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an option to allow to choose if the module should renew the LUKS key
header at each boot which may not be neccesary in given cases.

Co-authored-by: Hugo Lageneste <hugo.lageneste@visium.ch>
---
 nixos/modules/system/boot/luksroot.nix | 71 +++++++++++++++-----------
 1 file changed, 40 insertions(+), 31 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 8dd2ea20519a..149ae488230e 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -277,39 +277,42 @@ let
 
         [ "$opened" == false ] && die "Maximum authentication errors reached"
 
-        echo -n "Gathering entropy for new salt (please enter random keys to generate entropy if this blocks for long)..."
-        for i in $(seq ${toString yubikey.saltLength}); do
-            byte="$(dd if=/dev/random bs=1 count=1 2>/dev/null | rbtohex)";
-            new_salt="$new_salt$byte";
-            echo -n .
-        done;
-        echo "ok"
-
-        new_iterations="$iterations"
-        ${optionalString (yubikey.iterationStep > 0) ''
-        new_iterations="$(($new_iterations + ${toString yubikey.iterationStep}))"
+        ${optionalString yubikey.renewKey ''
+          echo -n "Gathering entropy for new salt (please press some random keys to generate entropy if this blocks for long)..."
+          for i in $(seq ${toString yubikey.saltLength}); do
+              byte="$(dd if=/dev/random bs=1 count=1 2>/dev/null | rbtohex)";
+              new_salt="$new_salt$byte";
+              echo -n .
+          done;
+          echo "ok"
+
+          new_iterations="$iterations"
+          ${optionalString (yubikey.iterationStep > 0) ''
+          new_iterations="$(($new_iterations + ${toString yubikey.iterationStep}))"
+          ''}
+
+          new_challenge="$(echo -n $new_salt | openssl-wrap dgst -binary -sha512 | rbtohex)"
+
+          new_response="$(ykchalresp -${toString yubikey.slot} -x $new_challenge 2>/dev/null)"
+
+          if [ ! -z "$k_user" ]; then
+              new_k_luks="$(echo -n $k_user | pbkdf2-sha512 ${toString yubikey.keyLength} $new_iterations $new_response | rbtohex)"
+          else
+              new_k_luks="$(echo | pbkdf2-sha512 ${toString yubikey.keyLength} $new_iterations $new_response | rbtohex)"
+          fi
+
+          echo -n "$new_k_luks" | hextorb > /crypt-ramfs/new_key
+          echo -n "$k_luks" | hextorb | ${cschange} --key-file=- /crypt-ramfs/new_key
+
+          if [ $? == 0 ]; then
+              echo -ne "$new_salt\n$new_iterations" > /crypt-storage${yubikey.storage.path}
+          else
+              echo "Warning: Could not update LUKS key, current challenge persists!"
+          fi
+
+          rm -f /crypt-ramfs/new_key
         ''}
 
-        new_challenge="$(echo -n $new_salt | openssl-wrap dgst -binary -sha512 | rbtohex)"
-
-        new_response="$(ykchalresp -${toString yubikey.slot} -x $new_challenge 2>/dev/null)"
-
-        if [ ! -z "$k_user" ]; then
-            new_k_luks="$(echo -n $k_user | pbkdf2-sha512 ${toString yubikey.keyLength} $new_iterations $new_response | rbtohex)"
-        else
-            new_k_luks="$(echo | pbkdf2-sha512 ${toString yubikey.keyLength} $new_iterations $new_response | rbtohex)"
-        fi
-
-        echo -n "$new_k_luks" | hextorb > /crypt-ramfs/new_key
-        echo -n "$k_luks" | hextorb | ${cschange} --key-file=- /crypt-ramfs/new_key
-
-        if [ $? == 0 ]; then
-            echo -ne "$new_salt\n$new_iterations" > /crypt-storage${yubikey.storage.path}
-        else
-            echo "Warning: Could not update LUKS key, current challenge persists!"
-        fi
-
-        rm -f /crypt-ramfs/new_key
         umount /crypt-storage
     }
 
@@ -695,6 +698,12 @@ in
                   description = "Length of the LUKS slot key derived with PBKDF2 in byte.";
                 };
 
+                renewKey = mkOption {
+                  default = true;
+                  type = types.bool;
+                  description = "Whether to regenerate a new LUKS key in the header (true), or do not regenerate it (false).";
+                };
+
                 iterationStep = mkOption {
                   default = 0;
                   type = types.int;
