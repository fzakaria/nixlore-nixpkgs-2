From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/luksroot: ignore redundant fallbackToPassword
Date: Thu, 13 Oct 2022 03:03:08 +0000
Message-ID: <195758.patch.dc39ffdc4dc7@nixpkgs.nixlore.dev>
In-Reply-To: <195758@nixpkgs.nixlore.dev>
References: <195758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195758/commits/dc39ffdc4dc7b46d3e0baa47153bef197f4ac4f2
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 06c329e006b8..a30a979f8554 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -949,9 +949,6 @@ in
           message = "boot.initrd.luks.devices.<name>.keyFileTimeout is only supported for systemd initrd";
         }
 
-        { assertion = config.boot.initrd.systemd.enable -> all (dev: !dev.fallbackToPassword) (attrValues luks.devices);
-          message = "boot.initrd.luks.devices.<name>.fallbackToPassword is implied by systemd stage 1.";
-        }
         { assertion = config.boot.initrd.systemd.enable -> all (dev: dev.preLVM) (attrValues luks.devices);
           message = "boot.initrd.luks.devices.<name>.preLVM is not used by systemd stage 1.";
         }
