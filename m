From: "Evan Richter" <evanjrichter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/paperless: add openFirewall option
Date: Mon, 24 Jul 2023 16:30:37 +0000
Message-ID: <245202.patch.c93d2130ec78@nixpkgs.nixlore.dev>
In-Reply-To: <245202@nixpkgs.nixlore.dev>
References: <245202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245202/commits/c93d2130ec788cbbddfab21cfd27f7b7c6d8027d
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the web interface port through the system firewall.
---
 nixos/modules/services/misc/paperless.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 84c06bae6cd0..60c6c409feb0 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -169,6 +169,15 @@ in
       description = lib.mdDoc "Web interface port.";
     };
 
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        Whether to open the paperless web interface port in the firewall. Uses
+        the port specified in {option}`services.paperless.port`.
+      '';
+    };
+
     # FIXME this should become an RFC42-style settings attr
     extraConfig = mkOption {
       type = types.attrs;
@@ -377,6 +386,8 @@ in
       unitConfig.JoinsNamespaceOf = "paperless-task-queue.service";
     };
 
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
+
     users = optionalAttrs (cfg.user == defaultUser) {
       users.${defaultUser} = {
         group = defaultUser;
