From: "Malte Voos" <malte@malvo.ml>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/acme: Add option to make certificates world readable
Date: Sat, 03 Apr 2021 19:42:24 +0000
Message-ID: <118428.patch.fc01fab1502a@nixpkgs.nixlore.dev>
In-Reply-To: <118428@nixpkgs.nixlore.dev>
References: <118428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118428/commits/fc01fab1502ad913b81d256057663d24ecb35a7d
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
index eb3599b924d7..3435a6f1b3df 100644
--- a/nixos/modules/security/acme.nix
+++ b/nixos/modules/security/acme.nix
@@ -68,7 +68,7 @@ let
     '' + (concatStringsSep "\n" (mapAttrsToList (cert: data: ''
       for fixpath in ${escapeShellArg cert} .lego/${escapeShellArg cert}; do
         if [ -d "$fixpath" ]; then
-          chmod -R u=rwX,g=rX,o= "$fixpath"
+          chmod -R u=rwX,g=rX,o=${optionalString data.worldReadable "rX"} "$fixpath"
           chown -R acme:${data.group} "$fixpath"
         fi
       done
@@ -94,6 +94,7 @@ let
     acmeServer = if data.server != null then data.server else cfg.server;
     useDns = data.dnsProvider != null;
     destPath = "/var/lib/acme/${cert}";
+    certPermissions = if data.worldReadable then "644" else "640";
     selfsignedDeps = optionals (cfg.preliminarySelfsigned) [ "acme-selfsigned-${cert}.service" ];
 
     # Minica and lego have a "feature" which replaces * with _. We need
@@ -159,8 +160,7 @@ let
 
   in {
     inherit accountHash cert selfsignedDeps;
-
-    group = data.group;
+    inherit (data) group worldReadable;
 
     renewTimer = {
       description = "Renew ACME Certificate for ${cert}";
@@ -220,7 +220,7 @@ let
         cat cert.pem chain.pem > fullchain.pem
         cat key.pem fullchain.pem > full.pem
 
-        chmod 640 *
+        chmod ${certPermissions} *
 
         # Group might change between runs, re-apply it
         chown 'acme:${data.group}' *
@@ -340,7 +340,7 @@ let
         fi
 
         mv domainhash.txt certificates/
-        chmod 640 certificates/*
+        chmod ${certPermissions} certificates/*
         chmod -R u=rwX,g=,o= accounts/*
 
         # Group might change between runs, re-apply it
@@ -424,6 +424,16 @@ let
         description = "Group running the ACME client.";
       };
 
+      worldReadable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Makes the certificate files world readable. This alleviates the need
+          to add deamon users to the <literal>acme</literal> group, at the cost
+          of decreased security.
+        '';
+      };
+
       postRun = mkOption {
         type = types.lines;
         default = "";
