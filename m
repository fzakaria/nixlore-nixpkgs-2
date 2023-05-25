From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] nixosTests.systemd-initrd-swraid: mount the host Nix store
Date: Thu, 25 May 2023 17:13:15 +0000
Message-ID: <234030.patch.db811f12eb53@nixpkgs.nixlore.dev>
In-Reply-To: <234030@nixpkgs.nixlore.dev>
References: <234030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234030/commits/db811f12eb5393c4a1113139713d4a4937209c22
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same rationale as caf6f41e2e1.
---
 nixos/tests/systemd-initrd-swraid.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/systemd-initrd-swraid.nix b/nixos/tests/systemd-initrd-swraid.nix
index d201ba99a204..0d5a1c6354d0 100644
--- a/nixos/tests/systemd-initrd-swraid.nix
+++ b/nixos/tests/systemd-initrd-swraid.nix
@@ -6,6 +6,8 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
     virtualisation = {
       emptyDiskImages = [ 512 512 ];
       useBootLoader = true;
+      # Booting off the RAID requires an available init script
+      mountHostNixStore = true;
       useEFIBoot = true;
     };
     boot.loader.systemd-boot.enable = true;
