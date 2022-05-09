From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] nixos/tests/bootspec: add EFI support for GRUB test
Date: Mon, 09 May 2022 19:16:47 +0000
Message-ID: <172237.patch.aac4134f430f@nixpkgs.nixlore.dev>
In-Reply-To: <172237@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237/commits/aac4134f430fb15386a174c6556ca0116616d2ea
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/bootspec.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/bootspec.nix b/nixos/tests/bootspec.nix
index 0d37d0e56574..13360bb1eaa2 100644
--- a/nixos/tests/bootspec.nix
+++ b/nixos/tests/bootspec.nix
@@ -19,6 +19,7 @@ let
   uefi = {
     virtualisation.useEFIBoot = true;
     boot.loader.efi.canTouchEfiVariables = true;
+    boot.loader.grub.efiSupport = true;
     environment.systemPackages = [ pkgs.efibootmgr ];
   };
   standard = {
