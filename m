From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] openstack-image-zfs: make the generated configuration.nix valid
Date: Fri, 08 Apr 2022 17:22:11 +0000
Message-ID: <167902.patch.b4c495aeffb6@nixpkgs.nixlore.dev>
In-Reply-To: <167902@nixpkgs.nixlore.dev>
References: <167902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167902/commits/b4c495aeffb610cffd08e0000817f02742365dec
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drops the wrong expandOnBoot option (defaults to all) and mark ZFS as enabled.
---
 nixos/maintainers/scripts/openstack/openstack-image-zfs.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix b/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix
index b18b3265283f..515cc5cb38b3 100644
--- a/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix
+++ b/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix
@@ -55,8 +55,9 @@ in
 
       configFile = pkgs.writeText "configuration.nix"
         ''
-          {
-            imports = [ <nixpkgs/nixos/modules/virtualisation/openstack-config.nix> ];
+          { modulesPath, ... }: {
+            imports = [ "''${modulesPath}/virtualisation/openstack-config.nix" ];
+            openstack.zfs.enable = true;
           }
         '';
 
