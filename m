From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/31] Don't remove pin from ramfs
Date: Tue, 07 Dec 2021 04:25:17 +0000
Message-ID: <149241.patch.7d29f801e0d1@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241/commits/7d29f801e0d1fc5fd1f732ba12b1d993c3780859
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep Fido2 device's pin in ramfs for a potential usage of the pin with
other luks devices (e.g. when `boot.initrd.luks.reusePassphrases` is
used.
---
 nixos/modules/system/boot/luksroot.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 24e053da11c3..defd8c546626 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -459,7 +459,6 @@ let
             fido2luks open ${dev.device} ${dev.name} ${dev.fido2.credential} \
               ${optionalString dev.fido2.askForPin "--pin --pin-source=/crypt-ramfs/passphrase"} \
               --await-dev ${toString dev.fido2.gracePeriod} --salt string:$passphrase
-            ${optionalString dev.fido2.askForPin "rm /crypt-ramfs/passphrase"}
         if [ $? -ne 0 ]; then
           echo "No FIDO2 key found, falling back to normal open procedure"
           open_normally
