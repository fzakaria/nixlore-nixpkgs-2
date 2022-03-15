From: "Teo Camarasu" <teo.camarasu@tracsis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.prometheus.exporters.gitlab-ci-pipelines: init module
Date: Tue, 15 Mar 2022 16:00:10 +0000
Message-ID: <164284.patch.b7bbb8a117be@nixpkgs.nixlore.dev>
In-Reply-To: <164284@nixpkgs.nixlore.dev>
References: <164284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164284/commits/b7bbb8a117be677ec5857cfa2736fb309da1f7f7
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2205.section.xml |  7 +++
 .../manual/release-notes/rl-2205.section.md   |  2 +
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../exporters/gitlab-ci-pipelines.nix         | 58 +++++++++++++++++++
 4 files changed, 68 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/gitlab-ci-pipelines.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 9535d441740b..1e3ac7db3fb7 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -229,6 +229,13 @@
           <link xlink:href="options.html#opt-services.prometheus.exporters.pve">services.prometheus.exporters.pve</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://github.com/mvisonneau/gitlab-ci-pipelines-exporter">prometheus-gitlab-ci-pipelines-exporter</link>,
+          a prometheus exporter for gitlab CI pipelines. Available as
+          <link xlink:href="options.html#opt-services.prometheus.exporters.gitlab-ci-pipelines-exporter">services.prometheus.exporters.gitlab-ci-pipelines</link>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <link xlink:href="https://github.com/netbox-community/netbox">netbox</link>,
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 377dd1b5cae1..56a07510dca9 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -67,6 +67,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [prometheus-pve-exporter](https://github.com/prometheus-pve/prometheus-pve-exporter), a tool that exposes information from the Proxmox VE API for use by Prometheus. Available as [services.prometheus.exporters.pve](options.html#opt-services.prometheus.exporters.pve).
 
+- [prometheus-gitlab-ci-pipelines-exporter](https://github.com/mvisonneau/gitlab-ci-pipelines-exporter), a prometheus exporter for gitlab CI pipelines. Available as [services.prometheus.exporters.gitlab-ci-pipelines](options.html#opt-services.prometheus.exporters.gitlab-ci-pipelines-exporter).
+
 - [netbox](https://github.com/netbox-community/netbox), infrastructure resource modeling (IRM) tool. Available as [services.netbox](options.html#opt-services.netbox.enable).
 
 - [tetrd](https://tetrd.app), share your internet connection from your device to your PC and vice versa through a USB cable. Available at [services.tetrd](#opt-services.tetrd.enable).
diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 41302d6d3ceb..e78fea15cc28 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -35,6 +35,7 @@ let
     "dovecot"
     "fastly"
     "fritzbox"
+    "gitlab-ci-pipelines"
     "influxdb"
     "json"
     "jitsi"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/gitlab-ci-pipelines.nix b/nixos/modules/services/monitoring/prometheus/exporters/gitlab-ci-pipelines.nix
new file mode 100644
index 000000000000..f601c1cdee03
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/gitlab-ci-pipelines.nix
@@ -0,0 +1,58 @@
+{ config, lib, pkgs, options }:
+
+with lib;
+
+let
+  cfg = config.services.prometheus.exporters.gitlab-ci-pipelines;
+in
+{
+  port = 9080;
+  extraOpts = {
+    configuration = mkOption {
+      type = types.attrs;
+      default =
+        { };
+      description = ''
+        gitlab-ci-pipelines configuration as a nix attrset.
+
+        See the official documentation for the supported options:
+        https://github.com/mvisonneau/gitlab-ci-pipelines-exporter/blob/main/docs/configuration_syntax.md
+      '';
+      example = {
+        gitlab.url = "https://gitlab.com";
+        projects = [{ name = "foo/project"; }];
+      };
+    };
+
+    environmentFile = mkOption
+      {
+        type = types.nullOr types.path;
+        default = null;
+        example = "/run/secrets/gitlab-ci-pipelines.env";
+        description = ''
+          Path to a file that defines secrets for the gitlab-ci-pipelines exporter.
+          This file should conform to systemd EnvironmentFile syntax. See systemd.exec(5) man page.
+        '';
+      };
+
+  };
+
+  serviceOpts =
+    let
+      addressConfig = {
+        server.listen_address = "${cfg.listenAddress}:${toString cfg.port}";
+      };
+      combinedConfig = recursiveUpdate addressConfig cfg.configuration;
+      configFile = "${pkgs.writeText "gitlab-ci-pipelines-conf.yml" (builtins.toJSON combinedConfig) }";
+    in
+    {
+      serviceConfig = {
+        DynamicUser = true;
+        EnvironmentFile = optional (cfg.environmentFile != null) cfg.environmentFile;
+        ExecStart = ''
+          ${pkgs.prometheus-gitlab-ci-pipelines-exporter}/bin/gitlab-ci-pipelines-exporter run \
+          --config ${escapeShellArg configFile}
+        '';
+      };
+    };
+}
