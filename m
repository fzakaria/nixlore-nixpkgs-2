From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/31] Read pin directly
Date: Tue, 07 Dec 2021 04:25:05 +0000
Message-ID: <149241.patch.926bdaddb804@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241/commits/926bdaddb8040c13f7e8f977346e67abc4097c7c
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 304206e5aadf..f608e65a15d9 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -432,9 +432,12 @@ let
           ''}
             echo "Waiting for your FIDO2 device..."
 
-            cryptsetup-askpass
-
+            echo -n "Pin for Fido2 key: "
+            pin=
+            IFS= read -t 1 -r pin
+            echo -n "$pin" > /crypt-ramfs/passphrase
             fido2luks open ${dev.device} ${dev.name} ${dev.fido2.credential} --pin-source=/crypt-ramfs/passphrase --await-dev ${toString dev.fido2.gracePeriod} --salt string:$passphrase
+            rm /crypt-ramfs/passphrase
           if [ $? -ne 0 ]; then
             echo "No FIDO2 key found, falling back to normal open procedure"
             open_normally
