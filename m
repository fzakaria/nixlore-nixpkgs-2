From: "GenericNerdyUsername" <genericnerdyusername@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/system/boot: add useStdQemu option
Date: Thu, 20 Oct 2022 14:57:30 +0000
Message-ID: <196941.patch.3dc762d4f288@nixpkgs.nixlore.dev>
In-Reply-To: <196941@nixpkgs.nixlore.dev>
References: <196941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196941/commits/3dc762d4f28841f9a566ba79cdc300a9ebdee1c4
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the binary cache to be used, while also giving the option of compiling for a single arch to save space
---
 nixos/modules/system/boot/binfmt.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
index bf1688feb19e..113078443301 100644
--- a/nixos/modules/system/boot/binfmt.nix
+++ b/nixos/modules/system/boot/binfmt.nix
@@ -279,6 +279,16 @@ in {
         '';
         type = types.listOf types.str;
       };
+
+      useStdQemu = mkOption {
+        default = true;
+        example = false;
+        description = lib.mdDoc ''
+          Use the normal pkgs.qemu instead of the one specific to the system being emulated.
+          This means it can be can be fetched from the binary cache, but does take up more space.
+        '';
+        type = types.bool;
+      };
     };
   };
 
@@ -286,7 +296,11 @@ in {
     boot.binfmt.registrations = builtins.listToAttrs (map (system: {
       name = system;
       value = { config, ... }: let
-        interpreter = getEmulator system;
+        emu = getEmulator system;
+        storePathLen = builtins.stringLength pkgs.qemu.outPath;
+        binPath = builtins.substring storePathLen (builtins.stringLength emu) emu;
+        useStdQemu = cfg.useStdQemu && (lib.hasInfix "qemu" emu);
+        interpreter = if useStdQemu then pkgs.qemu.outPath + binPath else emu;
         qemuArch = getQemuArch system;
 
         preserveArgvZero = "qemu-${qemuArch}" == baseNameOf interpreter;
