From: "Peter Willemsen" <peter@codebuffet.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] (nixos/luksroot): added requiresPin option for fido2luks. Fido2luks cant work on its own without a tty, using read and named pipes to safely pass on the pin
Date: Sun, 31 Oct 2021 11:42:13 +0000
Message-ID: <143981.patch.61d27441df00@nixpkgs.nixlore.dev>
In-Reply-To: <143981@nixpkgs.nixlore.dev>
References: <143981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143981/commits/61d27441df0017612105ccad1f46bc3fe096b0f8
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 27 ++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index f0d3170dc5ac..b09fc14d3a40 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -147,6 +147,11 @@ let
            + optionalString dev.bypassWorkqueues " --perf-no_read_workqueue --perf-no_write_workqueue"
            + optionalString (dev.header != null) " --header=${dev.header}";
     cschange = "cryptsetup luksChangeKey ${dev.device} ${optionalString (dev.header != null) "--header=${dev.header}"}";
+    fifo_tmp_fido_pin = "/dev/temporary_fido_pin";
+    f2lopen = "fido2luks open ${dev.device} ${dev.name}"
+              + " ${dev.fido2.credential}"
+              + optionalString dev.fido2.requiresPin " --pin --pin-source ${fifo_tmp_fido_pin}"
+              + " --await-dev ${toString dev.fido2.gracePeriod}";
   in ''
     # Wait for luksRoot (and optionally keyFile and/or header) to appear, e.g.
     # if on a USB drive.
@@ -420,7 +425,6 @@ let
 
     open_with_hardware() {
       local passsphrase
-
         ${if dev.fido2.passwordLess then ''
           export passphrase=""
         '' else ''
@@ -430,9 +434,22 @@ let
         ${optionalString (lib.versionOlder kernelPackages.kernel.version "5.4") ''
           echo "On systems with Linux Kernel < 5.4, it might take a while to initialize the CRNG, you might want to use linuxPackages_latest."
           echo "Please move your mouse to create needed randomness."
+        ''}
+        ${if dev.fido2.requiresPin then ''
+          mkfifo ${fifo_tmp_fido_pin}
+          read -rsp "FIDO2 pin for ${dev.device}: " fido_pin
+        '' else ''
+          # Dont make a fifo queue or ask for pin since no pin entry is required
         ''}
           echo "Waiting for your FIDO2 device..."
-          fido2luks open ${dev.device} ${dev.name} ${dev.fido2.credential} --await-dev ${toString dev.fido2.gracePeriod} --salt string:$passphrase
+          ${f2lopen} --salt string:$passphrase &
+          f2lopen_pid=$!
+          echo -n $fido_pin > ${fifo_tmp_fido_pin}
+          # Clean up after ourselves
+          unset fido_pin
+          rm ${fifo_tmp_fido_pin}
+          # Wait for the key to open the disk
+          wait $f2lopen_pid
         if [ $? -ne 0 ]; then
           echo "No FIDO2 key found, falling back to normal open procedure"
           open_normally
@@ -684,6 +701,12 @@ in
               description = "The FIDO2 credential ID.";
             };
 
+            requiresPin = mkOption {
+              default = false;
+              type = types.bool;
+              description = "If the device requires a pin number (Yubikey, Trezor), set this to true.";
+            };
+
             gracePeriod = mkOption {
               default = 10;
               type = types.int;
