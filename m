From: "Kai Wohlfahrt" <kai.wohlfahrt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] nixos/openldap: Pick some PR nits
Date: Mon, 03 Aug 2020 14:28:34 +0000
Message-ID: <94610.patch.d05061c5cdd5@nixpkgs.nixlore.dev>
In-Reply-To: <94610@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610/commits/d05061c5cdd5662157591c75f45113c483443f4a
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/openldap.nix | 32 +++++++++----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
index c3a8e03c880b..0def1e8c34de 100644
--- a/nixos/modules/services/databases/openldap.nix
+++ b/nixos/modules/services/databases/openldap.nix
@@ -25,7 +25,7 @@ let
     ${if cfg.extraDatabaseConfig != null then cfg.extraDatabaseConfig else ""}
   '');
 
-  configDir = lib.escapeShellArg (if cfg.configDir != null then cfg.configDir else "/etc/openldap/slapd.d");
+  configDir = if cfg.configDir != null then cfg.configDir else "/etc/openldap/slapd.d";
 
   ldapValueType = let
     singleLdapValueType = types.either types.str (types.submodule {
@@ -249,7 +249,7 @@ in {
       };
 
       logLevel = mkOption {
-        type = types.nullOr (types.listOf types.str);
+        type = types.nullOr (types.coercedTo types.str (lib.splitString " ") (types.listOf types.str));
         default = null;
         example = literalExample "[ \"acl\" \"trace\" ]";
         description = "The log level.";
@@ -468,8 +468,8 @@ in {
         mkdir -p /run/slapd
         chown -R "${cfg.user}:${cfg.group}" /run/slapd
 
-        mkdir -p ${configDir} ${lib.escapeShellArgs (lib.attrValues dataDirs)}
-        chown "${cfg.user}:${cfg.group}" ${configDir} ${lib.escapeShellArgs (lib.attrValues dataDirs)}
+        mkdir -p ${lib.escapeShellArg configDir} ${lib.escapeShellArgs (lib.attrValues dataDirs)}
+        chown "${cfg.user}:${cfg.group}" ${lib.escapeShellArg configDir} ${lib.escapeShellArgs (lib.attrValues dataDirs)}
 
         ${lib.optionalString (cfg.configDir == null) (
           if (cfg.extraConfig != "" || cfg.extraDatabaseConfig != "") then ''
@@ -481,13 +481,13 @@ in {
             ${openldap}/bin/slapadd -F ${configDir} -bcn=config -l ${settingsFile}
           ''
         )}
-        chown -R "${cfg.user}:${cfg.group}" ${configDir}
+        chown -R "${cfg.user}:${cfg.group}" ${lib.escapeShellArg configDir}
 
         ${if types.lines.check cfg.declarativeContents then (let
           dataFile = pkgs.writeText "ldap-contents.ldif" cfg.declarativeContents;
         in ''
           rm -rf ${lib.escapeShellArg cfg.dataDir}/*
-          ${openldap}/bin/slapadd -F ${configDir} -l ${dataFile}
+          ${openldap}/bin/slapadd -F ${lib.escapeShellArg configDir} -l ${dataFile}
           chown -R "${cfg.user}:${cfg.group}" ${lib.escapeShellArg cfg.dataDir}
         '') else (let
           dataFiles = lib.mapAttrs (dn: contents: pkgs.writeText "${dn}.ldif" contents) cfg.declarativeContents;
@@ -496,28 +496,28 @@ in {
             dataDir = lib.escapeShellArg (getAttr dn dataDirs);
           in ''
             rm -rf ${dataDir}/*
-            ${openldap}/bin/slapadd -F ${configDir} -b ${dn} -l ${file}
+            ${openldap}/bin/slapadd -F ${lib.escapeShellArg configDir} -b ${dn} -l ${file}
             chown -R "${cfg.user}:${cfg.group}" ${dataDir}
           '') dataFiles)}
         '')}
 
-        ${openldap}/bin/slaptest -u -F ${configDir}
+        ${openldap}/bin/slaptest -u -F ${lib.escapeShellArg configDir}
       '';
       serviceConfig = {
-        ExecStart = lib.concatStringsSep " " [
-          "${openldap}/libexec/slapd"
-          "-u '${cfg.user}'"
-          "-g '${cfg.group}'"
-          "-h '${concatStringsSep " " cfg.urlList}'"
-          "-F ${configDir}"
-        ];
+        ExecStart = lib.escapeShellArgs ([
+          "${openldap}/libexec/slapd" "-u" cfg.user "-g" cfg.group "-F" configDir
+          "-h" (lib.concatStringsSep " " cfg.urlList)
+        ]);
         Type = "forking";
         PIDFile = cfg.settings.attrs.olcPidFile;
       };
     };
 
     users.users = lib.optionalAttrs (cfg.user == "openldap") {
-      openldap = { group = cfg.group; };
+      openldap = {
+        group = cfg.group;
+        isSystemUser = true;
+      };
     };
 
     users.groups = lib.optionalAttrs (cfg.group == "openldap") {
