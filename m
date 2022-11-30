From: "Juuso Haavisto" <juuso@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/initrd-network: support for in-kernel DHCP
Date: Wed, 30 Nov 2022 13:31:46 +0000
Message-ID: <203750.patch.b0da67c90b68@nixpkgs.nixlore.dev>
In-Reply-To: <203750@nixpkgs.nixlore.dev>
References: <203750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203750/commits/b0da67c90b68d613826581e76a99d6ca8734a879
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/initrd-network.nix    | 2 ++
 pkgs/os-specific/linux/kernel/common-config.nix | 5 ++++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
index 86a0b204e694..99af8be43fd8 100644
--- a/nixos/modules/system/boot/initrd-network.nix
+++ b/nixos/modules/system/boot/initrd-network.nix
@@ -73,6 +73,8 @@ in
 
     boot.initrd.kernelModules = [ "af_packet" ];
 
+    boot.kernelParams = mkIf config.networking.useDHCP [ "ip=dhcp" ];
+
   };
 
 }
diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index cdd73b3b85ca..5c5ce7146b92 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -284,7 +284,10 @@ let
     networking = {
       NET = yes;
       IP_ADVANCED_ROUTER = yes;
-      IP_PNP = no;
+      IP_PNP = yes;
+      IP_PNP_BOOTP = yes;
+      IP_PNP_DHCP = yes;
+      IP_PNP_RARP = yes;
       IP_ROUTE_MULTIPATH = yes;
       IP_VS_PROTO_TCP = yes;
       IP_VS_PROTO_UDP = yes;
