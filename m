From: "Adam Rizkalla" <adam@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] create_ap: add dynamicConfigScripts option
Date: Fri, 25 Aug 2023 17:14:49 +0000
Message-ID: <251410.patch.de10ec52f5e7@nixpkgs.nixlore.dev>
In-Reply-To: <251410@nixpkgs.nixlore.dev>
References: <251410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251410/commits/de10ec52f5e75e63a214ba03b3bc97cd55c1ceaa
X-GitHub-Login: ARizzo35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/create_ap.nix | 38 +++++++++++++++++--
 1 file changed, 35 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/create_ap.nix b/nixos/modules/services/networking/create_ap.nix
index e772cf21ec573..cfc76f82dd596 100644
--- a/nixos/modules/services/networking/create_ap.nix
+++ b/nixos/modules/services/networking/create_ap.nix
@@ -4,7 +4,16 @@ with lib;
 
 let
   cfg = config.services.create_ap;
-  configFile = pkgs.writeText "create_ap.conf" (generators.toKeyValue { } cfg.settings);
+  makeConfigFile = pkgs.writeShellScript "make-create-ap-conf" ''
+      set -euo pipefail
+
+      create_ap_config_file=/run/create_ap/create_ap.conf
+      rm -rf "$create_ap_config_file"
+      cat > "$create_ap_config_file" <<EOF
+      ${(generators.toKeyValue { } cfg.settings)}
+      EOF
+      ${concatMapStrings (script: "${script} \"$create_ap_config_file\"\n") (attrValues cfg.dynamicConfigScripts)}
+  '';
 in {
   options = {
     services.create_ap = {
@@ -24,6 +33,28 @@ in {
           PASSPHRASE = "12345678";
         };
       };
+      dynamicConfigScripts = mkOption {
+        default = {};
+        type = types.attrsOf types.path;
+        example = literalExpression ''
+          {
+            exampleDynamicConfig = pkgs.writeShellScript "dynamic-config" '''
+              CREATE_AP_CONFIG=$1
+
+              cat >> "$CREATE_AP_CONFIG" << EOF
+              # Add some dynamically generated statements here
+              EOF
+            ''';
+          }
+        '';
+        description = mdDoc ''
+          All of these scripts will be executed in lexicographical order before create_ap
+          is started, right after the global segment was generated and may dynamically
+          append global options to the generated configuration file.
+
+          The first argument will point to the configuration file that you may append to.
+        '';
+      };
     };
   };
 
@@ -34,11 +65,12 @@ in {
         wantedBy = [ "multi-user.target" ];
         description = "Create AP Service";
         after = [ "network.target" ];
-        restartTriggers = [ configFile ];
+        preStart = lib.concatStringsSep "\n"  [ makeConfigFile ];
         serviceConfig = {
-          ExecStart = "${pkgs.linux-wifi-hotspot}/bin/create_ap --config ${configFile}";
+          ExecStart = "${pkgs.linux-wifi-hotspot}/bin/create_ap --config /run/create_ap/create_ap.conf";
           KillSignal = "SIGINT";
           Restart = "on-failure";
+          RuntimeDirectory = "create_ap";
         };
       };
     };
