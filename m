From: "Glowpelt" <glowpelt@chakat.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/openldap: add bootstrapContents option
Date: Tue, 07 Jul 2020 04:56:49 +0000
Message-ID: <92544.patch.1633193ba724@nixpkgs.nixlore.dev>
In-Reply-To: <92544@nixpkgs.nixlore.dev>
References: <92544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92544/commits/1633193ba724282f9652fc516249c64384b61b37
X-GitHub-Login: celestefox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a bootstrapContents option, which holds LDIF that is used to
initialise the LDAP database if it did not exist previously. Motivation
primarily came from that there is currently a problem where you cannot
start openldap without an existing database, because of slaptest, but
cannot easily create an empty database without running slapd manually.
---
 nixos/modules/services/databases/openldap.nix | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
index 7472538b887e..d5e56cd885ff 100644
--- a/nixos/modules/services/databases/openldap.nix
+++ b/nixos/modules/services/databases/openldap.nix
@@ -8,6 +8,7 @@ let
   openldap = cfg.package;
 
   dataFile = pkgs.writeText "ldap-contents.ldif" cfg.declarativeContents;
+  bootstrapFile = pkgs.writeText "bootstrap.ldif" cfg.bootstrapContents;
   configFile = pkgs.writeText "slapd.conf" ((optionalString cfg.defaultSchemas ''
     include ${openldap.out}/etc/schema/core.schema
     include ${openldap.out}/etc/schema/cosine.schema
@@ -207,6 +208,26 @@ in
         '';
       };
 
+      bootstrapContents = mkOption {
+        type = with types; nullOr lines;
+        default = null;
+        description = ''
+          Initial contents for the LDAP database, in LDIF format.
+
+          This differs from <code>declarativeContents</code> in that this will
+          only be used to create the database if it doesn't exist, not replace
+          the contents each startup.
+
+          Cannot be used alongside <code>declarativeContents</code>, as that
+          would completely override this option.
+        '';
+        example = ''
+          dn: dc=example,dc=org
+          objectClass: domain
+          dc: example
+        '';
+      };
+
       extraDatabaseConfig = mkOption {
         type = types.lines;
         default = "";
@@ -256,6 +277,10 @@ in
         assertion = cfg.configDir != null || cfg.rootpwFile != null || cfg.rootpw != null;
         message = "services.openldap: Unless configDir is set, either rootpw or rootpwFile must be set";
       }
+      {
+        assertion = cfg.declarativeContents == null || cfg.bootstrapContents == null;
+        message = "services.openldap: Only one of declarativeContents and bootstrapContents may be set";
+      }
     ];
 
     environment.systemPackages = [ openldap ];
@@ -274,6 +299,12 @@ in
         ${optionalString (cfg.declarativeContents != null) ''
           ${openldap.out}/bin/slapadd ${configOpts} -l ${dataFile}
         ''}
+        ${optionalString (cfg.bootstrapContents != null) ''
+          if [ ! -f "${cfg.dataDir}/.bootstraped" ]; then
+            ${openldap.out}/bin/slapadd ${configOpts} -l ${bootstrapFile}
+            touch "${cfg.dataDir}/.bootstraped"
+          fi
+        ''}
         chown -R "${cfg.user}:${cfg.group}" "${cfg.dataDir}"
 
         ${openldap}/bin/slaptest ${configOpts}
