From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/crater: init module
Date: Wed, 09 Nov 2022 13:36:23 +0000
Message-ID: <200379.patch.65d0825892c7@nixpkgs.nixlore.dev>
In-Reply-To: <200379@nixpkgs.nixlore.dev>
References: <200379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200379/commits/65d0825892c7867b6d81d57bccbfac1d057c7ddb
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Techjar <tecknojar@gmail.com>
Co-authored-by: Aaron Andersen <aaron@fosslib.net>
Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../from_md/release-notes/rl-2305.section.xml |   8 ++
 .../manual/release-notes/rl-2305.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/crater.nix    | 105 ++++++++++++++++++
 4 files changed, 116 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/crater.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
index 69a6ff4aac05..20617a40452c 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
@@ -75,6 +75,14 @@
           <link linkend="opt-programs.fzf.fuzzyCompletion">programs.fzf</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://craterapp.com">Crater</link>, a
+          self-hosted web application for managing invoices, clients and
+          payments. Available as
+          <link linkend="opt-services.crater.enable">services.crater</link>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <link xlink:href="https://github.com/hzeller/gmrender-resurrect">gmediarender</link>,
diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index b33221714ab5..f1dd15303ac7 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -28,6 +28,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [fzf](https://github.com/junegunn/fzf), a command line fuzzyfinder. Available as [programs.fzf](#opt-programs.fzf.fuzzyCompletion).
 
+- [Crater](https://craterapp.com), a self-hosted web application for managing invoices, clients and payments. Available as [services.crater](#opt-services.crater.enable).
+
 - [gmediarender](https://github.com/hzeller/gmrender-resurrect), a simple, headless UPnP/DLNA renderer.  Available as [services.gmediarender](options.html#opt-services.gmediarender.enable).
 
 - [stevenblack-blocklist](https://github.com/StevenBlack/hosts), A unified hosts file with base extensions for blocking unwanted websites. Available as [networking.stevenblack](options.html#opt-networking.stevenblack.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5e520c8308cf..2a3a8f204158 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1121,6 +1121,7 @@
   ./services/web-apps/cloudlog.nix
   ./services/web-apps/code-server.nix
   ./services/web-apps/convos.nix
+  ./services/web-apps/crater.nix
   ./services/web-apps/dex.nix
   ./services/web-apps/discourse.nix
   ./services/web-apps/documize.nix
diff --git a/nixos/modules/services/web-apps/crater.nix b/nixos/modules/services/web-apps/crater.nix
new file mode 100644
index 000000000000..ceed202f6f1c
--- /dev/null
+++ b/nixos/modules/services/web-apps/crater.nix
@@ -0,0 +1,105 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.crater;
+  fpm = config.services.phpfpm.pools.crater;
+  package = pkgs.crater.override { dataDir = cfg.dataDir; };
+  webserver = config.services.caddy;
+
+in
+{
+  options.services.crater = {
+
+    enable = mkOption {
+      default = false;
+      type = types.bool;
+      description = lib.mdDoc ''
+        Enable Crater. For the initial start you'll have to complete the setup
+        using the installation assistent in the web interface.
+      '';
+    };
+
+    hostName = mkOption {
+      default = "localhost";
+      description = lib.mdDoc "FQDN for the Crater instance.";
+      type = types.str;
+    };
+
+    dataDir = mkOption {
+      default = "/var/lib/crater";
+      description = lib.mdDoc "Directory to store Crater state/data files.";
+      type = types.str;
+    };
+
+    poolConfig = mkOption {
+      type = with types; attrsOf (oneOf [ str int bool ]);
+      default = {
+        "pm" = "dynamic";
+        "pm.max_children" = 32;
+        "pm.start_servers" = 2;
+        "pm.min_spare_servers" = 2;
+        "pm.max_spare_servers" = 4;
+        "pm.max_requests" = 500;
+      };
+      description = lib.mdDoc ''
+        Options for the crater PHP pool. See the documentation on <literal>php-fpm.conf</literal>
+        for details on configuration directives.
+      '';
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+
+    services.phpfpm.pools.crater = {
+
+      # copy/paste from ${crater}/docker-compose/php/uploads.ini
+      phpOptions = ''
+        file_uploads = On
+        upload_max_filesize = 64M
+        post_max_size = 64M
+      '';
+
+      user = webserver.user;
+      group = webserver.group;
+
+      settings = {
+        "listen.mode" = "0660";
+        "listen.owner" = webserver.user;
+        "listen.group" = webserver.group;
+      } // cfg.poolConfig;
+    };
+
+    services.caddy = {
+      enable = true;
+      virtualHosts."http://${cfg.hostName}" = {
+        extraConfig = ''
+          root    * /${package}/public
+          file_server
+          php_fastcgi unix/${fpm.socket}
+        '';
+      };
+    };
+
+    systemd.tmpfiles.rules = [
+      "d ${cfg.dataDir}                            0711 ${webserver.user} ${webserver.group} - -"
+      "f ${cfg.dataDir}/database.sqlite            0700 ${webserver.user} ${webserver.group} - -"
+      "d ${cfg.dataDir}/public                     0755 ${webserver.user} ${webserver.group} - -"
+      "d ${cfg.dataDir}/storage                    0711 ${webserver.user} ${webserver.group} - -"
+      "d ${cfg.dataDir}/storage/app                0711 ${webserver.user} ${webserver.group} - -"
+      "d ${cfg.dataDir}/storage/fonts              0700 ${webserver.user} ${webserver.group} - -"
+      "d ${cfg.dataDir}/storage/framework          0775 ${webserver.user} ${webserver.group} - -"
+      "d ${cfg.dataDir}/storage/framework/cache    0700 ${webserver.user} ${webserver.group} - -"
+      "d ${cfg.dataDir}/storage/framework/sessions 0700 ${webserver.user} ${webserver.group} - -"
+      "d ${cfg.dataDir}/storage/framework/views    0700 ${webserver.user} ${webserver.group} - -"
+      "d ${cfg.dataDir}/storage/logs               0775 ${webserver.user} ${webserver.group} - -"
+      "C ${cfg.dataDir}/.env                       0700 ${webserver.user} ${webserver.group} - ${package}/.env.example"
+      "d ${cfg.dataDir}/bootstrap                  0711 ${webserver.user} ${webserver.group} - -"
+      "d ${cfg.dataDir}/bootstrap/cache            0775 ${webserver.user} ${webserver.group} - -"
+    ];
+
+  };
+}
