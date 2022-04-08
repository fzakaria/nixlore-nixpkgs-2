From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] openstack-config: make the expandOnBoot option default to `all`
Date: Fri, 08 Apr 2022 17:22:13 +0000
Message-ID: <167902.patch.d3aff5fa3cb1@nixpkgs.nixlore.dev>
In-Reply-To: <167902@nixpkgs.nixlore.dev>
References: <167902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167902/commits/d3aff5fa3cb1ecd9d339e3801373ec3cca0057e4
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/openstack-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/openstack-config.nix b/nixos/modules/virtualisation/openstack-config.nix
index c5c832fb8105..f7806228c653 100644
--- a/nixos/modules/virtualisation/openstack-config.nix
+++ b/nixos/modules/virtualisation/openstack-config.nix
@@ -50,7 +50,7 @@ in
       terminal_input console serial
     '';
 
-    services.zfs.expandOnBoot = mkIf cfg.zfs.enable "all";
+    services.zfs.expandOnBoot = mkIf cfg.zfs.enable (lib.mkDefault "all");
     boot.zfs.devNodes = mkIf cfg.zfs.enable "/dev/";
 
     # Allow root logins
