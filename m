From: "kfollesdal" <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] azure: Replace azure-config-user.nix with inline
Date: Sun, 04 Jun 2023 08:48:21 +0000
Message-ID: <235902.patch.191773a6fb0d@nixpkgs.nixlore.dev>
In-Reply-To: <235902@nixpkgs.nixlore.dev>
References: <235902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235902/commits/191773a6fb0db0ebccddf13f07d8f7de78f81f5e
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure-config-user.nix | 12 ------------
 nixos/modules/virtualisation/azure-image.nix       |  7 ++++++-
 2 files changed, 6 insertions(+), 13 deletions(-)
 delete mode 100644 nixos/modules/virtualisation/azure-config-user.nix

diff --git a/nixos/modules/virtualisation/azure-config-user.nix b/nixos/modules/virtualisation/azure-config-user.nix
deleted file mode 100644
index 267ba50ae025..000000000000
--- a/nixos/modules/virtualisation/azure-config-user.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{ modulesPath, ... }:
-
-{
-  # To build the configuration or use nix-env, you need to run
-  # either nixos-rebuild --upgrade or nix-channel --update
-  # to fetch the nixos channel.
-
-  # This configures everything but bootstrap services,
-  # which only need to be run once and have already finished
-  # if you are able to see this comment.
-  imports = [ "${modulesPath}/virtualisation/azure-common.nix" ];
-}
diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
index 17cfd3938305..db0dfbe1d80a 100644
--- a/nixos/modules/virtualisation/azure-image.nix
+++ b/nixos/modules/virtualisation/azure-image.nix
@@ -24,7 +24,12 @@ in
         ${pkgs.vmTools.qemu}/bin/qemu-img convert -f raw -o subformat=fixed,force_size -O vpc $diskImage $out/disk.vhd
         rm $diskImage
       '';
-      configFile = ./azure-config-user.nix;
+      configFile = builtins.toFile "azure-config-user.nix" ''
+        { modulesPath, ... }: {
+          # Base configuration for nixos on azure vm
+          imports = [ "''${modulesPath}/virtualisation/azure.nix" ];
+        }
+      '';
       format = "raw";
       inherit (cfg) diskSize;
       inherit config lib pkgs;
