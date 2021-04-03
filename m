From: "Magic_RB" <magic_rb@redalder.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Basic httpd2 module
Date: Sat, 03 Apr 2021 21:37:17 +0000
Message-ID: <118437.patch.e643bb67fe25@nixpkgs.nixlore.dev>
In-Reply-To: <118437@nixpkgs.nixlore.dev>
References: <118437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118437/commits/e643bb67fe25185b0f6760af3ecac3fb61b15526
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Magic_RB <magic_rb@redalder.org>
---
 nixos/modules/module-list.nix                 |   1 +
 .../web-servers/apache-httpd2/default.nix     | 123 ++++++++++++++++++
 .../web-servers/apache-httpd2/separate.nix    |  48 +++++++
 3 files changed, 172 insertions(+)
 create mode 100644 nixos/modules/services/web-servers/apache-httpd2/default.nix
 create mode 100644 nixos/modules/services/web-servers/apache-httpd2/separate.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9b722a576ce7..01d6b2e46f54 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -937,6 +937,7 @@
   ./services/web-apps/youtrack.nix
   ./services/web-apps/zabbix.nix
   ./services/web-servers/apache-httpd/default.nix
+  ./services/web-servers/apache-httpd2/default.nix
   ./services/web-servers/caddy.nix
   ./services/web-servers/darkhttpd.nix
   ./services/web-servers/fcgiwrap.nix
diff --git a/nixos/modules/services/web-servers/apache-httpd2/default.nix b/nixos/modules/services/web-servers/apache-httpd2/default.nix
new file mode 100644
index 000000000000..7f31424b1664
--- /dev/null
+++ b/nixos/modules/services/web-servers/apache-httpd2/default.nix
@@ -0,0 +1,123 @@
+{ pkgs, config, lib, options, ... }:
+with lib;
+let
+  cfg = config.services.httpd2;
+  pkg = cfg.package.out;
+
+  # This stuff is included externally, because Magic_RB wanted to use those functions in his own projects without
+  # maintaining two separate copies. Please add anything which doesn't interact with the NixOS module system here,
+  # thanks! :)
+  inherit (import ./separate.nix { inherit lib; }) runtimeDir configParser;
+in
+{
+  options = {
+    services.httpd2 = {
+      enable = mkEnableOption "Enable Apache2 http server";
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.apacheHttpd;
+        defaultText = "pkgs.apacheHttpd";
+        description = ''
+          Overridable attribute of the Apache HTTP Server package to use.
+        '';
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "wwwrun";
+        description = ''
+          User account under which httpd children processes run.
+          If you require the main httpd process to run as
+          <literal>root</literal> add the following configuration:
+          <programlisting>
+          systemd.services.httpd.serviceConfig.User = lib.mkForce "root";
+          </programlisting>
+        '';
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "wwwrun";
+        description = ''
+          Group under which httpd children processes run.
+        '';
+      };
+
+      configuration = mkOption {
+        description = "Apache2 configuration";
+        type = with types;
+          let
+            self =
+              oneOf [
+                (attrsOf (oneOf [
+                  str
+                  int
+                  (listOf (oneOf [ str int (listOf (oneOf [ str int ])) ]))
+                  (attrsOf self)
+                ]))
+                (listOf (oneOf [ str self]))
+              ];
+          in
+            self // { description = "loop breaker"; };
+      };
+    };
+  };
+
+  config =
+    let
+      httpdConf = pkgs.writeText "apache.cfg" (configParser cfg.configuration);
+    in
+      (mkIf cfg.enable {
+        users.users = optionalAttrs (cfg.user == "wwwrun") {
+          wwwrun = {
+            group = cfg.group;
+            description = "Apache httpd user";
+            uid = config.ids.uids.wwwrun;
+          };
+        };
+
+        users.groups = optionalAttrs (cfg.group == "wwwrun") {
+          wwwrun.gid = config.ids.gids.wwwrun;
+        };
+
+        systemd.services.httpd2 = {
+          description = "Apache HTTPD";
+          wantedBy = [ "multi-user.target" ];
+          # wants = concatLists (map (certName: [ "acme-finished-${certName}.target" ]) dependentCertNames);
+          after = [ "network.target" ]; # ++ map (certName: "acme-selfsigned-${certName}.service") dependentCertNames;
+          # before = map (certName: "acme-${certName}.service") dependentCertNames;
+
+          path = [ pkg pkgs.coreutils pkgs.gnugrep ];
+
+          # environment =
+          #   optionalAttrs cfg.enablePHP { PHPRC = phpIni; }
+          #   // optionalAttrs cfg.enableMellon { LD_LIBRARY_PATH  = "${pkgs.xmlsec}/lib"; };
+
+          preStart =
+            ''
+                # Get rid of old semaphores.  These tend to accumulate across
+                # server restarts, eventually preventing it from restarting
+                # successfully.
+                for i in $(${pkgs.util-linux}/bin/ipcs -s | grep ' ${cfg.user} ' | cut -f2 -d ' '); do
+                  ${pkgs.util-linux}/bin/ipcrm -s $i
+                done
+            '';
+
+          serviceConfig = {
+            ExecStart = "${pkg}/bin/httpd -f ${httpdConf}";
+            ExecStop = "${pkg}/bin/httpd -f ${httpdConf} -k graceful-stop";
+            ExecReload = "${pkg}/bin/httpd -f ${httpdConf} -k graceful";
+            User = cfg.user;
+            Group = cfg.group;
+            Type = "forking";
+            PIDFile = "${runtimeDir}/httpd.pid";
+            Restart = "always";
+            RestartSec = "5s";
+            RuntimeDirectory = "httpd httpd/runtime";
+            RuntimeDirectoryMode = "0750";
+            AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+          };
+        };
+      });
+}
diff --git a/nixos/modules/services/web-servers/apache-httpd2/separate.nix b/nixos/modules/services/web-servers/apache-httpd2/separate.nix
new file mode 100644
index 000000000000..962402c41012
--- /dev/null
+++ b/nixos/modules/services/web-servers/apache-httpd2/separate.nix
@@ -0,0 +1,48 @@
+{ lib }:
+with lib;
+rec {
+  runtimeDir = "/run/httpd";
+
+  configParser = config:
+    if isAttrs config then
+      concatStringsSep "\n" (mapAttrsToList (name: value:
+        if isString value then
+          "${name} ${value}"
+        else if isInt value then
+          "${name} ${toString value}"
+        else if isStorePath value then
+          "${name} ${toString value}"
+        else if isList value then
+          if all (x: isString x) value then
+            "${name} ${concatStringsSep " " value}"
+          else if all (x: isInt x) value then
+            "${name} ${concatStringsSep " " (toString value)}"
+          else if all (x: isStorePath x) value then
+            "${name} ${concatStringsSep " " (toString value)}"
+          else if all (x: isList x) value then
+            concatStringsSep "\n"
+              (map (p: "${name} ${concatStringsSep " " p}") value)
+          else
+            abort "Unsupported type in ApacheHTTPD configuration attrset, the module system should have caught this!"
+        else if isAttrs value then
+          concatStringsSep "\n" (mapAttrsToList (an: av:
+            ''
+              <${name} ${an}>
+                ${configParser av}
+              </${name}>
+            '') value)
+        else
+          abort "Unsupported type in ApacheHTTPD configuration attrset, the module system should have caught this!"
+      ) config)
+    else if isList config then
+      concatMapStringsSep "\n" (x:
+        if isAttrs x then
+          configParser x
+        else if isString x then
+          x
+        else
+          abort "Unsupported type in ApacheHTTPD configuration attrset, the module system should have caught this!"
+      ) config
+    else
+      abort "Unsupported type in ApacheHTTPD configuration attrset, the module system should have caught this!";
+}
