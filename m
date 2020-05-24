From: "Puck Meerburg" <puck@puck.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/luksroot: Use new stage-1 password hooks
Date: Sun, 24 May 2020 16:18:58 +0000
Message-ID: <88789.patch.74e90f349898@nixpkgs.nixlore.dev>
In-Reply-To: <88789@nixpkgs.nixlore.dev>
References: <88789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88789/commits/74e90f349898670dbbb7ab3efbebb12802c059e0
X-GitHub-Login: puckipedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows for entering passwords inside plymouth.
---
 nixos/modules/system/boot/luksroot.nix | 40 ++++----------------------
 1 file changed, 6 insertions(+), 34 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 31f1e22cda32..92ba79b2bed3 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -157,19 +157,15 @@ let
         local passphrase
 
         while true; do
-            echo -n "Passphrase for ${device}: "
             passphrase=
             while true; do
                 if [ -e /crypt-ramfs/passphrase ]; then
-                    echo "reused"
+                    echo "Passphrase for ${device}: reused"
                     passphrase=$(cat /crypt-ramfs/passphrase)
                     break
                 else
-                    # ask cryptsetup-askpass
                     echo -n "${device}" > /crypt-ramfs/device
-
-                    # and try reading it from /dev/console with a timeout
-                    IFS= read -t 1 -r passphrase
+                    passphrase="$(askPassword "Passphrase for ${device}: ")"
                     if [ -n "$passphrase" ]; then
                        ${if luks.reusePassphrases then ''
                          # remember it for the next device
@@ -253,9 +249,7 @@ let
 
         for try in $(seq 3); do
             ${optionalString yubikey.twoFactor ''
-            echo -n "Enter two-factor passphrase: "
-            read -r k_user
-            echo
+            k_user="$(askPassword "Enter two-factor passphrase: ")"
             ''}
 
             if [ ! -z "$k_user" ]; then
@@ -336,16 +330,15 @@ let
         gpg --card-status > /dev/null 2> /dev/null
 
         for try in $(seq 3); do
-            echo -n "PIN for GPG Card associated with device ${device}: "
             pin=
             while true; do
                 if [ -e /crypt-ramfs/passphrase ]; then
-                    echo "reused"
+                    echo "PIN for GPG Card associated with device ${device}: reused"
                     pin=$(cat /crypt-ramfs/passphrase)
                     break
                 else
                     # and try reading it from /dev/console with a timeout
-                    IFS= read -t 1 -r pin
+                    pin="$(askPassword "PIN for GPG Card associated with device ${device}: ")"
                     if [ -n "$pin" ]; then
                        ${if luks.reusePassphrases then ''
                          # remember it for the next device
@@ -396,8 +389,7 @@ let
         ${if fido2.passwordLess then ''
           export passphrase=""
         '' else ''
-          read -rsp "FIDO2 salt for ${device}: " passphrase
-          echo
+          passphrase="$(askPassword "FIDO2 salt for ${device}: ")"
         ''}
         ${optionalString (lib.versionOlder kernelPackages.kernel.version "5.4") ''
           echo "On systems with Linux Kernel < 5.4, it might take a while to initialize the CRNG, you might want to use linuxPackages_latest."
@@ -419,24 +411,6 @@ let
     ''}
   '';
 
-  askPass = pkgs.writeScriptBin "cryptsetup-askpass" ''
-    #!/bin/sh
-
-    ${commonFunctions}
-
-    while true; do
-        wait_target "luks" /crypt-ramfs/device 10 "LUKS to request a passphrase" || die "Passphrase is not requested now"
-        device=$(cat /crypt-ramfs/device)
-
-        echo -n "Passphrase for $device: "
-        IFS= read -rs passphrase
-        echo
-
-        rm /crypt-ramfs/device
-        echo -n "$passphrase" > /crypt-ramfs/passphrase
-    done
-  '';
-
   preLVM = filterAttrs (n: v: v.preLVM) luks.devices;
   postLVM = filterAttrs (n: v: !v.preLVM) luks.devices;
 
@@ -797,8 +771,6 @@ in
     # copy the cryptsetup binary and it's dependencies
     boot.initrd.extraUtilsCommands = ''
       copy_bin_and_libs ${pkgs.cryptsetup}/bin/cryptsetup
-      copy_bin_and_libs ${askPass}/bin/cryptsetup-askpass
-      sed -i s,/bin/sh,$out/bin/sh, $out/bin/cryptsetup-askpass
 
       ${optionalString luks.yubikeySupport ''
         copy_bin_and_libs ${pkgs.yubikey-personalization}/bin/ykchalresp
