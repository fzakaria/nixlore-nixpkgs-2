From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] nixosTests.systemd-initrd-btrfs-raid: mount the host Nix store
Date: Thu, 08 Jun 2023 16:21:04 +0000
Message-ID: <236692.patch.0d0b88f40abe@nixpkgs.nixlore.dev>
In-Reply-To: <236692@nixpkgs.nixlore.dev>
References: <236692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236692/commits/0d0b88f40abe9e2087926333de67fd74ea9ff6a0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same rationale as caf6f41e2e1.

(cherry picked from commit 955a77e1c4ad08c1b5952718d1ef16b8bbbdbd60)
---
 nixos/tests/systemd-initrd-btrfs-raid.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/systemd-initrd-btrfs-raid.nix b/nixos/tests/systemd-initrd-btrfs-raid.nix
index c9cdf0060b1b..9196033789cb 100644
--- a/nixos/tests/systemd-initrd-btrfs-raid.nix
+++ b/nixos/tests/systemd-initrd-btrfs-raid.nix
@@ -6,6 +6,8 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
     virtualisation = {
       emptyDiskImages = [ 512 512 ];
       useBootLoader = true;
+      # Booting off the BTRFS RAID requires an available init script from the Nix store
+      mountHostNixStore = true;
       useEFIBoot = true;
     };
     boot.loader.systemd-boot.enable = true;
