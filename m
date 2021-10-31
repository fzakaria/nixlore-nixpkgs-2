From: "Peter Willemsen" <peter@codebuffet.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Sun, 31 Oct 2021 11:42:14 +0000
Message-ID: <143981.patch.2d1f5b938f1b@nixpkgs.nixlore.dev>
In-Reply-To: <143981@nixpkgs.nixlore.dev>
References: <143981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143981/commits/2d1f5b938f1b5a7269f31deea6dbd4092ce76a21
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These suggestions make the code cleaner, doesn't change any behaviour.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/system/boot/luksroot.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index b09fc14d3a40..ed54648cbb19 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -148,10 +148,9 @@ let
            + optionalString (dev.header != null) " --header=${dev.header}";
     cschange = "cryptsetup luksChangeKey ${dev.device} ${optionalString (dev.header != null) "--header=${dev.header}"}";
     fifo_tmp_fido_pin = "/dev/temporary_fido_pin";
-    f2lopen = "fido2luks open ${dev.device} ${dev.name}"
-              + " ${dev.fido2.credential}"
-              + optionalString dev.fido2.requiresPin " --pin --pin-source ${fifo_tmp_fido_pin}"
-              + " --await-dev ${toString dev.fido2.gracePeriod}";
+    f2lopen = "fido2luks open ${dev.device} ${dev.name} ${dev.fido2.credential}"
+      + optionalString dev.fido2.requiresPin " --pin --pin-source ${fifo_tmp_fido_pin}"
+      + " --await-dev ${toString dev.fido2.gracePeriod}";
   in ''
     # Wait for luksRoot (and optionally keyFile and/or header) to appear, e.g.
     # if on a USB drive.
@@ -435,11 +434,9 @@ let
           echo "On systems with Linux Kernel < 5.4, it might take a while to initialize the CRNG, you might want to use linuxPackages_latest."
           echo "Please move your mouse to create needed randomness."
         ''}
-        ${if dev.fido2.requiresPin then ''
+        ${lib.optionalString dev.fido2.requiresPin ''
           mkfifo ${fifo_tmp_fido_pin}
           read -rsp "FIDO2 pin for ${dev.device}: " fido_pin
-        '' else ''
-          # Dont make a fifo queue or ask for pin since no pin entry is required
         ''}
           echo "Waiting for your FIDO2 device..."
           ${f2lopen} --salt string:$passphrase &
