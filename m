From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] nixosTests.systemd-initrd-luks-password: mount the host Nix store
Date: Thu, 25 May 2023 17:13:18 +0000
Message-ID: <234030.patch.bbfedea0a147@nixpkgs.nixlore.dev>
In-Reply-To: <234030@nixpkgs.nixlore.dev>
References: <234030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234030/commits/bbfedea0a147acc3593fe948cb5ac77fed7a0d51
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same rationale as caf6f41e2e1.
---
 nixos/tests/systemd-initrd-luks-password.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/systemd-initrd-luks-password.nix b/nixos/tests/systemd-initrd-luks-password.nix
index 2dd3f304e82a..a90a59feed6f 100644
--- a/nixos/tests/systemd-initrd-luks-password.nix
+++ b/nixos/tests/systemd-initrd-luks-password.nix
@@ -6,6 +6,8 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
     virtualisation = {
       emptyDiskImages = [ 512 512 ];
       useBootLoader = true;
+      # Booting off the encrypted disk requires an available init script
+      mountHostNixStore = true;
       useEFIBoot = true;
     };
     boot.loader.systemd-boot.enable = true;
