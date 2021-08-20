From: "Your Name" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] NixOS AWS AMI: Configure Grub's serial console
Date: Fri, 20 Aug 2021 18:03:00 +0000
Message-ID: <134981.patch.54aa35d40e85@nixpkgs.nixlore.dev>
In-Reply-To: <134981@nixpkgs.nixlore.dev>
References: <134981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134981/commits/54aa35d40e8514ab26a1334bc71ac1bf03528e7f
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See:

* https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/enhanced-networking-os.html
* https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/grub.html
---
 nixos/modules/virtualisation/amazon-image.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index 6bdc661d9964..1f3b4c3709aa 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -64,6 +64,11 @@ in
     boot.loader.grub.efiSupport = cfg.efi;
     boot.loader.grub.efiInstallAsRemovable = cfg.efi;
     boot.loader.timeout = 1;
+    boot.loader.grub.extraConfig = ''
+      serial --unit=0 --speed=115200 --word=8 --parity=no --stop=1
+      terminal_output console serial
+      terminal_input console serial
+    '';
 
     boot.initrd.network.enable = true;
 
