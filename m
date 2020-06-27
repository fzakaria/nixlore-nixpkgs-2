From: "Max Gittelman" <mgittelman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] the permissions for the datadog-agent need to be modifiable
Date: Sat, 27 Jun 2020 02:19:41 +0000
Message-ID: <91649.patch.a824c2d83bd3@nixpkgs.nixlore.dev>
In-Reply-To: <91649@nixpkgs.nixlore.dev>
References: <91649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91649/commits/a824c2d83bd31524f4389295065b803bc4c5ed56
X-GitHub-Login: maxgitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/datadog-agent.nix        | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/monitoring/datadog-agent.nix b/nixos/modules/services/monitoring/datadog-agent.nix
index f1cb890794e1..455c3bffb797 100644
--- a/nixos/modules/services/monitoring/datadog-agent.nix
+++ b/nixos/modules/services/monitoring/datadog-agent.nix
@@ -201,6 +201,16 @@ in {
           excluded_interfaces = [ "lo" "lo0" ]; } ];
       };
     };
+
+    permissions = mkOption {
+      description = "User and group permissions for datadog-agent";
+      type = types.attrs;
+      default = {
+        User = "datadog";
+        Group = "datadog";
+      };
+    };
+
   };
   config = mkIf cfg.enable {
     environment.systemPackages = [ datadogPkg pkgs.sysstat pkgs.procps pkgs.iproute ];
@@ -220,8 +230,8 @@ in {
         path = [ datadogPkg pkgs.python pkgs.sysstat pkgs.procps pkgs.iproute ];
         wantedBy = [ "multi-user.target" ];
         serviceConfig = {
-          User = "datadog";
-          Group = "datadog";
+          User = cfg.permissions.User;
+          Group = cfg.permissions.Group;
           Restart = "always";
           RestartSec = 2;
         };
@@ -231,7 +241,7 @@ in {
       datadog-agent = makeService {
         description = "Datadog agent monitor";
         preStart = ''
-          chown -R datadog: /etc/datadog-agent
+          chown -R ${cfg.permissions.User}: /etc/datadog-agent
           rm -f /etc/datadog-agent/auth_token
         '';
         script = ''
