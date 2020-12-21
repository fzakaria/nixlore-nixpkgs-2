From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/vault: Add configPath, configText
Date: Mon, 21 Dec 2020 13:21:31 +0000
Message-ID: <107323.patch.536f8c163049@nixpkgs.nixlore.dev>
In-Reply-To: <107323@nixpkgs.nixlore.dev>
References: <107323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107323/commits/536f8c163049a01d7a6041a84fadb9a81d7e54a0
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2103.xml |  5 +++
 nixos/modules/services/security/vault.nix  | 40 ++++++++++++++++++++--
 2 files changed, 43 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
index 432de831cb67..50a4c096f5f7 100644
--- a/nixos/doc/manual/release-notes/rl-2103.xml
+++ b/nixos/doc/manual/release-notes/rl-2103.xml
@@ -486,6 +486,11 @@ http://some.json-exporter.host:7979/probe?target=https://example.com/some/json/e
      The option's description was incorrect regarding ownership management and has been simplified greatly.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     <package>vault</package> can now use a configuration file outside the Nix store in order to protect sensitive configuration like database passwords. See <xref linkend="opt-services.vault.configPath"/>.
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 </section>
diff --git a/nixos/modules/services/security/vault.nix b/nixos/modules/services/security/vault.nix
index 64622454b9de..7dceff14571f 100644
--- a/nixos/modules/services/security/vault.nix
+++ b/nixos/modules/services/security/vault.nix
@@ -5,7 +5,7 @@ with lib;
 let
   cfg = config.services.vault;
 
-  configFile = pkgs.writeText "vault.hcl" ''
+  configText = ''
     listener "tcp" {
       address = "${cfg.address}"
       ${if (cfg.tlsCertFile == null || cfg.tlsKeyFile == null) then ''
@@ -98,6 +98,42 @@ in
         default = "";
         description = "Extra text appended to <filename>vault.hcl</filename>.";
       };
+
+      configPath = mkOption {
+        type = types.path;
+        default = pkgs.writeText "vault.hcl" cfg.configText;
+        defaultText = literalExample ''pkgs.writeText "vault.hcl" configText'';
+        description = ''
+          This path will be read as the <filename>vault.hcl</filename> configuration file.
+
+          The path SHOULD point to a file containing <xref linkend="opt-services.vault.configText"/>. Otherwise, most options will not work as expected.
+
+          Remember to reload <literal>vault.service</literal> if you use a path to a mutable file.
+        '';
+      };
+
+      configText = mkOption {
+        type = types.str;
+        default = configText;
+        readOnly = true;
+        description = ''
+          A read-only option containing the generated configuration file text.
+
+          This is useful when you want to deploy a config with sensitive data
+          without exposing it in the Nix store.
+
+          With NixOps you can achieve this as follows:
+
+          <programlisting><![CDATA[
+            services.vault.configPath = "/run/keys/vault.hcl";
+            users.users.vault.extraGroups = ["keys"];
+            deployment.keys."vault.hcl" = {
+              text = config.services.vault.configText;
+              user = "vault";
+            };
+          ]]></programlisting>
+        '';
+      };
     };
   };
 
@@ -136,7 +172,7 @@ in
       serviceConfig = {
         User = "vault";
         Group = "vault";
-        ExecStart = "${cfg.package}/bin/vault server -config ${configFile}";
+        ExecStart = "${cfg.package}/bin/vault server -config ${cfg.configPath}";
         ExecReload = "${pkgs.coreutils}/bin/kill -SIGHUP $MAINPID";
         PrivateDevices = true;
         PrivateTmp = true;
