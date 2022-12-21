From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-monitored: provide Nix fallback in module
Date: Wed, 21 Dec 2022 14:41:42 +0000
Message-ID: <207108.patch.5dddc10db996@nixpkgs.nixlore.dev>
In-Reply-To: <207108@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108/commits/5dddc10db99606137dc3cbfc5d87301c3fa09337
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nix-monitored.nix | 10 ++++++++++
 nixos/tests/nix-monitored.nix            |  4 ++++
 2 files changed, 14 insertions(+)

diff --git a/nixos/modules/programs/nix-monitored.nix b/nixos/modules/programs/nix-monitored.nix
index c16a0530e101..ccfdc0fc460b 100644
--- a/nixos/modules/programs/nix-monitored.nix
+++ b/nixos/modules/programs/nix-monitored.nix
@@ -10,12 +10,22 @@ in
     enable = mkEnableOption (mdDoc "nix-monitored, an improved output formatter for Nix");
     notify = mkEnableOption (mdDoc "notifications using libnotify");
     package = mkPackageOption pkgs "nix-monitored" { };
+    fallbackPackage = mkOption {
+      type = types.package;
+      description = mdDoc ''
+        The nix package to additionally install as a fallback to nix-monitored.
+        This package can be selected with `which -a nix`.
+      '';
+      default = pkgs.nix;
+      defaultText = literalExpression "pkgs.nix";
+    };
   };
 
   config =
     let package = cfg.package.override { withNotify = cfg.notify; }; in
     lib.mkIf cfg.enable {
       nix.package = package;
+      environment.systemPackages = [ cfg.fallbackPackage ];
       nixpkgs.overlays = [
         (self: super: {
           nixos-rebuild = super.nixos-rebuild.override {
diff --git a/nixos/tests/nix-monitored.nix b/nixos/tests/nix-monitored.nix
index 3552de26bbca..f27445a3d35f 100644
--- a/nixos/tests/nix-monitored.nix
+++ b/nixos/tests/nix-monitored.nix
@@ -26,5 +26,9 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
         actual = machine.succeed("unbuffer nix --version")
         expected = "nix-output-monitor ${pkgs.nix-output-monitor.version}\nnix (Nix) ${pkgs.nix.version}"
         assert expected == actual.strip(), f"version string is {actual}, expected {expected}"
+
+        actual = machine.succeed("which -a nix")
+        expected = "/run/current-system/sw/bin/nix\n${pkgs.nix}/bin/nix"
+        assert expected == actual.strip(), f"nix paths are {actual}, expected {expected}"
     '';
   })
