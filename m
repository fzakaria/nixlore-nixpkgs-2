From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dendrite: replace http(s)Port with http(s)Address
Date: Sat, 12 Mar 2022 06:37:59 +0000
Message-ID: <163772.patch.1912ead1058a@nixpkgs.nixlore.dev>
In-Reply-To: <163772@nixpkgs.nixlore.dev>
References: <163772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163772/commits/1912ead1058a2fd84c284669ba9bc5240fb81214
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2205.section.xml |  9 ++++++
 .../manual/release-notes/rl-2205.section.md   |  2 ++
 nixos/modules/services/misc/dendrite.nix      | 28 +++++++++++--------
 3 files changed, 27 insertions(+), 12 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 9cf27e56827a..1610e48466c6 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -1279,6 +1279,15 @@
           Plugins are automatically repackaged using autoPatchelf.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <literal>services.dendrite.httpPort</literal> and
+          <literal>services.dendrite.httpsPort</literal> have been
+          replaced with <literal>services.dendrite.httpAddress</literal>
+          and <literal>services.dendrite.httpsAddress</literal>
+          respectively.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <literal>services.logrotate.enable</literal> now defaults to
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 58a1b23d17bf..26f8c4a6949e 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -467,6 +467,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 - `services.mattermost.plugins` has been added to allow the declarative installation of Mattermost plugins.
   Plugins are automatically repackaged using autoPatchelf.
 
+- `services.dendrite.httpPort` and `services.dendrite.httpsPort` have been replaced with `services.dendrite.httpAddress` and `services.dendrite.httpsAddress` respectively.
+
 - `services.logrotate.enable` now defaults to true if any rotate path has
   been defined, and some paths have been added by default.
 
diff --git a/nixos/modules/services/misc/dendrite.nix b/nixos/modules/services/misc/dendrite.nix
index b2885b094153..08b48abd1724 100644
--- a/nixos/modules/services/misc/dendrite.nix
+++ b/nixos/modules/services/misc/dendrite.nix
@@ -6,20 +6,24 @@ let
   workingDir = "/var/lib/dendrite";
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [ "services" "dendrite" "httpPort" ] "Use services.dendrite.httpAddress instead")
+    (lib.mkRemovedOptionModule [ "services" "dendrite" "httpsPort" ] "Use services.dendrite.httpsAddress instead")
+  ];
   options.services.dendrite = {
     enable = lib.mkEnableOption "matrix.org dendrite";
-    httpPort = lib.mkOption {
-      type = lib.types.nullOr lib.types.port;
-      default = 8008;
+    httpAddress = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = ":8008";
       description = ''
-        The port to listen for HTTP requests on.
+        The address to listen for HTTP requests on.
       '';
     };
-    httpsPort = lib.mkOption {
-      type = lib.types.nullOr lib.types.port;
+    httpsAddress = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
       default = null;
       description = ''
-        The port to listen for HTTPS requests on.
+        The address to listen for HTTPS requests on.
       '';
     };
     tlsCert = lib.mkOption {
@@ -226,7 +230,7 @@ in
 
   config = lib.mkIf cfg.enable {
     assertions = [{
-      assertion = cfg.httpsPort != null -> (cfg.tlsCert != null && cfg.tlsKey != null);
+      assertion = cfg.httpsAddress != null -> (cfg.tlsCert != null && cfg.tlsKey != null);
       message = ''
         If Dendrite is configured to use https, tlsCert and tlsKey must be provided.
 
@@ -259,10 +263,10 @@ in
         ExecStart = lib.strings.concatStringsSep " " ([
           "${pkgs.dendrite}/bin/dendrite-monolith-server"
           "--config /run/dendrite/dendrite.yaml"
-        ] ++ lib.optionals (cfg.httpPort != null) [
-          "--http-bind-address :${builtins.toString cfg.httpPort}"
-        ] ++ lib.optionals (cfg.httpsPort != null) [
-          "--https-bind-address :${builtins.toString cfg.httpsPort}"
+        ] ++ lib.optionals (cfg.httpAddress != null) [
+          "--http-bind-address ${cfg.httpAddress}"
+        ] ++ lib.optionals (cfg.httpsAddress != null) [
+          "--https-bind-address ${cfg.httpsAddress}"
           "--tls-cert ${cfg.tlsCert}"
           "--tls-key ${cfg.tlsKey}"
         ]);
