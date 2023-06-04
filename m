From: "kfollesdal" <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] azure: Move metadata mount to azure-init.nix
Date: Sun, 04 Jun 2023 08:48:25 +0000
Message-ID: <235902.patch.5b09582bb359@nixpkgs.nixlore.dev>
In-Reply-To: <235902@nixpkgs.nixlore.dev>
References: <235902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235902/commits/5b09582bb359ca0b67c56ede9c6e00876819e41c
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure-image.nix | 8 ++++----
 nixos/modules/virtualisation/azure-init.nix  | 5 +++++
 2 files changed, 9 insertions(+), 4 deletions(-)
 create mode 100644 nixos/modules/virtualisation/azure-init.nix

diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
index be5f075b2f12..0c96d9411033 100644
--- a/nixos/modules/virtualisation/azure-image.nix
+++ b/nixos/modules/virtualisation/azure-image.nix
@@ -5,7 +5,10 @@ let
   cfg = config.virtualisation.azureImage;
 in
 {
-  imports = [ ./azure.nix ];
+  imports = [
+    ./azure.nix
+    ./azure-init.nix
+  ];
 
   options = {
     virtualisation.azureImage.diskSize = mkOption {
@@ -47,9 +50,6 @@ in
       inherit config lib pkgs;
     };
 
-    # Azure metadata is available as a CD-ROM drive.
-    fileSystems."/metadata".device = "/dev/sr0";
-
     systemd.services.fetch-ssh-keys = {
       description = "Fetch host keys and authorized_keys for root user";
 
diff --git a/nixos/modules/virtualisation/azure-init.nix b/nixos/modules/virtualisation/azure-init.nix
new file mode 100644
index 000000000000..da1d3be4e729
--- /dev/null
+++ b/nixos/modules/virtualisation/azure-init.nix
@@ -0,0 +1,5 @@
+{ config, lib, pkgs, ... }:
+{
+  # Azure metadata is available as a CD-ROM drive.
+  fileSystems."/metadata".device = "/dev/sr0";
+}
\ No newline at end of file
