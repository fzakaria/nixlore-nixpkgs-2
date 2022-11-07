From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests: bump EFI boot partition sizes: 60MB -> 120MB
Date: Mon, 07 Nov 2022 10:29:15 +0000
Message-ID: <200004.patch.dc9b10da4260@nixpkgs.nixlore.dev>
In-Reply-To: <200004@nixpkgs.nixlore.dev>
References: <200004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200004/commits/dc9b10da42603482b3e1e5a0009865020fef85bd
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemd-boot.nix                 | 1 +
 nixos/tests/systemd-initrd-btrfs-raid.nix    | 1 +
 nixos/tests/systemd-initrd-luks-fido2.nix    | 1 +
 nixos/tests/systemd-initrd-luks-keyfile.nix  | 1 +
 nixos/tests/systemd-initrd-luks-password.nix | 1 +
 nixos/tests/systemd-initrd-luks-tpm2.nix     | 1 +
 nixos/tests/systemd-initrd-swraid.nix        | 1 +
 7 files changed, 7 insertions(+)

diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 039e6bdd9d5a..a06628b795d6 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -10,6 +10,7 @@ let
   common = {
     virtualisation.useBootLoader = true;
     virtualisation.useEFIBoot = true;
+    virtualisation.bootPartitionSize = 120;
     boot.loader.systemd-boot.enable = true;
     boot.loader.efi.canTouchEfiVariables = true;
     environment.systemPackages = [ pkgs.efibootmgr ];
diff --git a/nixos/tests/systemd-initrd-btrfs-raid.nix b/nixos/tests/systemd-initrd-btrfs-raid.nix
index 40fd2d4dc611..8f8ca53e53a6 100644
--- a/nixos/tests/systemd-initrd-btrfs-raid.nix
+++ b/nixos/tests/systemd-initrd-btrfs-raid.nix
@@ -4,6 +4,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
   nodes.machine = { pkgs, ... }: {
     # Use systemd-boot
     virtualisation = {
+      bootPartitionSize = 120;
       emptyDiskImages = [ 512 512 ];
       useBootLoader = true;
       useEFIBoot = true;
diff --git a/nixos/tests/systemd-initrd-luks-fido2.nix b/nixos/tests/systemd-initrd-luks-fido2.nix
index 133e552a3dc9..0138af6e9064 100644
--- a/nixos/tests/systemd-initrd-luks-fido2.nix
+++ b/nixos/tests/systemd-initrd-luks-fido2.nix
@@ -4,6 +4,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
   nodes.machine = { pkgs, config, ... }: {
     # Use systemd-boot
     virtualisation = {
+      bootPartitionSize = 120;
       emptyDiskImages = [ 512 ];
       useBootLoader = true;
       useEFIBoot = true;
diff --git a/nixos/tests/systemd-initrd-luks-keyfile.nix b/nixos/tests/systemd-initrd-luks-keyfile.nix
index 25c0c5bd866d..ab7e356762a7 100644
--- a/nixos/tests/systemd-initrd-luks-keyfile.nix
+++ b/nixos/tests/systemd-initrd-luks-keyfile.nix
@@ -12,6 +12,7 @@ in {
   nodes.machine = { pkgs, ... }: {
     # Use systemd-boot
     virtualisation = {
+      bootPartitionSize = 120;
       emptyDiskImages = [ 512 ];
       useBootLoader = true;
       useEFIBoot = true;
diff --git a/nixos/tests/systemd-initrd-luks-password.nix b/nixos/tests/systemd-initrd-luks-password.nix
index e8e651f7b35f..afff885a653d 100644
--- a/nixos/tests/systemd-initrd-luks-password.nix
+++ b/nixos/tests/systemd-initrd-luks-password.nix
@@ -4,6 +4,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
   nodes.machine = { pkgs, ... }: {
     # Use systemd-boot
     virtualisation = {
+      bootPartitionSize = 120;
       emptyDiskImages = [ 512 512 ];
       useBootLoader = true;
       useEFIBoot = true;
diff --git a/nixos/tests/systemd-initrd-luks-tpm2.nix b/nixos/tests/systemd-initrd-luks-tpm2.nix
index 085088d2ee25..b4641007c874 100644
--- a/nixos/tests/systemd-initrd-luks-tpm2.nix
+++ b/nixos/tests/systemd-initrd-luks-tpm2.nix
@@ -4,6 +4,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
   nodes.machine = { pkgs, ... }: {
     # Use systemd-boot
     virtualisation = {
+      bootPartitionSize = 120;
       emptyDiskImages = [ 512 ];
       useBootLoader = true;
       useEFIBoot = true;
diff --git a/nixos/tests/systemd-initrd-swraid.nix b/nixos/tests/systemd-initrd-swraid.nix
index 28a0fb3192ae..20d5cb1e0e34 100644
--- a/nixos/tests/systemd-initrd-swraid.nix
+++ b/nixos/tests/systemd-initrd-swraid.nix
@@ -4,6 +4,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
   nodes.machine = { pkgs, ... }: {
     # Use systemd-boot
     virtualisation = {
+      bootPartitionSize = 120;
       emptyDiskImages = [ 512 512 ];
       useBootLoader = true;
       useEFIBoot = true;
