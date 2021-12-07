From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/31] Remove Fido2 pin if not going to be reused
Date: Tue, 07 Dec 2021 04:25:20 +0000
Message-ID: <149241.patch.56ba4c86101d@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241/commits/56ba4c86101d3227d434076995a97a35aca7415d
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index defd8c546626..d85219a5a76d 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -460,9 +460,13 @@ let
               ${optionalString dev.fido2.askForPin "--pin --pin-source=/crypt-ramfs/passphrase"} \
               --await-dev ${toString dev.fido2.gracePeriod} --salt string:$passphrase
         if [ $? -ne 0 ]; then
+          rm -f /crypt-ramfs/passphrase
           echo "No FIDO2 key found, falling back to normal open procedure"
           open_normally
         fi
+        ${if !luks.reusePassphrases then ''
+          rm -f /crypt-ramfs/passphrase
+        ''}
     }
     ''}
 
