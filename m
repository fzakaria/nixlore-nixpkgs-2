From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/freshrss: Init new module FreshRSS
Date: Sat, 07 Aug 2021 17:45:15 +0000
Message-ID: <133035.patch.dc6c42433f94@nixpkgs.nixlore.dev>
In-Reply-To: <133035@nixpkgs.nixlore.dev>
References: <133035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133035/commits/dc6c42433f94d0be0d95191f72e258d67d96e987
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2111.section.xml |   7 +
 .../manual/release-notes/rl-2111.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/freshrss.nix  | 122 ++++++++++++++++++
 4 files changed, 132 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/freshrss.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index b61a0268dee2..4b710cafb152 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -561,6 +561,13 @@
           <link xlink:href="options.html#opt-services.prometheus.exporters.smartctl.enable">services.prometheus.exporters.smartctl</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://freshrss.org/">FreshRSS</link>, a
+          free, self-hostable RSS feed aggregator. Available as
+          <link linkend="opt-services.freshrss.enable">freshrss</link>.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
   <section xml:id="sec-release-21.11-incompatibilities">
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 310d32cfdd72..bf56cdb81739 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -164,6 +164,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [smartctl_exporter](https://github.com/prometheus-community/smartctl_exporter), a Prometheus exporter for [S.M.A.R.T.](https://en.wikipedia.org/wiki/S.M.A.R.T.) data. Available as [services.prometheus.exporters.smartctl](options.html#opt-services.prometheus.exporters.smartctl.enable).
 
+- [FreshRSS](https://freshrss.org/), a free, self-hostable RSS feed aggregator. Available as [freshrss](#opt-services.freshrss.enable).
+
 ## Backward Incompatibilities {#sec-release-21.11-incompatibilities}
 
 - The NixOS VM test framework, `pkgs.nixosTest`/`make-test-python.nix`, now requires detaching commands such as `succeed("foo &")` and `succeed("foo | xclip -i")` to close stdout.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 132416d865f4..0c5acc572c05 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1031,6 +1031,7 @@
   ./services/web-apps/engelsystem.nix
   ./services/web-apps/ethercalc.nix
   ./services/web-apps/fluidd.nix
+  ./services/web-apps/freshrss.nix
   ./services/web-apps/galene.nix
   ./services/web-apps/gerrit.nix
   ./services/web-apps/gotify-server.nix
diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
new file mode 100644
index 000000000000..fd3c42bd698a
--- /dev/null
+++ b/nixos/modules/services/web-apps/freshrss.nix
@@ -0,0 +1,122 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.services.freshrss;
+
+  poolName = "freshrss";
+in
+{
+  meta.maintainers = with lib.maintainers; [ etu ];
+
+  options.services.freshrss = {
+    enable = lib.mkEnableOption "FreshRSS feed reader";
+
+    virtualHost = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = "freshrss";
+      description = ''
+        Name of the nginx virtualhost to use and setup. If null, do not setup any virtualhost.
+      '';
+    };
+
+    pool = lib.mkOption {
+      type = lib.types.str;
+      default = poolName;
+      description = ''
+        Name of the phpfpm pool to use and setup. If not specified, a pool will be created
+        with default values.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    # Set up a Nginx virtual host.
+    services.nginx = lib.mkIf (cfg.virtualHost != null) {
+      enable = true;
+      virtualHosts.${cfg.virtualHost} = {
+        root = "/var/lib/freshrss/p";
+
+        locations."~ \.php$".extraConfig = ''
+          fastcgi_pass unix:${config.services.phpfpm.pools.${cfg.pool}.socket};
+          fastcgi_index index.php;
+          include ${pkgs.nginx}/conf/fastcgi_params;
+          include ${pkgs.nginx}/conf/fastcgi.conf;
+        '';
+
+        locations."/" = {
+          tryFiles = "$uri $uri/ index.php";
+          index = "index.php index.html index.htm";
+        };
+      };
+    };
+
+    # Set up phpfpm pool
+    services.phpfpm.pools = lib.mkIf (cfg.pool == poolName) {
+      ${poolName} = {
+        user = "freshrss";
+        settings = {
+          "listen.owner" = "nginx";
+          "listen.group" = "nginx";
+          "listen.mode" = "0600";
+          "pm" = "dynamic";
+          "pm.max_children" = 75;
+          "pm.start_servers" = 10;
+          "pm.min_spare_servers" = 5;
+          "pm.max_spare_servers" = 20;
+          "pm.max_requests" = 500;
+          "catch_workers_output" = 1;
+        };
+      };
+    };
+
+    users.users.freshrss = {
+      description = "FreshRSS service user";
+      isSystemUser = true;
+      group = "freshrss";
+    };
+    users.groups.freshrss = {};
+
+    systemd.services.freshrss-config = {
+      description = "Set up the state directory for FreshRSS before use";
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "oneshot";
+        User = "freshrss";
+        Group = "freshrss";
+        StateDirectory = "freshrss";
+        WorkingDirectory = "/var/lib/freshrss";
+      };
+      script = ''
+        # Delete all but the "data" folder
+        ls | grep -v data | while read line; do rm -rf $line; done || true
+
+        # Copy all needed source files
+        cp -vr $(find ${pkgs.freshrss} -maxdepth 1 -mindepth 1 | grep -e '/cli' -e '/config' -e '/index' -e '/constants.php' -e '/app' -e '/extensions' -e '/p' -e '/lib') .
+
+        # Copy the user data template directory
+        cp -vr ${pkgs.freshrss}/data .
+
+        # Remove do-install.txt if we're already set up
+        if test -e data/config.php; then
+          rm data/do-install.txt
+        fi
+      '';
+    };
+
+    systemd.services.freshrss-updater = {
+      description = "FreshRSS feed updater";
+      after = [ "freshrss-config.service" ];
+      wantedBy = [ "multi-user.target" ];
+      startAt = "*:0/5";
+
+      serviceConfig = {
+        Type = "oneshot";
+        User = "freshrss";
+        Group = "freshrss";
+        StateDirectory = "freshrss";
+        WorkingDirectory = "/var/lib/freshrss";
+        ExecStart = "${pkgs.php}/bin/php app/actualize_script.php";
+      };
+    };
+  };
+}
