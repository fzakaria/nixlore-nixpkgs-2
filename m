From: "Sarah Brofeldt" <sarah@qtr.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/prometheus: add environmentVariables
Date: Wed, 23 Jun 2021 11:26:49 +0000
Message-ID: <127889.patch.85cfca89dd7b@nixpkgs.nixlore.dev>
In-Reply-To: <127889@nixpkgs.nixlore.dev>
References: <127889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127889/commits/85cfca89dd7b05b501d6e44000525aad20c4eccb
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commits limits runtime substitution to the variables mentioned in
the `environmentVariables` list, thereby fixing prometheus match groups
as long as no match group overlaps with the list.
---
 .../monitoring/prometheus/default.nix         | 30 +++++++++++++++++--
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index e08f23d8eb04..0d0cebc54d51 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -747,7 +747,8 @@ in {
         the option value in Nix and setting these variables accordingly in the
         environment file.
 
-        Environment variables from this file will be interpolated into the
+        Environment variables from this file that are present in
+        <option>environmentVariables</option> will be interpolated into the
         config file using envsubst with this syntax:
         <literal>$ENVIRONMENT ''${VARIABLE}</literal>
 
@@ -772,6 +773,22 @@ in {
       '';
     };
 
+    environmentVariables = mkOption {
+      type = types.listOf types.str;
+      default = [];
+      example = ["$FOO" "$bar"];
+      description = ''
+        Environment variables to interpolate into the final configuration from
+        <option>environmentFile</option>.
+
+        Note that Prometheus match groups share the same syntax as the
+        environment substitution mechanism, so if the Prometheus configurations
+        uses eg. the match group <literal>''${1}</literal> in your Prometheus
+        configuration, <literal>$1</literal> must not be present in this list,
+        or it will get substituted before startup of Prometheus.
+      '';
+    };
+
     configText = mkOption {
       type = types.nullOr types.lines;
       default = null;
@@ -919,6 +936,11 @@ in {
           '';
         }
       )
+      {
+        assertion = cfg.environmentFile != null -> cfg.environmentVariables != [];
+        message = "
+          services.prometheus.environmentFile is set, but services.prometheus.environmentVariables is empty. Every variable that should be substituted must be contained in services.prometheus.environmentVariables.";
+      }
     ];
 
     users.groups.prometheus.gid = config.ids.gids.prometheus;
@@ -931,8 +953,10 @@ in {
       wantedBy = [ "multi-user.target" ];
       after    = [ "network.target" ];
       preStart = ''
-         ${lib.getBin pkgs.envsubst}/bin/envsubst -o "/run/prometheus/prometheus-substituted.yaml" \
-                                                  -i "${prometheusYml}"
+         ${lib.getBin pkgs.gettext}/bin/envsubst \
+          '${lib.concatStringsSep " " cfg.environmentVariables}' \
+           < "${prometheusYml}" \
+           > "/run/prometheus/prometheus-substituted.yaml"
       '';
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/prometheus" +
