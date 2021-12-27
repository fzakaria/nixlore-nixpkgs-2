From: "Yannick Markus" <ym@ymarkus.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/webhook: init
Date: Mon, 27 Dec 2021 10:58:38 +0000
Message-ID: <152333.patch.37e759d9c861@nixpkgs.nixlore.dev>
In-Reply-To: <152333@nixpkgs.nixlore.dev>
References: <152333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152333/commits/37e759d9c86116b8aceca8f9834a598fc5afe1d0
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2205.section.xml |  8 ++
 .../manual/release-notes/rl-2205.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/web-servers/webhook.nix  | 91 +++++++++++++++++++
 nixos/tests/webhook.nix                       | 35 +++++++
 5 files changed, 137 insertions(+)
 create mode 100644 nixos/modules/services/web-servers/webhook.nix
 create mode 100644 nixos/tests/webhook.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 52b2b38061f3..a199650d4fc1 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -43,6 +43,14 @@
           <link xlink:href="options.html#opt-services.powerdns-admin.enable">services.powerdns-admin</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://github.com/adnanh/webhook">webhook</link>,
+          a lightweight incoming webhook server to run shell commands.
+          Available as
+          <link linkend="opt-services.webhook.enable">services.webhook</link>.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
   <section xml:id="sec-release-22.05-incompatibilities">
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 27491e7837c6..6d077c4e1422 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -14,6 +14,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [PowerDNS-Admin](https://github.com/ngoduykhanh/PowerDNS-Admin), a web interface for the PowerDNS server. Available at [services.powerdns-admin](options.html#opt-services.powerdns-admin.enable).
 
+- [webhook](https://github.com/adnanh/webhook), a lightweight incoming webhook server to run shell commands. Available as [services.webhook](#opt-services.webhook.enable).
+
 ## Backward Incompatibilities {#sec-release-22.05-incompatibilities}
 
 - `pkgs.ghc` now refers to `pkgs.targetPackages.haskellPackages.ghc`.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 30ad0db459ef..06bc093e32f9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1071,6 +1071,7 @@
   ./services/web-servers/ttyd.nix
   ./services/web-servers/uwsgi.nix
   ./services/web-servers/varnish/default.nix
+  ./services/web-servers/webhook.nix
   ./services/web-servers/zope2.nix
   ./services/x11/extra-layouts.nix
   ./services/x11/clight.nix
diff --git a/nixos/modules/services/web-servers/webhook.nix b/nixos/modules/services/web-servers/webhook.nix
new file mode 100644
index 000000000000..d6df1f3ba3a5
--- /dev/null
+++ b/nixos/modules/services/web-servers/webhook.nix
@@ -0,0 +1,91 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.webhook;
+  webhook = pkgs.webhook;
+  user = cfg.user;
+  group = cfg.group;
+  settingsFormat = pkgs.formats.json {};
+  configFile = settingsFormat.generate "webhook.json" cfg.settings;
+
+in {
+  options.services.webhook = {
+
+    enable = mkEnableOption "the webhook service";
+
+    user = mkOption {
+      default = "webhook";
+      description = "User webhook service runs as. Defaults to <literal>webhook</literal>.";
+      type = types.str;
+    };
+
+    group = mkOption {
+      default = "webhook";
+      description = "Group webhook service runs as. Defaults to <literal>webhook</literal>.";
+      type = types.str;
+    };
+
+    settings = mkOption {
+      description = "Webhook service settings.";
+      type = settingsFormat.type;
+      example = literalExpression ''
+        [{
+          id = "redeploy-webhook";
+          execute-command = "/var/scripts/redeploy.sh";
+          command-working-directory = "/var/webhook";
+        }]
+      '';
+    };
+
+    path = mkOption {
+      default = [];
+      description = "Which packages the service can access";
+      example = literalExpression ''
+        with pkgs; [ nixFlakes ]
+      '';
+      type = with types; listOf package;
+    };
+
+    extraOptions = mkOption {
+      default = [ "-verbose" ];
+      description = "Which flags to append to the command";
+      example = literalExpression ''
+        [ "-debug" "-port" 12345" ]
+      '';
+      type = with types; listOf str;
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+
+    systemd.services.webhook = {
+      description = "Webhook service";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      path = cfg.path;
+      serviceConfig = {
+        Type = "simple";
+        User = user;
+        Group = group;
+        WorkingDirectory = "${webhook}";
+        ExecStart = ''
+          ${webhook}/bin/webhook -hooks ${configFile} ${lib.concatMapStringsSep " " builtins.toJSON cfg.extraOptions}
+        '';
+      };
+    };
+
+    users = {
+      users.webhook = mkIf (cfg.user == "webhook") {
+        isSystemUser = true;
+        inherit group;
+      };
+      groups.webhook = mkIf (cfg.group == "webhook") {};
+    };
+
+  };
+
+  meta.maintainers = with maintainers; [ ymarkus ];
+}
diff --git a/nixos/tests/webhook.nix b/nixos/tests/webhook.nix
new file mode 100644
index 000000000000..77b85876a9e0
--- /dev/null
+++ b/nixos/tests/webhook.nix
@@ -0,0 +1,35 @@
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "webhook";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ ymarkus ];
+  };
+
+  nodes = {
+    webserver = { pkgs, lib, ... }: {
+      services.webhook =
+      let
+        command = pkgs.writeScript "startDeployTimer" ''
+          #! ${pkgs.runtimeShell}
+          touch /tmp/testWebhook
+        '';
+      in {
+        enable = true;
+        settings = [{
+          id = "testWebhook";
+          execute-command = "${command}";
+        }];
+        user = "root";
+      };
+    };
+  };
+
+  testScript = { ... }: ''
+    url = "http://localhost:9000/hooks/testWebhook"
+    webserver.wait_for_unit("webhook")
+    webserver.wait_for_open_port("9000")
+
+    webserver.succeed("curl -fvvv -s http://localhost:9000/hooks/testWebhook")
+    webserver.succeed("cat /tmp/testWebhook")
+  '';
+
+})
