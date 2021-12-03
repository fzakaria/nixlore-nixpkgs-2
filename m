From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/33] nixos/top-level.nix: Move configurationName to grub.nix
Date: Fri, 03 Dec 2021 16:06:41 +0000
Message-ID: <148456.patch.db05855521be@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456/commits/db05855521be357be0058e8318e7fba3d720b194
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configuration-name file is grub specific, so it should not be
in top-level.nix.
---
 nixos/modules/system/activation/top-level.nix  | 3 ---
 nixos/modules/system/boot/loader/grub/grub.nix | 5 +++++
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index bb88be635169..b2f5148d69cf 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -10,7 +10,6 @@ let
       ln -s ${config.system.build.etc}/etc $out/etc
       ln -s ${config.system.path} $out/sw
 
-      echo -n "$configurationName" > $out/configuration-name
       echo -n "$nixosLabel" > $out/nixos-version
 
       echo -n "${toString config.system.extraDependencies}" > $out/extra-dependencies
@@ -43,8 +42,6 @@ let
       or "echo 'Warning: do not know how to make this configuration bootable; please enable a boot loader.' 1>&2; true";
     nixosLabel = config.system.nixos.label;
 
-    configurationName = config.boot.loader.grub.configurationName;
-
     # Needed by switch-to-configuration.
     perl = pkgs.perl.withPackages (p: with p; [ FileSlurp NetDBus XMLParser XMLTwig ]);
   } // config.system.systemBuilderAttrs);
diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index 8db271f87135..b8c450ec62e7 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -724,6 +724,11 @@ in
 
       boot.loader.supportsInitrdSecrets = true;
 
+      system.systemBuilderAttrs.configurationName = cfg.configurationName;
+      system.systemBuilderCommands = ''
+        echo -n "$configurationName" > $out/configuration-name
+      '';
+
       system.build.installBootLoader =
         let
           install-grub-pl = pkgs.substituteAll {
