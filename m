From: "Sarah Brofeldt" <sarah@qtr.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postgresql: Support include directives
Date: Tue, 24 Nov 2020 18:29:59 +0000
Message-ID: <104790.patch.4c9c76f29d0c@nixpkgs.nixlore.dev>
In-Reply-To: <104790@nixpkgs.nixlore.dev>
References: <104790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104790/commits/4c9c76f29d0cf1143aff32ae8d3c3acec6d7686a
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/databases/postgresql.nix | 38 ++++++++++++++++++-
 nixos/tests/postgresql.nix                    |  6 +++
 2 files changed, 42 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index f582b0592774..bbf7f53299c9 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -11,14 +11,19 @@ let
       then cfg.package
       else cfg.package.withPackages (_: cfg.extraPlugins);
 
+  escapeQuotes = lib.replaceStrings ["'"] ["''"];
+
   toStr = value:
     if true == value then "yes"
     else if false == value then "no"
-    else if isString value then "'${lib.replaceStrings ["'"] ["''"] value}'"
+    else if isString value then "'${escapeQuotes value}'"
     else toString value;
 
   # The main PostgreSQL configuration file.
-  configFile = pkgs.writeText "postgresql.conf" (concatStringsSep "\n" (mapAttrsToList (n: v: "${n} = ${toStr v}") cfg.settings));
+  configFile = pkgs.writeText "postgresql.conf" (concatStringsSep "\n" (
+    (mapAttrsToList (n: v: "${n} = ${toStr v}") cfg.settings) ++
+    (map (i: "${i.kind} '${escapeQuotes (toString i.path)}'") cfg.includes)
+  ));
 
   groupAccessAvailable = versionAtLeast postgresql.version "11.0";
 
@@ -241,6 +246,35 @@ in
         '';
       };
 
+      includes = mkOption {
+        type = types.listOf (types.submodule {
+          options = {
+            kind = mkOption {
+              type = types.enum [ "include" "include_if_exists" "include_dir" ];
+            };
+            path = mkOption {
+              type = with types; either str path;
+            };
+          };
+        });
+        default = [];
+        description = ''
+          List of PostgreSQL include directives of kinds
+          <literal>include</literal>, <literal>include_if_exists</literal> or
+          <literal>include_dir</literal>.
+          Refer to
+          <link xlink:href="https://www.postgresql.org/docs/11/config-setting.html#CONFIG-INCLUDES"/>
+          for an overview.
+
+          <note><para>
+            Include directives are placed after <literal>settings</literal>.
+          </para> </note>
+        '';
+        example = literalExample ''
+          [{ kind = "include"; filename = "/someCluster/shared.conf"; }]
+        '';
+      };
+
       recoveryConfig = mkOption {
         type = types.nullOr types.lines;
         default = null;
diff --git a/nixos/tests/postgresql.nix b/nixos/tests/postgresql.nix
index 3201e22555ea..eed881b441e4 100644
--- a/nixos/tests/postgresql.nix
+++ b/nixos/tests/postgresql.nix
@@ -32,6 +32,12 @@ let
         services.postgresql = {
           enable = true;
           package = postgresql-package;
+          includes = [
+            {
+              kind = "include_if_exists";
+              path = pkgs.writeText "test" "shared_buffers = 0MB";
+            }
+          ];
         };
 
         services.postgresqlBackup = {
