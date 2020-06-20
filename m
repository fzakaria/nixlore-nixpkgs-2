From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] common/pc/laptop: drop explicit vm.laptop_mode
Date: Sat, 20 Jun 2020 11:11:04 +0000
Message-ID: <91160.patch.5a00ea423a39@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/5a00ea423a39b66dff032a03973932ab4f18af91
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is handled by TLP, so we don't need to set that explicitly.
---
 common/pc/laptop/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/common/pc/laptop/default.nix b/common/pc/laptop/default.nix
index 5da1e60a449f..ebc4931dbc29 100644
--- a/common/pc/laptop/default.nix
+++ b/common/pc/laptop/default.nix
@@ -1,16 +1,13 @@
-{ lib, ... }:
+{ config, lib, ... }:
 
 {
   imports = [ ../. ];
 
-  boot.kernel.sysctl = {
-    "vm.laptop_mode" = lib.mkDefault 5;
-  };
-
   # TODO: fix in NixOS/nixpkgs
   # Disable governor set in hardware-configuration.nix,
   # required when services.tlp.enable is true:
-  powerManagement.cpuFreqGovernor = lib.mkForce null;
+  powerManagement.cpuFreqGovernor =
+    lib.mkIf config.services.tlp.enable (lib.mkForce null);
 
   services.tlp.enable = lib.mkDefault true;
 }
