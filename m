From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] nixosTests.initrd-luks-empty-passphrase: mount the host nix store
Date: Thu, 08 Jun 2023 16:21:03 +0000
Message-ID: <236692.patch.e5fa0d405d08@nixpkgs.nixlore.dev>
In-Reply-To: <236692@nixpkgs.nixlore.dev>
References: <236692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236692/commits/e5fa0d405d08274c7e505a16ad2b1462fb041844
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary because this test relies on switching the root fs to an empty one which
does not have a Nix store available in stage 1, therefore, we have to make this test
host-store only.

A better fix in the long term is to evaluate whether this is worth to enable a proper
Nix store image for it with EROFS?

(cherry picked from commit caf6f41e2e1b05525e127f5ab5eb2c335ae40a91)
---
 nixos/tests/initrd-luks-empty-passphrase.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/initrd-luks-empty-passphrase.nix b/nixos/tests/initrd-luks-empty-passphrase.nix
index d2805f2f1734..521456e7e0b2 100644
--- a/nixos/tests/initrd-luks-empty-passphrase.nix
+++ b/nixos/tests/initrd-luks-empty-passphrase.nix
@@ -18,6 +18,11 @@ in {
       emptyDiskImages = [ 512 ];
       useBootLoader = true;
       useEFIBoot = true;
+      # This requires to have access
+      # to a host Nix store as
+      # the new root device is /dev/vdb
+      # an empty 512MiB drive, containing no Nix store.
+      mountHostNixStore = true;
     };
 
     boot.loader.systemd-boot.enable = true;
