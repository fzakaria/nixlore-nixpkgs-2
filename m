From: "Mewp" <github@mewp.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bind: add support for dynamic zone updates
Date: Fri, 04 Jun 2021 20:57:58 +0000
Message-ID: <125733.patch.a5867939a29c@nixpkgs.nixlore.dev>
In-Reply-To: <125733@nixpkgs.nixlore.dev>
References: <125733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125733/commits/a5867939a29c3b52ac41b7b0de99927301e0bdcf
X-GitHub-Login: Mewp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, if one set `allow-update { ... }` in extraConfig, bind would
be unhappy with the fact that the zones were in a read-only directory.

This change copies the updateable zones to a writable location before
starting bind, so it can write zone changelogs along them.
---
 nixos/modules/services/networking/bind.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 20eef2c3455b..5e4b043607b1 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -34,6 +34,11 @@ let
         description = "Addresses who may request zone transfers.";
         default = [ ];
       };
+      allowUpdates = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to allow updates via rfc 2136.";
+      };
       extraConfig = mkOption {
         type = types.str;
         description = "Extra zone config to be appended at the end of the zone section.";
@@ -42,6 +47,7 @@ let
     };
   };
 
+  updateableZones = filter (zone: zone.allowUpdates) (attrValues cfg.zones);
   confFile = pkgs.writeText "named.conf"
     ''
       include "/etc/bind/rndc.key";
@@ -67,11 +73,11 @@ let
       ${cfg.extraConfig}
 
       ${ concatMapStrings
-          ({ name, file, master ? true, slaves ? [], masters ? [], extraConfig ? "" }:
+          ({ name, file, master ? true, slaves ? [], masters ? [], allowUpdates ? false, extraConfig ? "" }:
             ''
               zone "${name}" {
                 type ${if master then "master" else "slave"};
-                file "${file}";
+                file "${if allowUpdates then "/var/db/${name}" else file}";
                 ${ if master then
                    ''
                      allow-transfer {
@@ -86,12 +92,19 @@ let
                    ''
                 }
                 allow-query { any; };
+                ${optionalString allowUpdates "allow-update { key rndc-key; };"}
                 ${extraConfig}
               };
             '')
           (attrValues cfg.zones) }
     '';
 
+    copyUpdateableZones = optionalString ((length updateableZones) > 0) ''
+      mkdir -m 0755 -p /var/db/bind
+      chown ${bindUser} /var/db/bind
+      ${lib.concatMapStrings (zone: "[ -e /var/db/bind/${zone.name} ] && rm /var/db/bind/${zone.name}\n") updateableZones}
+      ${lib.concatMapStrings (zone: "cp ${zone.file} /var/db/bind/${zone.name}\n") updateableZones}
+    '';
 in
 
 {
@@ -227,6 +240,7 @@ in
         if ! [ -f "/etc/bind/rndc.key" ]; then
           ${pkgs.bind.out}/sbin/rndc-confgen -c /etc/bind/rndc.key -u ${bindUser} -a -A hmac-sha256 2>/dev/null
         fi
+        ${copyUpdateableZones}
 
         ${pkgs.coreutils}/bin/mkdir -p /run/named
         chown ${bindUser} /run/named
