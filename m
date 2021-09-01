From: "Antonin Dupont" <duponin@locahlo.st>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pleroma: add epmd option
Date: Wed, 01 Sep 2021 18:53:00 +0000
Message-ID: <136405.patch.763de603663b@nixpkgs.nixlore.dev>
In-Reply-To: <136405@nixpkgs.nixlore.dev>
References: <136405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136405/commits/763de603663bb62cba2378fb01c09efbc27d12ca
X-GitHub-Login: fungalcofe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make epmd dependency explicit
---
 nixos/modules/services/networking/pleroma.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/networking/pleroma.nix b/nixos/modules/services/networking/pleroma.nix
index bd75083a4a78..c5cc20a92cb1 100644
--- a/nixos/modules/services/networking/pleroma.nix
+++ b/nixos/modules/services/networking/pleroma.nix
@@ -6,6 +6,12 @@ in {
     services.pleroma = with lib; {
       enable = mkEnableOption "pleroma";
 
+      epmd = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to enable the clustering daemon service. If unprotected, it can be a security issue.";
+      };
+
       package = mkOption {
         type = types.package;
         default = pkgs.pleroma;
@@ -94,6 +100,8 @@ in {
       import_config "${cfg.secretConfigFile}"
     '';
 
+    services.epmd.enable = cfg.epmd;
+
     systemd.services.pleroma = {
       description = "Pleroma social network";
       after = [ "network-online.target" "postgresql.service" ];
