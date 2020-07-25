From: "Noah Hendrickson" <nhendrickson@backtrace.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Made a few clean ups per review.
Date: Sat, 25 Jul 2020 18:06:18 +0000
Message-ID: <93836.patch.79a5aa337ea4@nixpkgs.nixlore.dev>
In-Reply-To: <93836@nixpkgs.nixlore.dev>
References: <93836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93836/commits/79a5aa337ea408eb72fa1699280bcda656fb4f8a
X-GitHub-Login: Church-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/teleport.nix  | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
index 3f2c339d6ad9..2f402587bb4b 100644
--- a/nixos/modules/services/networking/teleport.nix
+++ b/nixos/modules/services/networking/teleport.nix
@@ -7,9 +7,9 @@ let
 
   # Pretty-print JSON to a file
   writePrettyJSON = name: x:
-    pkgs.runCommand name { } ''
+    pkgs.runCommand name { } "
       echo '${builtins.toJSON x}' | ${pkgs.jq}/bin/jq . > $out
-    '';
+    ";
   # This becomes the main config file
   # To be used in the future when I add seperate option sections for each part of teleport
   # Rather then writing a single yaml file directly into your nix file.
@@ -34,27 +34,27 @@ in
 {
   options = {
     services.teleport = {
-      enable = mkOption {
+      enable = mkEnableOption {
         type = types.bool;
         default = false;
-        description = ''
+        description = "
           Enable the Teleport Cluster SSH daemon.
-        '';
+        ";
       };
       dataDir = mkOption {
         type = types.path;
         default = "/var/lib/teleport/";
-        description = ''
+        description = "
           Directory to store Teleport Service data.
-        '';
+        ";
       };
       configText = mkOption {
         type = types.nullOr types.lines;
         default = null;
-        description = ''
+        description = "
           If non-null, this option defines the text that is written to
           teleport.yml.
-        '';
+        ";
       };
     };
   };
@@ -64,12 +64,12 @@ in
         wantedBy = [ "multi-user.target" ];
         after    = [ "network.target" ];
         serviceConfig = {
-          User = "root";
-          ExecStart = ''${pkgs.teleport}/bin/teleport start ${cmdlineArgs}'';
-          ExecStop = ''/run/current-system/sw/bin/kill -HUP $MAINPID'';
-          PIDFile = "/var/run/teleport.pid";
+          Type = "simple";
+          ExecStart = "${pkgs.teleport}/bin/teleport start ${cmdlineArgs}" --pid-file=/run/teleport.pid;
+          ExecReload = "/run/current-system/sw/bin/kill -HUP $MAINPID";
+          PIDFile = "run/teleport.pid";
           Restart  = "on-failure";
-          WorkingDirectory = "${cfg.dataDir}";
+          WorkingDirectory = ${cfg.dataDir};
         };
       };
    };
