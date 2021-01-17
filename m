From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/openvpn: format with nixfmt-rfc-style
Date: Sun, 17 Jan 2021 15:58:12 +0000
Message-ID: <109643.patch.be9a761ea7cb@nixpkgs.nixlore.dev>
In-Reply-To: <109643@nixpkgs.nixlore.dev>
References: <109643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109643/commits/be9a761ea7cb156d0bdd93bb64dcf85ee54e0fb1
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/openvpn.nix | 595 +++++++++---------
 1 file changed, 312 insertions(+), 283 deletions(-)

diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
index 0145fdd9fe0d..e18875c6de50 100644
--- a/nixos/modules/services/networking/openvpn.nix
+++ b/nixos/modules/services/networking/openvpn.nix
@@ -16,28 +16,30 @@ let
 
   PATH = name: makeBinPath config.systemd.services."openvpn-${name}".path;
 
-  makeOpenVPNJob = cfg: name:
+  makeOpenVPNJob =
+    cfg: name:
     let
 
       configFile = pkgs.writeText "openvpn-config-${name}" (
-        generators.toKeyValue
-          {
-            mkKeyValue = key: value:
-              if hasAttr key scripts
-              then "${key} " + pkgs.writeShellScript "openvpn-${name}-${key}" (scripts.${key} value)
-              else if builtins.isBool value
-              then optionalString value key
-              else if builtins.isPath value
-              then "${key} ${value}"
-              else if builtins.isList value
-              then concatMapStringsSep "\n" (v: "${key} ${generators.mkValueStringDefault {} v}") value
-              else "${key} ${generators.mkValueStringDefault {} value}";
-          }
-          cfg.settings
+        generators.toKeyValue {
+          mkKeyValue =
+            key: value:
+            if hasAttr key scripts then
+              "${key} " + pkgs.writeShellScript "openvpn-${name}-${key}" (scripts.${key} value)
+            else if builtins.isBool value then
+              optionalString value key
+            else if builtins.isPath value then
+              "${key} ${value}"
+            else if builtins.isList value then
+              concatMapStringsSep "\n" (v: "${key} ${generators.mkValueStringDefault { } v}") value
+            else
+              "${key} ${generators.mkValueStringDefault { } value}";
+        } cfg.settings
       );
 
       scripts = {
-        up = script:
+        up =
+          script:
           let
             init = ''
               export PATH=${PATH name}
@@ -53,8 +55,7 @@ let
                 fi
               done
 
-              ${optionalString cfg.updateResolvConf
-                 "${pkgs.update-resolv-conf}/libexec/openvpn/update-resolv-conf"}
+              ${optionalString cfg.updateResolvConf "${pkgs.update-resolv-conf}/libexec/openvpn/update-resolv-conf"}
             '';
             # Add DNS settings given in foreign DHCP options to the resolv.conf of the netns.
             # Note that JoinsNamespaceOf="netns-${cfg.netns}.service" will not
@@ -88,126 +89,130 @@ let
               done
             '';
           in
-          if cfg.netns == null
-          then ''
-            ${init}
-            ${script}
-          ''
-          else ''
-            export PATH=${PATH name}
-            set -eux
-            ${setNetNSResolvConf}
-            ip link set dev '${cfg.settings.dev}' up netns '${cfg.netns}' mtu "$tun_mtu"
-            ip netns exec '${cfg.netns}' ${pkgs.writeShellScript "openvpn-${name}-up-netns.sh" ''
+          if cfg.netns == null then
+            ''
               ${init}
-              set -eux
+              ${script}
+            ''
+          else
+            ''
               export PATH=${PATH name}
-
-              ip link set dev lo up
-
-              netmask4="''${ifconfig_netmask:-30}"
-              netbits6="''${ifconfig_ipv6_netbits:-112}"
-              if [ -n "''${ifconfig_local-}" ]; then
-                if [ -n "''${ifconfig_remote-}" ]; then
-                  ip -4 addr replace \
-                    local "$ifconfig_local" \
-                    peer "$ifconfig_remote/$netmask4" \
-                    ''${ifconfig_broadcast:+broadcast "$ifconfig_broadcast"} \
-                    dev '${cfg.settings.dev}'
-                else
-                  ip -4 addr replace \
-                    local "$ifconfig_local/$netmask4" \
-                    ''${ifconfig_broadcast:+broadcast "$ifconfig_broadcast"} \
-                    dev '${cfg.settings.dev}'
+              set -eux
+              ${setNetNSResolvConf}
+              ip link set dev '${cfg.settings.dev}' up netns '${cfg.netns}' mtu "$tun_mtu"
+              ip netns exec '${cfg.netns}' ${pkgs.writeShellScript "openvpn-${name}-up-netns.sh" ''
+                ${init}
+                set -eux
+                export PATH=${PATH name}
+
+                ip link set dev lo up
+
+                netmask4="''${ifconfig_netmask:-30}"
+                netbits6="''${ifconfig_ipv6_netbits:-112}"
+                if [ -n "''${ifconfig_local-}" ]; then
+                  if [ -n "''${ifconfig_remote-}" ]; then
+                    ip -4 addr replace \
+                      local "$ifconfig_local" \
+                      peer "$ifconfig_remote/$netmask4" \
+                      ''${ifconfig_broadcast:+broadcast "$ifconfig_broadcast"} \
+                      dev '${cfg.settings.dev}'
+                  else
+                    ip -4 addr replace \
+                      local "$ifconfig_local/$netmask4" \
+                      ''${ifconfig_broadcast:+broadcast "$ifconfig_broadcast"} \
+                      dev '${cfg.settings.dev}'
+                  fi
                 fi
-              fi
-              if [ -n "''${ifconfig_ipv6_local-}" ]; then
-                if [ -n "''${ifconfig_ipv6_remote-}" ]; then
-                  ip -6 addr replace \
-                    local "$ifconfig_ipv6_local" \
-                    peer "$ifconfig_ipv6_remote/$netbits6" \
-                    dev '${cfg.settings.dev}'
-                else
-                  ip -6 addr replace \
-                    local "$ifconfig_ipv6_local/$netbits6" \
-                    dev '${cfg.settings.dev}'
+                if [ -n "''${ifconfig_ipv6_local-}" ]; then
+                  if [ -n "''${ifconfig_ipv6_remote-}" ]; then
+                    ip -6 addr replace \
+                      local "$ifconfig_ipv6_local" \
+                      peer "$ifconfig_ipv6_remote/$netbits6" \
+                      dev '${cfg.settings.dev}'
+                  else
+                    ip -6 addr replace \
+                      local "$ifconfig_ipv6_local/$netbits6" \
+                      dev '${cfg.settings.dev}'
+                  fi
                 fi
-              fi
-              set +eux
-              ${script}
-            ''}
-          '';
-        route-up = script:
-          if cfg.netns == null
-          then script
-          else ''
-            export PATH=${PATH name}
-            set -eux
-            ip netns exec '${cfg.netns}' ${pkgs.writeShellScript "openvpn-${name}-route-up-netns" ''
+                set +eux
+                ${script}
+              ''}
+            '';
+        route-up =
+          script:
+          if cfg.netns == null then
+            script
+          else
+            ''
               export PATH=${PATH name}
               set -eux
-              i=1
-              while
-                eval net=\"\''${route_network_$i-}\"
-                eval mask=\"\''${route_netmask_$i-}\"
-                eval gw=\"\''${route_gateway_$i-}\"
-                eval mtr=\"\''${route_metric_$i-}\"
-                [ -n "$net" ]
-              do
-                ip -4 route replace "$net/$mask" via "$gw" ''${mtr:+metric "$mtr"}
-                i=$(( i + 1 ))
-              done
-
-              if [ -n "''${route_vpn_gateway-}" ]; then
-                ip -4 route replace default via "$route_vpn_gateway"
-              fi
-
-              i=1
-              while
-                # There doesn't seem to be $route_ipv6_metric_<n>
-                # according to the manpage.
-                eval net=\"\''${route_ipv6_network_$i-}\"
-                eval gw=\"\''${route_ipv6_gateway_$i-}\"
-                [ -n "$net" ]
-              do
-                ip -6 route replace  "$net"  via "$gw"  metric 100
-                i=$(( i + 1 ))
-              done
+              ip netns exec '${cfg.netns}' ${pkgs.writeShellScript "openvpn-${name}-route-up-netns" ''
+                export PATH=${PATH name}
+                set -eux
+                i=1
+                while
+                  eval net=\"\''${route_network_$i-}\"
+                  eval mask=\"\''${route_netmask_$i-}\"
+                  eval gw=\"\''${route_gateway_$i-}\"
+                  eval mtr=\"\''${route_metric_$i-}\"
+                  [ -n "$net" ]
+                do
+                  ip -4 route replace "$net/$mask" via "$gw" ''${mtr:+metric "$mtr"}
+                  i=$(( i + 1 ))
+                done
+
+                if [ -n "''${route_vpn_gateway-}" ]; then
+                  ip -4 route replace default via "$route_vpn_gateway"
+                fi
 
-              # There's no $route_vpn_gateway for IPv6. It's not
-              # documented if OpenVPN includes default route in
-              # $route_ipv6_*. Set default route to remote VPN
-              # endpoint address if there is one. Use higher metric
-              # than $route_ipv6_* routes to give preference to a
-              # possible default route in them.
-              if [ -n "''${ifconfig_ipv6_remote-}" ]; then
-                ip -6 route replace default \
-                  via "$ifconfig_ipv6_remote" metric 200
-              fi
-              ${script}
-            ''}
-          '';
-        down = script:
+                i=1
+                while
+                  # There doesn't seem to be $route_ipv6_metric_<n>
+                  # according to the manpage.
+                  eval net=\"\''${route_ipv6_network_$i-}\"
+                  eval gw=\"\''${route_ipv6_gateway_$i-}\"
+                  [ -n "$net" ]
+                do
+                  ip -6 route replace  "$net"  via "$gw"  metric 100
+                  i=$(( i + 1 ))
+                done
+
+                # There's no $route_vpn_gateway for IPv6. It's not
+                # documented if OpenVPN includes default route in
+                # $route_ipv6_*. Set default route to remote VPN
+                # endpoint address if there is one. Use higher metric
+                # than $route_ipv6_* routes to give preference to a
+                # possible default route in them.
+                if [ -n "''${ifconfig_ipv6_remote-}" ]; then
+                  ip -6 route replace default \
+                    via "$ifconfig_ipv6_remote" metric 200
+                fi
+                ${script}
+              ''}
+            '';
+        down =
+          script:
           let
             init = ''
               export PATH=${PATH name}
-              ${optionalString cfg.updateResolvConf
-                 "${pkgs.update-resolv-conf}/libexec/openvpn/update-resolv-conf"}
+              ${optionalString cfg.updateResolvConf "${pkgs.update-resolv-conf}/libexec/openvpn/update-resolv-conf"}
             '';
           in
-          if cfg.netns == null
-          then ''
-            ${init}
-            ${script}
-          ''
-          else ''
-            export PATH=${PATH name}
-            ip netns exec '${cfg.netns}' ${pkgs.writeShellScript "openvpn-${name}-down-netns.sh" ''
+          if cfg.netns == null then
+            ''
               ${init}
               ${script}
-            ''}
-            rm -f /etc/netns/'${cfg.netns}'/resolv.conf
-          '';
+            ''
+          else
+            ''
+              export PATH=${PATH name}
+              ip netns exec '${cfg.netns}' ${pkgs.writeShellScript "openvpn-${name}-down-netns.sh" ''
+                ${init}
+                ${script}
+              ''}
+              rm -f /etc/netns/'${cfg.netns}'/resolv.conf
+            '';
       };
 
     in
@@ -298,166 +303,187 @@ in
         attribute name.
       '';
 
-      type = with types; attrsOf (submodule ({ name, config, options, ... }: {
-
-          options = rec {
-          enable = mkEnableOption "OpenVPN server" // { default = true; };
-
-          settings = mkOption {
-            description = ''
-              Configuration of this OpenVPN instance.  See
-              {manpage}`openvpn(8)`
-              for details.
-
-                To import an external config file, use the following definition:
-                `config = "config /path/to/config.ovpn"`
-              '';
-
-            default = { };
-            type = types.submodule {
-              freeformType = with types;
-                attrsOf (
-                  nullOr (
-                    oneOf [
-                      bool
-                      int
-                      str
-                      path
-                      (listOf (oneOf [ bool int str path ]))
-                    ]
-                  )
-                );
-              options.dev = mkOption {
-                default = null;
-                type = types.str;
-                description = ''
-                  Shell commands executed when the instance is starting.
-                '';
-              };
-              options.down = mkOption {
-                default = "";
-                type = types.lines;
-                description = ''
-                  Shell commands executed when the instance is shutting down.
-                '';
-              };
-              options.errors-to-stderr = mkOption {
-                default = true;
-                type = types.bool;
-                description = ''
-                  Output errors to stderr instead of stdout
-                  unless log output is redirected by one of the `--log` options.
-                '';
-              };
-              options.route-up = mkOption {
-                default = "";
-                type = types.lines;
-                description = ''
-                  Run command after routes are added.
-                '';
-              };
-              options.up = mkOption {
-                default = "";
-                type = types.lines;
-                description = ''
-                  Shell commands executed when the instance is starting.
-                '';
-              };
-              options.script-security = mkOption {
-                default = 1;
-                type = types.enum [ 1 2 3 ];
-                description = ''
-                  - 1 — (Default) Only call built-in executables such as ifconfig, ip, route, or netsh.
-                  - 2 — Allow calling of built-in executables and user-defined scripts.
-                  - 3 — Allow passwords to be passed to scripts via environmental variables (potentially unsafe).
-                '';
-              };
-            };
-          };
-
-          autoStart = mkOption {
-            default = true;
-            type = types.bool;
-            description = "Whether this OpenVPN instance should be started automatically.";
-          };
-
-          # Legacy options
-          down = (elemAt settings.type.functor.payload.modules 0).options.down;
-          up = (elemAt settings.type.functor.payload.modules 0).options.up;
-
-          updateResolvConf = mkOption {
-            default = false;
-            type = types.bool;
-            description = ''
-              Use the script from the update-resolv-conf package to automatically
-              update resolv.conf with the DNS information provided by openvpn. The
-              script will be run after the "up" commands and before the "down" commands.
-            '';
-          };
+      type =
+        with types;
+        attrsOf (
+          submodule (
+            {
+              name,
+              config,
+              options,
+              ...
+            }:
+            {
 
-            authUserPass = mkOption {
-              default = null;
-              description = ''
-                This option can be used to store the username / password credentials
-                with the "auth-user-pass" authentication method.
-
-                You can either provide an attribute set of `username` and `password`,
-                or the path to a file containing the credentials on two lines.
-
-                WARNING: If you use an attribute set, this option will put the credentials WORLD-READABLE into the Nix store!
-              '';
-              type = types.nullOr (
-                types.oneOf [
-                  types.singleLineStr
-                  (types.submodule {
-                    options = {
-                      username = mkOption {
-                        description = "The username to store inside the credentials file.";
-                        type = types.str;
-                      };
-
-                      password = mkOption {
-                        description = "The password to store inside the credentials file.";
-                        type = types.str;
-                      };
+              options = rec {
+                enable = mkEnableOption "OpenVPN server" // {
+                  default = true;
+                };
+
+                settings = mkOption {
+                  description = ''
+                    Configuration of this OpenVPN instance.  See
+                    {manpage}`openvpn(8)`
+                    for details.
+
+                      To import an external config file, use the following definition:
+                      `config = "config /path/to/config.ovpn"`
+                  '';
+
+                  default = { };
+                  type = types.submodule {
+                    freeformType =
+                      with types;
+                      attrsOf (
+                        nullOr (oneOf [
+                          bool
+                          int
+                          str
+                          path
+                          (listOf (oneOf [
+                            bool
+                            int
+                            str
+                            path
+                          ]))
+                        ])
+                      );
+                    options.dev = mkOption {
+                      default = null;
+                      type = types.str;
+                      description = ''
+                        Shell commands executed when the instance is starting.
+                      '';
                     };
-                  })
-                ]
-              );
-            };
-
-          netns = mkOption {
-            default = null;
-            type = with types; nullOr str;
-            description = "Network namespace.";
-          };
-          };
+                    options.down = mkOption {
+                      default = "";
+                      type = types.lines;
+                      description = ''
+                        Shell commands executed when the instance is shutting down.
+                      '';
+                    };
+                    options.errors-to-stderr = mkOption {
+                      default = true;
+                      type = types.bool;
+                      description = ''
+                        Output errors to stderr instead of stdout
+                        unless log output is redirected by one of the `--log` options.
+                      '';
+                    };
+                    options.route-up = mkOption {
+                      default = "";
+                      type = types.lines;
+                      description = ''
+                        Run command after routes are added.
+                      '';
+                    };
+                    options.up = mkOption {
+                      default = "";
+                      type = types.lines;
+                      description = ''
+                        Shell commands executed when the instance is starting.
+                      '';
+                    };
+                    options.script-security = mkOption {
+                      default = 1;
+                      type = types.enum [
+                        1
+                        2
+                        3
+                      ];
+                      description = ''
+                        - 1 — (Default) Only call built-in executables such as ifconfig, ip, route, or netsh.
+                        - 2 — Allow calling of built-in executables and user-defined scripts.
+                        - 3 — Allow passwords to be passed to scripts via environmental variables (potentially unsafe).
+                      '';
+                    };
+                  };
+                };
+
+                autoStart = mkOption {
+                  default = true;
+                  type = types.bool;
+                  description = "Whether this OpenVPN instance should be started automatically.";
+                };
+
+                # Legacy options
+                down = (elemAt settings.type.functor.payload.modules 0).options.down;
+                up = (elemAt settings.type.functor.payload.modules 0).options.up;
+
+                updateResolvConf = mkOption {
+                  default = false;
+                  type = types.bool;
+                  description = ''
+                    Use the script from the update-resolv-conf package to automatically
+                    update resolv.conf with the DNS information provided by openvpn. The
+                    script will be run after the "up" commands and before the "down" commands.
+                  '';
+                };
+
+                authUserPass = mkOption {
+                  default = null;
+                  description = ''
+                    This option can be used to store the username / password credentials
+                    with the "auth-user-pass" authentication method.
+
+                    You can either provide an attribute set of `username` and `password`,
+                    or the path to a file containing the credentials on two lines.
+
+                    WARNING: If you use an attribute set, this option will put the credentials WORLD-READABLE into the Nix store!
+                  '';
+                  type = types.nullOr (
+                    types.oneOf [
+                      types.singleLineStr
+                      (types.submodule {
+                        options = {
+                          username = mkOption {
+                            description = "The username to store inside the credentials file.";
+                            type = types.str;
+                          };
+
+                          password = mkOption {
+                            description = "The password to store inside the credentials file.";
+                            type = types.str;
+                          };
+                        };
+                      })
+                    ]
+                  );
+                };
+
+                netns = mkOption {
+                  default = null;
+                  type = with types; nullOr str;
+                  description = "Network namespace.";
+                };
+              };
 
-        config.settings = mkMerge
-          [
-            (mkIf (config.netns != null) {
-              # Useless to setup the interface
-              # because moving it to the netns will reset it
-              ifconfig-noexec = true;
-              route-noexec = true;
-              script-security = 2;
-            })
-            (mkIf (config.authUserPass != null) {
-              auth-user-pass = pkgs.writeText "openvpn-auth-user-pass-${name}" ''
-                ${config.authUserPass.username}
-                ${config.authUserPass.password}
-              '';
-            })
-            (mkIf config.updateResolvConf {
-              script-security = 2;
-            })
-            {
-              # Aliases legacy options
-              down = modules.mkAliasAndWrapDefsWithPriority id (options.down or { });
-              up = modules.mkAliasAndWrapDefsWithPriority id (options.up or { });
+              config.settings = mkMerge [
+                (mkIf (config.netns != null) {
+                  # Useless to setup the interface
+                  # because moving it to the netns will reset it
+                  ifconfig-noexec = true;
+                  route-noexec = true;
+                  script-security = 2;
+                })
+                (mkIf (config.authUserPass != null) {
+                  auth-user-pass = pkgs.writeText "openvpn-auth-user-pass-${name}" ''
+                    ${config.authUserPass.username}
+                    ${config.authUserPass.password}
+                  '';
+                })
+                (mkIf config.updateResolvConf {
+                  script-security = 2;
+                })
+                {
+                  # Aliases legacy options
+                  down = modules.mkAliasAndWrapDefsWithPriority id (options.down or { });
+                  up = modules.mkAliasAndWrapDefsWithPriority id (options.up or { });
+                }
+              ];
             }
-          ];
-      }));
+          )
+        );
 
     };
 
@@ -473,9 +499,12 @@ in
 
   config = mkIf (enabledServers != { }) {
 
-    systemd.services = (listToAttrs (mapAttrsToList
-      (name: value: nameValuePair "openvpn-${name}"
-        (makeOpenVPNJob value name)) enabledServers))
+    systemd.services =
+      (listToAttrs (
+        mapAttrsToList (
+          name: value: nameValuePair "openvpn-${name}" (makeOpenVPNJob value name)
+        ) enabledServers
+      ))
       // restartService;
 
     environment.systemPackages = [ cfg.package ];
