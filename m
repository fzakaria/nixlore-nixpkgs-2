From: "Matthew Leach" <matthew@mattleach.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: boot: luks: add option fido2NeedsPIN
Date: Sat, 28 Jan 2023 07:57:33 +0000
Message-ID: <213104.patch.12a330cf304f@nixpkgs.nixlore.dev>
In-Reply-To: <213104@nixpkgs.nixlore.dev>
References: <213104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213104/commits/12a330cf304f7480f696d579f56f3338275908fe
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some FIDO2 keys are pin protected but don't provide a facility for PIN
entry on the device. Instead a PIN can be provided by the user via the
keyboard to unlock the device. Add a new option that allows the `--pin`
option to be passed to `fido2luks` for entering the PIN on boot.
---
 nixos/modules/system/boot/luksroot.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 03d03cb348e8..2d11ff5b70b0 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -434,7 +434,7 @@ let
           echo "Please move your mouse to create needed randomness."
         ''}
           echo "Waiting for your FIDO2 device..."
-          fido2luks open${optionalString dev.allowDiscards " --allow-discards"} ${dev.device} ${dev.name} "${builtins.concatStringsSep "," fido2luksCredentials}" --await-dev ${toString dev.fido2.gracePeriod} --salt string:$passphrase
+          fido2luks open${optionalString dev.allowDiscards " --allow-discards"} ${optionalString luks.fido2NeedsPIN "--pin"} ${dev.device} ${dev.name} "${builtins.concatStringsSep "," fido2luksCredentials}" --await-dev ${toString dev.fido2.gracePeriod} --salt string:$passphrase
         if [ $? -ne 0 ]; then
           echo "No FIDO2 key found, falling back to normal open procedure"
           open_normally
@@ -867,6 +867,13 @@ in
       '';
     };
 
+    boot.initrd.luks.fido2NeedsPIN = mkOption {
+      default = false;
+      type = types.bool;
+      description = lib.mdDoc ''
+        Whether the FIDO2 key requires a PIN to be unlocked.
+      '';
+    };
   };
 
   config = mkIf (luks.devices != {} || luks.forceLuksSupportInInitrd) {
