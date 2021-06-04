From: "Matt Votava" <mvnetbiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] nixos/anbox: Cleanups from: use mainline drivers when available
Date: Fri, 04 Jun 2021 02:26:09 +0000
Message-ID: <125600.patch.b6b64bd3fa48@nixpkgs.nixlore.dev>
In-Reply-To: <125600@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600/commits/b6b64bd3fa48281efc8080a100d5d5cc0e0faafc
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Samuel Dionne-Riel <samuel@dionne-riel.com>
---
 nixos/modules/virtualisation/anbox.nix | 21 ++++++++-------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/virtualisation/anbox.nix b/nixos/modules/virtualisation/anbox.nix
index 4ae2530f9f68..05a8296b8178 100644
--- a/nixos/modules/virtualisation/anbox.nix
+++ b/nixos/modules/virtualisation/anbox.nix
@@ -5,7 +5,11 @@ with lib;
 let
 
   cfg = config.virtualisation.anbox;
-  kernelPackages = config.boot.kernelPackages;
+  inherit (config.boot) kernelPackages;
+  inherit (kernelPackages) kernel;
+
+  # Inverted condition from `meta.broken` on `kernelPackages.anbox`.
+  useAnboxModules = kernel.kernelAtLeast "4.4" && kernel.kernelOlder "5.5";
   addrOpts = v: addr: pref: name: {
     address = mkOption {
       default = addr;
@@ -107,14 +111,9 @@ in
 
     environment.systemPackages = with pkgs; [ anbox ];
 
-    boot.kernelModules = [ "ashmem_linux" "binder_linux" ];
-    boot.extraModulePackages =
-      let
-        inherit (kernelPackages) kernel;
-      in
-      # Inverted condition from `meta.broken` on `kernelPackages.anbox`.
-      optional (kernel.kernelAtLeast "4.4" && kernel.kernelOlder "5.5") kernelPackages.anbox
-    ;
+    # Mainline ashmem/binder drivers not available as modules
+    boot.kernelModules = optionals useAnboxModules [ "ashmem_linux" "binder_linux" ];
+    boot.extraModulePackages = optional useAnboxModules kernelPackages.anbox;
 
     system.requiredKernelConfig = with config.lib.kernelConfig; mkIf (kernel.kernelOlder "5.5") [
       (isEnabled "ASHMEM")
@@ -127,10 +126,6 @@ in
       # ANDROID_BINDER_DEVICES binder,hwbinder,vndbinder
     ];
 
-    services.udev.extraRules = ''
-      KERNEL=="ashmem", NAME="%k", MODE="0666"
-      KERNEL=="binder*", NAME="%k", MODE="0666"
-    '';
 
     virtualisation.lxc.enable = true;
     networking.bridges.anbox0.interfaces = [];
