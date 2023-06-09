From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/sane: allow to open firewall for incoming requests to `saned`
Date: Fri, 09 Jun 2023 15:56:55 +0000
Message-ID: <236869.patch.2ee0465af44c@nixpkgs.nixlore.dev>
In-Reply-To: <236869@nixpkgs.nixlore.dev>
References: <236869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236869/commits/2ee0465af44c49bdbc5af54b67eebdb8ee786e1a
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/sane.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
index be934829a782..0dcf9e5d155a 100644
--- a/nixos/modules/services/hardware/sane.nix
+++ b/nixos/modules/services/hardware/sane.nix
@@ -184,6 +184,15 @@ in
       '';
     };
 
+    services.saned.openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        Open incoming ports needed so that other SANE clients using
+        the `net` backend can connect to this `saned` instance.
+      '';
+    };
+
     services.saned.extraGroups = mkOption {
       type = types.listOf types.string;
       default = [];
@@ -250,6 +259,7 @@ in
     })
 
     (mkIf config.services.saned.enable {
+      networking.firewall.allowedTCPPorts = mkIf config.services.saned.openFirewall [ config.services.saned.listenPort ];
       networking.firewall.connectionTrackingModules = [ "sane" ];
 
       systemd.services."saned@" = {
