From: "kfollesdal" <kristoffer.follesdal@bkk.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/virtualisation/azure-common: add auto resize of os disk
Date: Mon, 08 Mar 2021 08:54:59 +0000
Message-ID: <115391.patch.831dbf4e0a8c@nixpkgs.nixlore.dev>
In-Reply-To: <115391@nixpkgs.nixlore.dev>
References: <115391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115391/commits/831dbf4e0a8ce8d1b4d2830ead35461aba4a72ac
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment os disk do not automatically expand in Azure. This commit
fixes this so os disk expands to whole disk when created or changed.
---
 nixos/modules/virtualisation/azure-common.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/azure-common.nix b/nixos/modules/virtualisation/azure-common.nix
index 8efa177e30d1..dc7853b95032 100644
--- a/nixos/modules/virtualisation/azure-common.nix
+++ b/nixos/modules/virtualisation/azure-common.nix
@@ -21,7 +21,11 @@ with lib;
   # way to select them anyway.
   boot.loader.grub.configurationLimit = 0;
 
-  fileSystems."/".device = "/dev/disk/by-label/nixos";
+  fileSystems."/" = {
+    device = "/dev/disk/by-label/nixos";
+    fsType = "ext4";
+    autoResize = true;
+  };
 
   # Allow root logins only using the SSH key that the user specified
   # at instance creation time, ping client connections to avoid timeouts
