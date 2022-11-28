From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] nixos/netboot: set `system.stateVersion`
Date: Mon, 28 Nov 2022 07:53:16 +0000
Message-ID: <203415.patch.472a2d3ad0db@nixpkgs.nixlore.dev>
In-Reply-To: <203415@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415/commits/472a2d3ad0dbe2a2eebc48912620cc0f2f873701
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches `installation-cd-base.nix` and avoids a warning.
---
 nixos/modules/installer/netboot/netboot.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
index 03bb529cd851..d1fc5c4466e4 100644
--- a/nixos/modules/installer/netboot/netboot.nix
+++ b/nixos/modules/installer/netboot/netboot.nix
@@ -146,6 +146,7 @@ with lib;
         ${config.nix.package}/bin/nix-env -p /nix/var/nix/profiles/system --set /run/current-system
       '';
 
+    system.stateVersion = lib.mkDefault lib.trivial.release;
   };
 
 }
