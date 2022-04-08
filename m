From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] openstack-image-zfs: don't support vpc type, default to qcow2
Date: Fri, 08 Apr 2022 17:22:08 +0000
Message-ID: <167902.patch.1c0b76b5c447@nixpkgs.nixlore.dev>
In-Reply-To: <167902@nixpkgs.nixlore.dev>
References: <167902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167902/commits/1c0b76b5c447ff0879ae5e57fa8af0cb5639bdd8
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/openstack/openstack-image-zfs.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix b/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix
index dbd088e04141..714b24a9e046 100644
--- a/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix
+++ b/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix
@@ -27,8 +27,8 @@ in
     };
 
     format = mkOption {
-      type = types.enum [ "raw" "qcow2" "vpc" ];
-      default = "vpc";
+      type = types.enum [ "raw" "qcow2" ];
+      default = "qcow2";
       description = "The image format to output";
     };
   };
