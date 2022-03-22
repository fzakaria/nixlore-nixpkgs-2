From: "Xe Iaso" <xe@tailscale.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tailscale: add openFirewall option
Date: Tue, 22 Mar 2022 18:12:59 +0000
Message-ID: <165310.patch.07d5aafcf26c@nixpkgs.nixlore.dev>
In-Reply-To: <165310@nixpkgs.nixlore.dev>
References: <165310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165310/commits/07d5aafcf26c890a69c1a466d7847a03b15f2dce
X-GitHub-Login: Xe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intended to help reduce friction when getting started with
Tailscale. This adds the Tailscale port and interface to the allowlist
on the firewall so that things Just Work:tm:.

Signed-off-by: Xe Iaso <xe@tailscale.com>
---
 nixos/modules/services/networking/tailscale.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 3f41646bf01e..58830512acf6 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -9,6 +9,13 @@ in {
   options.services.tailscale = {
     enable = mkEnableOption "Tailscale client daemon";
 
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description =
+        "Whether to open ports and allow Tailscale traffic through the firewall.";
+    };
+
     port = mkOption {
       type = types.port;
       default = 41641;
@@ -31,6 +38,13 @@ in {
 
   config = mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ]; # for the CLI
+    networking.firewall = mkIf cfg.openFirewall {
+      trustedInterfaces = if cfg.interfaceName != "userspace-networking" then
+        [ cfg.interfaceName ]
+      else
+        [ ];
+      allowedUDPPorts = if cfg.port != 0 then [ cfg.port ] else [ ];
+    };
     systemd.packages = [ cfg.package ];
     systemd.services.tailscaled = {
       wantedBy = [ "multi-user.target" ];
