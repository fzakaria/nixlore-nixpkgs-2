From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bind: clean up formatting
Date: Sat, 08 Jan 2022 23:46:57 +0000
Message-ID: <154068.patch.f2e7e7ce583c@nixpkgs.nixlore.dev>
In-Reply-To: <154068@nixpkgs.nixlore.dev>
References: <154068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154068/commits/f2e7e7ce583ca76d07358c54b578d53a07ebb138
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bind.nix | 274 +++++++++++----------
 1 file changed, 140 insertions(+), 134 deletions(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 2045612ec054..579bb0b4d92a 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -3,7 +3,6 @@
 with lib;
 
 let
-
   cfg = config.services.bind;
 
   bindPkg = config.services.bind.package;
@@ -17,29 +16,48 @@ let
       name = mkOption {
         type = types.str;
         default = name;
-        description = "Name of the zone.";
+        description = ''
+          Name of the zone.
+        '';
       };
+
       master = mkOption {
-        description = "Master=false means slave server";
         type = types.bool;
+        default = true;
+        description = ''
+          Whether this server hosts this zone as a master or a slave.
+        '';
       };
+
       file = mkOption {
         type = types.either types.str types.path;
-        description = "Zone file resource records contain columns of data, separated by whitespace, that define the record.";
+        description = ''
+          Zone file resource records contain columns of data, separated by whitespace, that define the record.
+        '';
       };
+
       masters = mkOption {
         type = types.listOf types.str;
-        description = "List of servers for inclusion in stub and secondary zones.";
+        default = [ ];
+        description = ''
+          List of servers for inclusion in stub and secondary zones.
+        '';
       };
+
       slaves = mkOption {
         type = types.listOf types.str;
-        description = "Addresses who may request zone transfers.";
         default = [ ];
+        description = ''
+          Addresses who may request zone transfers.
+        '';
       };
+
       extraConfig = mkOption {
         type = types.str;
-        description = "Extra zone config to be appended at the end of the zone section.";
         default = "";
+        description = ''
+          Extra zone config to be appended at the end of the zone section.
+        '';
       };
     };
   };
@@ -68,8 +86,8 @@ let
 
       ${cfg.extraConfig}
 
-      ${ concatMapStrings
-          ({ name, file, master ? true, slaves ? [], masters ? [], extraConfig ? "" }:
+      ${concatMapStrings
+          ({ name, file, master, slaves, masters, extraConfig }:
             ''
               zone "${name}" {
                 type ${if master then "master" else "slave"};
@@ -91,149 +109,137 @@ let
                 ${extraConfig}
               };
             '')
-          (attrValues cfg.zones) }
+          (attrValues cfg.zones)}
     '';
-
 in
-
 {
+  options.services.bind = {
+    enable = mkEnableOption "BIND domain name server";
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.bind;
+      defaultText = literalExpression "pkgs.bind";
+      description = ''
+        The BIND package to use.
+      '';
+    };
 
-  ###### interface
-
-  options = {
-
-    services.bind = {
-
-      enable = mkEnableOption "BIND domain name server";
-
-
-      package = mkOption {
-        type = types.package;
-        default = pkgs.bind;
-        defaultText = literalExpression "pkgs.bind";
-        description = "The BIND package to use.";
-      };
-
-      cacheNetworks = mkOption {
-        default = [ "127.0.0.0/24" ];
-        type = types.listOf types.str;
-        description = "
-          What networks are allowed to use us as a resolver.  Note
-          that this is for recursive queries -- all networks are
-          allowed to query zones configured with the `zones` option.
-          It is recommended that you limit cacheNetworks to avoid your
-          server being used for DNS amplification attacks.
-        ";
-      };
+    cacheNetworks = mkOption {
+      type = types.listOf types.str;
+      default = [ "127.0.0.0/24" ];
+      description = ''
+        What networks are allowed to use us as a resolver.  Note
+        that this is for recursive queries -- all networks are
+        allowed to query zones configured with the `zones` option.
+        It is recommended that you limit cacheNetworks to avoid your
+        server being used for DNS amplification attacks.
+      '';
+    };
 
-      blockedNetworks = mkOption {
-        default = [ ];
-        type = types.listOf types.str;
-        description = "
-          What networks are just blocked.
-        ";
-      };
+    blockedNetworks = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      description = ''
+        What networks are just blocked.
+      '';
+    };
 
-      ipv4Only = mkOption {
-        default = false;
-        type = types.bool;
-        description = "
-          Only use ipv4, even if the host supports ipv6.
-        ";
-      };
+    ipv4Only = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Only use IPv4, even if the host supports IPv6.
+      '';
+    };
 
-      forwarders = mkOption {
-        default = config.networking.nameservers;
-        defaultText = literalExpression "config.networking.nameservers";
-        type = types.listOf types.str;
-        description = "
-          List of servers we should forward requests to.
-        ";
-      };
+    forwarders = mkOption {
+      type = types.listOf types.str;
+      default = config.networking.nameservers;
+      defaultText = literalExpression "config.networking.nameservers";
+      description = ''
+        List of servers we should forward requests to.
+      '';
+    };
 
-      forward = mkOption {
-        default = "first";
-        type = types.enum ["first" "only"];
-        description = "
-          Whether to forward 'first' (try forwarding but lookup directly if forwarding fails) or 'only'.
-        ";
-      };
+    forward = mkOption {
+      type = types.enum [ "first" "only" ];
+      default = "first";
+      description = ''
+        Whether to forward 'first' (try forwarding but lookup directly if forwarding fails) or 'only'.
+      '';
+    };
 
-      listenOn = mkOption {
-        default = [ "any" ];
-        type = types.listOf types.str;
-        description = "
-          Interfaces to listen on.
-        ";
-      };
+    listenOn = mkOption {
+      type = types.listOf types.str;
+      default = [ "any" ];
+      description = ''
+        Interfaces to listen on.
+      '';
+    };
 
-      listenOnIpv6 = mkOption {
-        default = [ "any" ];
-        type = types.listOf types.str;
-        description = "
-          Ipv6 interfaces to listen on.
-        ";
-      };
+    listenOnIpv6 = mkOption {
+      type = types.listOf types.str;
+      default = [ "any" ];
+      description = ''
+        IPv6 interfaces to listen on.
+      '';
+    };
 
-      directory = mkOption {
-        type = types.str;
-        default = "/run/named";
-        description = "Working directory of BIND.";
-      };
+    directory = mkOption {
+      type = types.str;
+      default = "/run/named";
+      description = ''
+        Working directory of BIND.
+      '';
+    };
 
-      zones = mkOption {
-        default = [ ];
-        type = with types; coercedTo (listOf attrs) bindZoneCoerce (attrsOf (types.submodule bindZoneOptions));
-        description = "
-          List of zones we claim authority over.
-        ";
-        example = {
-          "example.com" = {
-            master = false;
-            file = "/var/dns/example.com";
-            masters = [ "192.168.0.1" ];
-            slaves = [ ];
-            extraConfig = "";
-          };
+    zones = mkOption {
+      type = with types; coercedTo (listOf attrs) bindZoneCoerce (attrsOf (types.submodule bindZoneOptions));
+      default = [ ];
+      description = ''
+        List of zones we claim authority over.
+      '';
+      example = {
+        "example.com" = {
+          master = false;
+          file = "/var/dns/example.com";
+          masters = [ "192.168.0.1" ];
+          slaves = [ ];
+          extraConfig = "";
         };
       };
+    };
 
-      extraConfig = mkOption {
-        type = types.lines;
-        default = "";
-        description = "
-          Extra lines to be added verbatim to the generated named configuration file.
-        ";
-      };
-
-      extraOptions = mkOption {
-        type = types.lines;
-        default = "";
-        description = ''
-          Extra lines to be added verbatim to the options section of the
-          generated named configuration file.
-        '';
-      };
-
-      configFile = mkOption {
-        type = types.path;
-        default = confFile;
-        defaultText = literalExpression "confFile";
-        description = "
-          Overridable config file to use for named. By default, that
-          generated by nixos.
-        ";
-      };
+    extraConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Extra lines to be added verbatim to the generated named configuration file.
+      '';
+    };
 
+    extraOptions = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Extra lines to be added verbatim to the options section of the
+        generated named configuration file.
+      '';
     };
 
+    configFile = mkOption {
+      type = types.path;
+      default = confFile;
+      defaultText = literalExpression "confFile";
+      description = ''
+        Overridable config file to use for named. By default, this is
+        generated by NixOS.
+      '';
+    };
   };
 
-
-  ###### implementation
-
   config = mkIf cfg.enable {
-
     networking.resolvconf.useLocalResolver = mkDefault true;
 
     users.users.${bindUser} =
@@ -242,7 +248,7 @@ in
         description = "BIND daemon user";
         isSystemUser = true;
       };
-    users.groups.${bindUser} = {};
+    users.groups.${bindUser} = { };
 
     systemd.services.bind = {
       description = "BIND Domain Name Server";
@@ -255,10 +261,10 @@ in
           ${bindPkg.out}/sbin/rndc-confgen -c /etc/bind/rndc.key -u ${bindUser} -a -A hmac-sha256 2>/dev/null
         fi
 
-        ${pkgs.coreutils}/bin/mkdir -p /run/named
+        mkdir -p /run/named
         chown ${bindUser} /run/named
 
-        ${pkgs.coreutils}/bin/mkdir -p ${cfg.directory}
+        mkdir -p ${cfg.directory}
         chown ${bindUser} ${cfg.directory}
       '';
 
