From: "Jauchi" <tst@p1ng.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/modules/services/monitoring/zabbix-agent.nix: added UserParameters option
Date: Tue, 16 Nov 2021 18:41:52 +0000
Message-ID: <146291.patch.5f9eda2955da@nixpkgs.nixlore.dev>
In-Reply-To: <146291@nixpkgs.nixlore.dev>
References: <146291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146291/commits/5f9eda2955da664fcedb129cfb6b9944373f4c1a
X-GitHub-Login: Jauchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to add multiple userParameters, but the services.zabbixAgent.settings option
only allows a single Key value pair.
This cannot be used in conjunction with an "Include" directive already present, as the
include will be used for a generated configuration file.
People that already use an include file will not be affected.
---
 .../services/monitoring/zabbix-agent.nix      | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/nixos/modules/services/monitoring/zabbix-agent.nix b/nixos/modules/services/monitoring/zabbix-agent.nix
index c48b973f1ef7..65097252ced5 100644
--- a/nixos/modules/services/monitoring/zabbix-agent.nix
+++ b/nixos/modules/services/monitoring/zabbix-agent.nix
@@ -17,6 +17,21 @@ let
 
   configFile = pkgs.writeText "zabbix_agent.conf" (toKeyValue { listsAsDuplicateKeys = true; } cfg.settings);
 
+  # This will get the keys and values from userParameters, split them into newlines, append "UserParameter=" and seperate key and value with a comma.
+  # For example, {"key1" = "value1"} would turn into
+  # UserParameter=key1,value1
+  userParameterFile = pkgs.writeText "zabbix_agent_userParameters.conf" (
+    builtins.replaceStrings [" UserParameter=" ] [ "UserParameter="] (
+      toString (
+        map (x: x+"\n") (
+          builtins.attrValues (
+            builtins.mapAttrs (name: value: "UserParameter=" + name + "," + value) cfg.userParameters
+          )
+        )
+      )
+    )
+  );
+
 in
 
 {
@@ -116,6 +131,21 @@ in
         };
       };
 
+      userParameters = mkOption {
+        type = with types; attrsOf (oneOf [ str str (listOf str) ]);
+        default = {};
+        description = ''
+          Set of key value pairs to include as user commands.
+          If this is used, you may not use the Keyword "Include" in services.zabbixAgent.settings.
+          Key names and values must be provided as strings, you may need to include binaries in the services.zabbixAgent.extraPackages option. 
+        '';
+        example = {
+          "zfs.zpool.health[*]" = ''zpool list -H -o health $1 '';
+          "zfs.get.fsinfo[*]" = ''zfs get -o value -Hp $2 $1 '';
+          "zfs.get.compressratio[*]" = ''zfs get -o value -Hp compressratio $1 | sed "s/x//" '';
+        };
+      };
+
     };
 
   };
@@ -135,6 +165,11 @@ in
         LoadModulePath = "${moduleEnv}/lib";
       })
 
+      (mkIf (cfg.userParameters != {}) {
+        Include = "${userParameterFile}";
+      })
+
+
       # the default value for "ListenIP" is 0.0.0.0 but zabbix agent 2 cannot accept configuration files which
       # explicitly set "ListenIP" to the default value...
       (mkIf (cfg.listen.ip != "0.0.0.0") { ListenIP = cfg.listen.ip; })
