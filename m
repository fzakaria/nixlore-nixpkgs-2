From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/31] Add pin source
Date: Tue, 07 Dec 2021 04:25:04 +0000
Message-ID: <149241.patch.4a7d8058021e@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241/commits/4a7d8058021e95a2325fc6bf72544c8ec0101b6f
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 556ba36bc163..304206e5aadf 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -418,10 +418,8 @@ let
       ''}
 
       ${optionalString (luks.fido2Support && (dev.fido2.credential != null)) ''
-
       open_with_hardware() {
         local passsphrase
-
           ${if dev.fido2.passwordLess then ''
             export passphrase=""
           '' else ''
@@ -433,7 +431,10 @@ let
             echo "Please move your mouse to create needed randomness."
           ''}
             echo "Waiting for your FIDO2 device..."
-            fido2luks open --pin ${dev.device} ${dev.name} ${dev.fido2.credential} --await-dev ${toString dev.fido2.gracePeriod} --salt string:$passphrase
+
+            cryptsetup-askpass
+
+            fido2luks open ${dev.device} ${dev.name} ${dev.fido2.credential} --pin-source=/crypt-ramfs/passphrase --await-dev ${toString dev.fido2.gracePeriod} --salt string:$passphrase
           if [ $? -ne 0 ]; then
             echo "No FIDO2 key found, falling back to normal open procedure"
             open_normally
