From: "netcrns" <jason.wing@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] nixos/sozu: make privileged ports accessible to non-root users
Date: Wed, 21 Apr 2021 00:33:43 +0000
Message-ID: <120010.patch.0d2ae157995f@nixpkgs.nixlore.dev>
In-Reply-To: <120010@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010/commits/0d2ae157995f7961b333af5ba94db49d05be79ab
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/sozu.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/networking/sozu.nix b/nixos/modules/services/networking/sozu.nix
index e797626c5566..75be7642644f 100644
--- a/nixos/modules/services/networking/sozu.nix
+++ b/nixos/modules/services/networking/sozu.nix
@@ -10,6 +10,7 @@ let
 
   configFile = pkgs.writeText "config.toml" ''
     ${fileContents settings}
+
     ${optionalString (cfg.extraConfig != null) cfg.extraConfig}
   '';
 in
@@ -271,31 +272,29 @@ in
       sozu
     ];
 
+    users.users.sozu = {
+      description = "Sozu Daemon User";
+      isSystemUser = true;
+    };
+
     systemd.services.sozu = {
       description = "Sozu - A HTTP reverse proxy, configurable at runtime, fast and safe, built in Rust.";
       after = [ "network.target" ];
       wants = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
 
-      preStart = ''
-        # Create the proper run directory
-        mkdir -p /run/sozu
-        chown -R sozu /run/sozu
-      '';
-
       serviceConfig = {
         PIDFile = "/run/sozu/sozu.pid";
         ExecStart = "${cfg.package}/bin/sozu start --config ${configFile}";
+        ExecReload = "${cfg.package}/bin/sozuctl --config ${configFile} reload";
         Restart = "on-failure";
+        User = "sozu";
+        RuntimeDirectory = "sozu";
+        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
       };
 
     };
 
-    users.users.sozu = {
-      description = "Sozu Daemon User";
-      isSystemUser = true;
-    };
-
   };
 
   meta = with lib; {
