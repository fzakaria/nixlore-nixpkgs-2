From: =?utf-8?q?Martin_Erts=C3=A5s?= <martiert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bind: Support defining the zone file using nix expressions
Date: Tue, 14 Mar 2023 06:39:45 +0000
Message-ID: <221120.patch.b1a01697735a@nixpkgs.nixlore.dev>
In-Reply-To: <221120@nixpkgs.nixlore.dev>
References: <221120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221120/commits/b1a01697735a4a77c9fcabceb10e60850b657699
X-GitHub-Login: martiert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes the need to manually write a zone file for bind, and it can
instead be defined in nix expressions.
---
 nixos/modules/services/networking/bind.nix | 199 ++++++++++++++++++++-
 1 file changed, 198 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index f963e341546c..6816fe7832f7 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -12,6 +12,68 @@ let
 
   bindZoneCoerce = list: builtins.listToAttrs (lib.forEach list (zone: { name = zone.name; value = zone; }));
 
+  makeSOARecord = soa: ''
+@ ${toString soa.ttl} SOA  ${soa.nameserver} (
+                      ${soa.admin}
+                      ${toString soa.serial}
+                      ${toString soa.refresh}
+                      ${toString soa.retry}
+                      ${toString soa.expire}
+                      ${toString soa.ttl})'';
+
+  identity = _: value: value;
+
+  makeGenericRecord = name: value: "${name} ${toString value.ttl} ${value.type} ${value.value}";
+  makeGenericRecords = transformation: records:
+      concatStringsSep "\n" (mapAttrsToList makeGenericRecord (mapAttrs transformation records));
+
+  makeNSRecords = records:
+    let
+      transformNS = _: value: value // { type = "NS"; };
+    in
+      makeGenericRecords transformNS records;
+  makeMXRecords = records:
+    let
+      transformMX = _: record: record // {
+        type = "MX";
+        value = "${toString record.priority} ${record.value}";
+      };
+    in
+      makeGenericRecords transformMX records;
+
+
+  makeZoneFile = name: records: pkgs.writeTextFile {
+    name = "${name}.zone";
+    text = ''$ORIGIN ${name}.
+${makeSOARecord records.SOA}
+${makeNSRecords records.NS}
+${makeGenericRecords identity records.A}
+${makeGenericRecords identity records.AAAA}
+${makeGenericRecords identity records.CNAME}
+${makeGenericRecords identity records.TXT}
+${makeMXRecords records.MX}
+      '';
+  };
+
+  defaultDNSRecord = type: ttl: types.submodule {
+    options = {
+      type = mkOption {
+        type = types.str;
+        default = type;
+        description = lib.mdDoc "Type of this DNS record";
+      };
+      ttl = mkOption {
+        type = types.int;
+        default = ttl;
+        description = lib.mdDoc "TTL for this record";
+      };
+      value = mkOption {
+        type = types.str;
+        description = lib.mdDoc "value of this record";
+      };
+    };
+  };
+
   bindZoneOptions = { name, config, ... }: {
     options = {
       name = mkOption {
@@ -25,8 +87,143 @@ let
       };
       file = mkOption {
         type = types.either types.str types.path;
+        default = makeZoneFile name config.records;
+        defaultText = "Generated from records";
         description = lib.mdDoc "Zone file resource records contain columns of data, separated by whitespace, that define the record.";
       };
+      records = mkOption {
+        description = lib.mdDoc "Record entries for this zone";
+        default = {};
+        type = types.submodule {
+          options = {
+            ttl = mkOption {
+              type = types.int;
+              default = 60;
+              description = lib.mdDoc "Default TTL for records in this zone";
+            };
+            SOA = mkOption {
+              description = lib.mdDoc "SOA record entry";
+              type = types.submodule {
+                options = {
+                  nameserver = mkOption {
+                    type = types.str;
+                    description = lib.mdDoc "Default nameserver for this SOA record";
+                  };
+                  admin = mkOption {
+                    type = types.str;
+                    description = lib.mdDoc "Admin address for the zone";
+                  };
+                  serial = mkOption {
+                    type = types.int;
+                    description = lib.mdDoc "Serial number for the zone";
+                  };
+                  refresh = mkOption {
+                    type = types.int;
+                    description = lib.mdDoc "Length of time before secondary servers should pull new SOA record";
+                  };
+                  retry = mkOption {
+                    type = types.int;
+                    description = lib.mdDoc "Length of time before asking for an update if server is unresponsive";
+                  };
+                  expire = mkOption {
+                    type = types.int;
+                    description = lib.mdDoc "Length of time before secondary servers should stop polling an unresponsive server";
+                  };
+                  ttl = mkOption {
+                    type = types.int;
+                    default = config.records.ttl;
+                    description = lib.mdDoc "TTL for the SOA record";
+                  };
+                };
+              };
+            };
+            NS = mkOption {
+              description = lib.mdDoc "NS record entries";
+              default = {};
+              example = {
+                "foo" = {
+                  ttl = 60;
+                  value  = "ns1.example.com.";
+                };
+              };
+              type = types.attrsOf (defaultDNSRecord "NS" config.records.ttl);
+            };
+            A = mkOption {
+              description = lib.mdDoc "A record entries";
+              default = {};
+              example = {
+                "foo" = {
+                  ttl = 60;
+                  value  = "192.0.1.2";
+                };
+              };
+              type = types.attrsOf (defaultDNSRecord "A" config.records.ttl);
+            };
+            AAAA = mkOption {
+              description = lib.mdDoc "AAAA record entries";
+              default = {};
+              example = {
+                "foo" = {
+                  ttl = 60;
+                  value  = "2001:420::2617:de4::d87f:2092";
+                };
+              };
+              type = types.attrsOf (defaultDNSRecord "AAAA" config.records.ttl);
+            };
+            CNAME = mkOption {
+              description = lib.mdDoc "CNAME record entries";
+              default = {};
+              example = {
+                "foo" = {
+                  ttl = 60;
+                  value  = "bar.zone.org";
+                };
+              };
+              type = types.attrsOf (defaultDNSRecord "CNAME" config.records.ttl);
+            };
+            TXT = mkOption {
+              description = lib.mdDoc "TXT record entries";
+              default = {};
+              example = {
+                "foo" = {
+                  ttl = 60;
+                  value  = "Wohooo, a TXT entry in my DNS entries";
+                };
+              };
+              type = types.attrsOf (defaultDNSRecord "TXT" config.records.ttl);
+            };
+            MX = mkOption {
+              description = lib.mdDoc "MX record entries";
+              default = {};
+              example = {
+                "foo" = {
+                  ttl = 60;
+                  value  = "mailhost1.example.com";
+                  priority = 10;
+                };
+              };
+              type = types.attrsOf (types.submodule {
+                options = {
+                  ttl = mkOption {
+                    type = types.int;
+                    default = config.records.ttl;
+                    description = lib.mdDoc "TTL for this DNS entry";
+                  };
+                  value = mkOption {
+                    type = types.str;
+                    description = lib.mdDoc "Value for this MX record";
+                  };
+                  priority = mkOption {
+                    type = types.int;
+                    description = lib.mdDoc "Priority for this MX record";
+                  };
+                };
+              });
+            };
+
+          };
+        };
+      };
       masters = mkOption {
         type = types.listOf types.str;
         description = lib.mdDoc "List of servers for inclusion in stub and secondary zones.";
@@ -69,7 +266,7 @@ let
       ${cfg.extraConfig}
 
       ${ concatMapStrings
-          ({ name, file, master ? true, slaves ? [], masters ? [], extraConfig ? "" }:
+          ({ name, file, records, master ? true, slaves ? [], masters ? [], extraConfig ? "" }:
             ''
               zone "${name}" {
                 type ${if master then "master" else "slave"};
