From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/initrd-network-sshd: fix using a real initrd secrets implementation
Date: Sun, 28 Jun 2020 23:11:44 +0000
Message-ID: <91744.patch.05e073dfee93@nixpkgs.nixlore.dev>
In-Reply-To: <91744@nixpkgs.nixlore.dev>
References: <91744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91744/commits/05e073dfee9306ef1ee325d5343fe9429405ea93
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, the test did not use a bootloader, but was still configured to use
GRUB, which did not have an initrd secrets implementation, so the secrets were
stored in the Nix store. Now that GRUB has a initrd secrets implementation, we
need to use a bootloader in the VM so the secrets get copied correctly.
---
 nixos/tests/initrd-network-ssh/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/initrd-network-ssh/default.nix b/nixos/tests/initrd-network-ssh/default.nix
index 017de6882081..bb2ba917e9a8 100644
--- a/nixos/tests/initrd-network-ssh/default.nix
+++ b/nixos/tests/initrd-network-ssh/default.nix
@@ -19,7 +19,10 @@ import ../make-test-python.nix ({ lib, ... }:
             enable = true;
             authorizedKeys = [ (readFile ./id_ed25519.pub) ];
             port = 22;
-            hostKeys = [ ./ssh_host_ed25519_key ];
+            # Key must be copied to the store for this test so that it is
+            # available when the bootloader is installed. DO NOT do this in a
+            # real config, as it will leak the key into the store.
+            hostKeys = [ "${./ssh_host_ed25519_key}" ];
           };
         };
         boot.initrd.preLVMCommands = ''
@@ -30,6 +33,7 @@ import ../make-test-python.nix ({ lib, ... }:
             sleep 1
           done
         '';
+        virtualisation.useBootLoader = true;
       };
 
     client =
