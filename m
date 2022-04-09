From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/udev: remove rule for kqemu
Date: Sat, 09 Apr 2022 23:39:22 +0000
Message-ID: <168074.patch.abcc7c1de6bf@nixpkgs.nixlore.dev>
In-Reply-To: <168074@nixpkgs.nixlore.dev>
References: <168074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168074/commits/abcc7c1de6bfc49e1702bee567ccf3b14baa3642
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kqemu was removed from Nixpkgs in 2013 in 181dc4032dc ("Remove the old
KQEMU accelerator module"), so it should be safe to drop this rule
now.
---
 nixos/modules/services/hardware/udev.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 61448af2d33b..5fdf97fbdf83 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -23,7 +23,6 @@ let
   nixosRules = ''
     # Miscellaneous devices.
     KERNEL=="kvm",                  MODE="0666"
-    KERNEL=="kqemu",                MODE="0666"
 
     # Needed for gpm.
     SUBSYSTEM=="input", KERNEL=="mice", TAG+="systemd"
