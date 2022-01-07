From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/luksroot: Add unlock FIDO2 authenticator
Date: Fri, 07 Jan 2022 19:23:06 +0000
Message-ID: <153885.patch.091417f81c4b@nixpkgs.nixlore.dev>
In-Reply-To: <153885@nixpkgs.nixlore.dev>
References: <153885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153885/commits/091417f81c4b07e3e874aaa595db843c266d801d
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index f0d3170dc5ac..097805c33f93 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -432,7 +432,7 @@ let
           echo "Please move your mouse to create needed randomness."
         ''}
           echo "Waiting for your FIDO2 device..."
-          fido2luks open ${dev.device} ${dev.name} ${dev.fido2.credential} --await-dev ${toString dev.fido2.gracePeriod} --salt string:$passphrase
+          setsid cttyhack fido2luks open ${dev.device} ${dev.name} ${dev.fido2.credential} ${optionalString dev.fido2.unlockAuthenticator "--pin"} --await-dev ${toString dev.fido2.gracePeriod} --salt string:$passphrase
         if [ $? -ne 0 ]; then
           echo "No FIDO2 key found, falling back to normal open procedure"
           open_normally
@@ -699,6 +699,14 @@ in
                 Enable only when your device is PIN protected, such as <link xlink:href="https://trezor.io/">Trezor</link>.
               '';
             };
+
+            unlockAuthenticator = mkOption {
+              default = false;
+              type = types.bool;
+              description = ''
+                Request a pin to unlock the authenticator
+              '';
+            };
           };
 
           yubikey = mkOption {
