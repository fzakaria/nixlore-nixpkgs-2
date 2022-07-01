From: =?utf-8?q?Karel_Ko=C4=8D=C3=AD?= <cynerd@email.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/system/boot/luksroot.nix: fallback on invalid keyfile
Date: Fri, 01 Jul 2022 19:38:00 +0000
Message-ID: <179836.patch.eeaad36f792f@nixpkgs.nixlore.dev>
In-Reply-To: <179836@nixpkgs.nixlore.dev>
References: <179836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179836/commits/eeaad36f792fdd41285947cd61fb96c19c083a52
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes the behavior of the
boot.initrd.luks.devices.<name>.fallbackToPassword to not only ask for
password when file is missing but also if the open fails. This covers
cases such as when invalid key file is provided or when slot is not
present in Luks for it.
---
 nixos/modules/system/boot/luksroot.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 4103a7af57cd..74f288d1391d 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -206,19 +206,18 @@ let
 
     # LUKS
     open_normally() {
-        ${if (dev.keyFile != null) then ''
+        ${optionalString (dev.keyFile != null) ''
         if wait_target "key file" ${dev.keyFile}; then
             ${csopen} --key-file=${dev.keyFile} \
               ${optionalString (dev.keyFileSize != null) "--keyfile-size=${toString dev.keyFileSize}"} \
-              ${optionalString (dev.keyFileOffset != null) "--keyfile-offset=${toString dev.keyFileOffset}"}
+              ${optionalString (dev.keyFileOffset != null) "--keyfile-offset=${toString dev.keyFileOffset}"} \
+                && return 0
         else
             ${if dev.fallbackToPassword then "echo" else "die"} "${dev.keyFile} is unavailable"
-            echo " - failing back to interactive password prompt"
-            do_open_passphrase
         fi
-        '' else ''
-        do_open_passphrase
+        echo " - failing back to interactive password prompt"
         ''}
+        do_open_passphrase
     }
 
     ${optionalString (luks.yubikeySupport && (dev.yubikey != null)) ''
@@ -654,8 +653,8 @@ in
             type = types.bool;
             description = ''
               Whether to fallback to interactive passphrase prompt if the keyfile
-              cannot be found. This will prevent unattended boot should the keyfile
-              go missing.
+              cannot be found or is unusable. This will prevent unattended boot
+              should the keyfile go missing.
             '';
           };
 
