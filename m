From: "Mikaela Allan" <me@mikaela.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/config/swap: check failure in swap file test
Date: Tue, 16 May 2023 14:09:34 +0000
Message-ID: <232243.patch.9b47ad6682fb@nixpkgs.nixlore.dev>
In-Reply-To: <232243@nixpkgs.nixlore.dev>
References: <232243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232243/commits/9b47ad6682fbf3ba3c6ce006a54440e0126fdf04
X-GitHub-Login: mklca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/swap-file-btrfs.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/swap-file-btrfs.nix b/nixos/tests/swap-file-btrfs.nix
index d9fcd2be1160..35b9fb4fa50a 100644
--- a/nixos/tests/swap-file-btrfs.nix
+++ b/nixos/tests/swap-file-btrfs.nix
@@ -32,6 +32,8 @@ import ./make-test-python.nix ({ lib, ... }:
 
   testScript = ''
     machine.wait_for_unit('var-swapfile.swap')
+    # Ensure the swap file creation script ran to completion without failing when creating the swap file
+    machine.fail("systemctl is-failed --quiet mkswap-var-swapfile.service")
     machine.succeed("stat --file-system --format=%T /var/swapfile | grep btrfs")
     # First run. Auto creation.
     machine.succeed("swapon --show | grep /var/swapfile")
@@ -41,6 +43,8 @@ import ./make-test-python.nix ({ lib, ... }:
 
     # Second run. Use it as-is.
     machine.wait_for_unit('var-swapfile.swap')
+    # Ensure the swap file creation script ran to completion without failing when the swap file already exists
+    machine.fail("systemctl is-failed --quiet mkswap-var-swapfile.service")
     machine.succeed("swapon --show | grep /var/swapfile")
   '';
 })
