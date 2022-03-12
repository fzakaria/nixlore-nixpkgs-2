From: "Heph" <srht@mrkeebs.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Added missing description to options, changed to DynamicUser and StateDirectory instead of RuntimeDirectory
Date: Sat, 12 Mar 2022 16:11:20 +0000
Message-ID: <163862.patch.73f40c4a81fe@nixpkgs.nixlore.dev>
In-Reply-To: <163862@nixpkgs.nixlore.dev>
References: <163862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163862/commits/73f40c4a81fe108df6e52b363d3b8f855cc1b356
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pounce.nix | 57 +++++---------------
 1 file changed, 14 insertions(+), 43 deletions(-)

diff --git a/nixos/modules/services/networking/pounce.nix b/nixos/modules/services/networking/pounce.nix
index 0eac4ef457a4..525eb52a3753 100644
--- a/nixos/modules/services/networking/pounce.nix
+++ b/nixos/modules/services/networking/pounce.nix
@@ -6,7 +6,7 @@ let
   cfg = config.services.pounce;
   defaultUser = "pounce";
   configFile = pkgs.writeText "pounce" ''
-    ${optionalString (cfg.sslCa != null) "local-ca = "+cfg.sslCa}
+    ${optionalString (cfg.sslCa != null) "local-ca = ${cfg.sslCa}"}
     local-host = ${cfg.hostAddress}
     local-port = ${toString cfg.hostPort}
     local-priv = ${cfg.sslKey}
@@ -25,14 +25,7 @@ in
 {
   options = {
     services.pounce = {
-
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-        Whether to enable Pounce
-        '';
-      };
+      enable = mkEnableOption "the Pounce IRC bouncer";
 
       user = mkOption {
         default = defaultUser;
@@ -53,18 +46,10 @@ in
         '';
       };
 
-      dataDir = mkOption {
-        type = types.path;
-        default = "/var/lib/pounce";
-        description = ''
-          The data directory for pounce.
-        '';
-      };
-
       package = mkOption {
         type = types.package;
         default = pkgs.pounce;
-        defaultText = "pkgs.pounce";
+        defaultText = literalExpression "pkgs.pounce";
         description = ''
           Set version of pounce package to use.
         '';
@@ -72,16 +57,17 @@ in
 
       hostAddress = mkOption {
         type = types.str;
-        default = "127.0.0.1";
+        default = "localhost";
         description = ''
-         Where pounce should listen for incoming connections
+          Where pounce should listen for incoming connections.
         '';
       };
 
       hostPort = mkOption {
-        type = types.int;
+        type = types.port;
         default = 6697;
         description = ''
+          The port on which Pounce listens.
         '';
       };
 
@@ -118,15 +104,16 @@ in
         default = null;
         example = "/etc/pounce/libera-user.pem";
         description = ''
-           Path to certFP certificate for login to IRC server
+           Path to certFP certificate for login to IRC server.
         '';
       };
 
-      # If you want to use password, you need to generate it with pounce -x
       hashedPass = mkOption {
         type = types.str;
         default = "";
         description = ''
+          Use password instead of TLS certificate for login.
+          Generate using: pounce -x
         '';
       };
 
@@ -135,7 +122,7 @@ in
         example = "irc.libera.chat";
         default = "";
         description = ''
-          IRC channel
+          IRC Host to connect.
         '';
       };
 
@@ -143,6 +130,7 @@ in
         type = types.int;
         default = 6697;
         description = ''
+          IRC Port to connect.
         '';
       };
 
@@ -197,27 +185,10 @@ in
         Group = cfg.group;
         ExecStart = "${pkgs.pounce}/bin/pounce ${configFile}";
         Restart = "always";
-        RuntimeDirectory = "pounce";
-        RuntimeDirectoryMode = "0700";
+        DynamicUser = true;
+        StateDirectory = "pounce";
       };
     };
-
-    users.users = optionalAttrs (cfg.user == defaultUser) {
-      ${defaultUser} =
-        { description = "Pounce server daemon owner";
-          group = cfg.group;
-          home = cfg.dataDir;
-          isNormalUser = true;
-          createHome = true;
-        };
-      };
-
-    users.groups = optionalAttrs (cfg.user == defaultUser) {
-      ${defaultUser} =
-       {
-         members = [ defaultUser ];
-       };
-    };
   };
 
   meta.maintainers = with lib.maintainers; [ heph2 ];
