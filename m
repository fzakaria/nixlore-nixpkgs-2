From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jose.lafuente@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/tmate-ssh-server: add openFirewall option
Date: Wed, 21 Sep 2022 15:57:31 +0000
Message-ID: <192270.patch.0844d23e6f50@nixpkgs.nixlore.dev>
In-Reply-To: <192270@nixpkgs.nixlore.dev>
References: <192270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192270/commits/0844d23e6f507ecea507f04f9f5f383bd62f1f56
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/tmate-ssh-server.nix     | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/tmate-ssh-server.nix b/nixos/modules/services/networking/tmate-ssh-server.nix
index 3b0ace0e6f73..1db4f6e562e1 100644
--- a/nixos/modules/services/networking/tmate-ssh-server.nix
+++ b/nixos/modules/services/networking/tmate-ssh-server.nix
@@ -42,6 +42,14 @@ in
       default = 2222;
     };
 
+    openFirewall = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to automatically open the specified ports in the firewall.
+      '';
+    };
+
     advertisedPort = mkOption {
       type = types.port;
       description = mdDoc "External port advertised to clients";
@@ -55,7 +63,8 @@ in
   };
 
   config = mkIf cfg.enable {
-    networking.firewall.allowedTCPPorts = [ cfg.port ];
+
+    networking.firewall.allowedTCPPorts = if cfg.openFirewall then [ cfg.port ] else [ ];
 
     services.tmate-ssh-server = {
       advertisedPort = mkDefault cfg.port;
@@ -107,4 +116,9 @@ in
       '';
     };
   };
+
+  meta = {
+    maintainers = with maintainers; [ jlesquembre ];
+  };
+
 }
