From: "Kenny MacDermid" <kenny@macdermid.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "nixos/fwupd: enable udisks2"
Date: Wed, 17 Aug 2022 17:51:42 +0000
Message-ID: <187153.patch.7b0b92f5a99b@nixpkgs.nixlore.dev>
In-Reply-To: <187153@nixpkgs.nixlore.dev>
References: <187153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187153/commits/7b0b92f5a99b359e89262d999e24b0e9183d3a60
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit fb5bceb3ff3b99f6531908f46526cb55c7d29eac.

Reverted at the request of the author, Bernardo Meurer, to avoid
requiring udisks2 for fwupd to work.
---
 nixos/modules/services/hardware/fwupd.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
index c8498524ed79..fe00cd1e32b6 100644
--- a/nixos/modules/services/hardware/fwupd.nix
+++ b/nixos/modules/services/hardware/fwupd.nix
@@ -125,8 +125,6 @@ in {
 
     services.udev.packages = [ cfg.package ];
 
-    services.udisks2.enable = true;
-
     systemd.packages = [ cfg.package ];
   };
 
