From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] nixos/tests/hibernate: if using grub, enable grub
Date: Sun, 01 May 2022 15:25:50 +0000
Message-ID: <171149.patch.2fed7ba25928@nixpkgs.nixlore.dev>
In-Reply-To: <171149@nixpkgs.nixlore.dev>
References: <171149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171149/commits/2fed7ba25928421c4bbe15f03d28b45481c247e5
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/hibernate.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/hibernate.nix b/nixos/tests/hibernate.nix
index 7a4b331169a3..1fba3a1b042f 100644
--- a/nixos/tests/hibernate.nix
+++ b/nixos/tests/hibernate.nix
@@ -20,6 +20,7 @@ let
 
     hardware.enableAllFirmware = mkForce false;
     documentation.nixos.enable = false;
+    boot.loader.grub.enable = true;
     boot.loader.grub.device = "/dev/vda";
 
     systemd.services.backdoor.conflicts = [ "sleep.target" ];
