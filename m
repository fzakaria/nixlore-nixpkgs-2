From: "f0x" <f0x@cthu.lu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/writefreely: init module
Date: Mon, 08 Aug 2022 22:51:52 +0000
Message-ID: <185738.patch.dd5bc77a32be@nixpkgs.nixlore.dev>
In-Reply-To: <185738@nixpkgs.nixlore.dev>
References: <185738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185738/commits/dd5bc77a32becfbe83fa9811ef8d84ea17248607
X-GitHub-Login: f0x52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2211.section.xml |   8 ++
 .../manual/release-notes/rl-2211.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-apps/writefreely.nix | 118 ++++++++++++++++++
 4 files changed, 129 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/writefreely.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index db5d2d44e1b0..445a4e98a793 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -184,6 +184,14 @@
           <link linkend="opt-services.tempo.enable">services.tempo</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://github.com/writefreely/writefreely">WriteFreely</link>,
+          a clean, Markdown-based publishing platform made for writers.
+          Available as
+          <link linkend="opt-services.writefreely.enable">services.writefreely</link>.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
   <section xml:id="sec-release-22.11-incompatibilities">
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 37d53841b76b..ee1d2645becf 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -74,6 +74,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [Grafana Tempo](https://www.grafana.com/oss/tempo/), a distributed tracing store. Available as [services.tempo](#opt-services.tempo.enable).
 
+- [WriteFreely](https://github.com/writefreely/writefreely), a clean, Markdown-based publishing platform made for writers. Available as [services.writefreely](#opt-services.writefreely.enable).
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 ## Backward Incompatibilities {#sec-release-22.11-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4c51210bc200..30cf6ec06c58 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1110,6 +1110,7 @@
   ./services/web-apps/wiki-js.nix
   ./services/web-apps/whitebophir.nix
   ./services/web-apps/wordpress.nix
+  ./services/web-apps/writefreely.nix
   ./services/web-apps/youtrack.nix
   ./services/web-apps/zabbix.nix
   ./services/web-servers/agate.nix
diff --git a/nixos/modules/services/web-apps/writefreely.nix b/nixos/modules/services/web-apps/writefreely.nix
new file mode 100644
index 000000000000..150d1cfcfe4c
--- /dev/null
+++ b/nixos/modules/services/web-apps/writefreely.nix
@@ -0,0 +1,118 @@
+{config, lib, pkgs, ...}:
+
+with lib;
+
+let
+  cfg = config.services.writefreely;
+  configFile = pkgs.writeText "config.ini" (generators.toINI {} cfg.settings);
+  settingsFormat = pkgs.formats.ini {};
+in {
+  options.services.writefreely = {
+    enable = mkEnableOption "WriteFreely, a Markdown-based publishing platform.";
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.writefreely;
+      defaultText = literalExpression "pkgs.writefreely";
+      description = lib.mdDoc ''
+        Overridable attribute of the WriteFreely package to use.
+      '';
+    };
+
+    user = mkOption {
+      type = types.str;
+      default = "writefreely";
+      description = lib.mdDoc "User account under which writefreely runs.";
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "writefreely";
+      description = lib.mdDoc "Group under which writefreely runs.";
+    };
+
+    dataDir = mkOption {
+      default = "/var/lib/writefreely";
+      type = types.path;
+      description = lib.mdDoc "WriteFreely data directory.";
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+      };
+      default = {};
+      defaultText = ''
+        {
+          server = {
+            templates_parent_dir = cfg.package;
+            static_parent_dir = cfg.package;
+            pages_parent_dir = cfg.package;
+
+            keys_parent_dir = cfg.dataDir;
+          };
+          app = {
+            theme = "write";
+          };
+        }
+      '';
+      description = lib.mdDoc ''
+        Configuration for WriteFreely. See the
+        [upstream documentation](https://writefreely.org/docs/latest/admin/config)
+        for available options.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.writefreely.settings = {
+      server = {
+        templates_parent_dir = lib.mkDefault cfg.package;
+        static_parent_dir = lib.mkDefault cfg.package;
+        pages_parent_dir = lib.mkDefault cfg.package;
+        keys_parent_dir = lib.mkDefault cfg.dataDir;
+      };
+      app = {
+        theme = lib.mkDefault "write";
+      };
+    };
+
+    systemd.services.writefreely = {
+      description = lib.mdDoc "WriteFreely, a markdown based publishing platform";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+
+        ExecStartPre = [
+          "${cfg.package}/bin/writefreely -c ${configFile} --gen-keys"
+          "${cfg.package}/bin/writefreely -c ${configFile} --init-db"
+          "${cfg.package}/bin/writefreely -c ${configFile} --migrate"
+        ];
+        ExecStart = "${cfg.package}/bin/writefreely -c ${configFile}";
+        Restart = "on-failure";
+
+        WorkingDirectory = cfg.dataDir;
+        StateDirectory = lib.mkIf
+          (cfg.dataDir == "/var/lib/writefreely")
+          "writefreely";
+        ReadOnlyPaths = [cfg.package];
+        ReadWritePaths = [cfg.dataDir];
+        LimitNOFILE = "1048576";
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectHome = true;
+        ProtectSystem = "strict";
+      };
+    };
+
+    users.users.${cfg.user} = {
+      group = cfg.group;
+      isSystemUser = true;
+    };
+
+    users.groups.${cfg.group} = {};
+  };
+}
