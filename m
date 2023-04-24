From: "Marco Sirabella" <marco@sirabella.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/baikal: init
Date: Mon, 24 Apr 2023 02:24:21 +0000
Message-ID: <227911.patch.1d96ace4e8ed@nixpkgs.nixlore.dev>
In-Reply-To: <227911@nixpkgs.nixlore.dev>
References: <227911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227911/commits/1d96ace4e8ed7606c957a0a7efa6ad32ffc74e11
X-GitHub-Login: mjsir911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based heavily off of monica
---
 nixos/modules/services/web-apps/baikal.nix | 149 +++++++++++++++++++++
 pkgs/servers/web-apps/baikal/default.nix   |  36 +++++
 pkgs/top-level/all-packages.nix            |   2 +
 3 files changed, 187 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/baikal.nix
 create mode 100644 pkgs/servers/web-apps/baikal/default.nix

diff --git a/nixos/modules/services/web-apps/baikal.nix b/nixos/modules/services/web-apps/baikal.nix
new file mode 100644
index 000000000000..d6b0d9b3e763
--- /dev/null
+++ b/nixos/modules/services/web-apps/baikal.nix
@@ -0,0 +1,149 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.baikal;
+  # just nginx for now, see wordpress.nix for future potential
+  webserver = config.services.nginx;
+
+  pkg = cfg.package.override {
+    inherit (cfg) dataDir configDir;
+  };
+
+  user = "baikal";
+  group = webserver.group;
+
+in {
+  options.services.baikal = {
+    enable = mkEnableOption (lib.mdDoc "Baïkal is a Calendar+Contacts server ");
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.baikal;
+      defaultText = literalExpression "pkgs.baikal";
+      description = lib.mdDoc "Which baikal package to use.";
+    };
+
+    configDir = mkOption {
+      type = types.path;
+      default = "/etc/baikal/";
+      description = lib.mdDoc ''
+        Baikal configuration directory. Mostly managed via admin panel.
+      '';
+    };
+
+    dataDir = mkOption {
+      type = types.path;
+      default = "/var/lib/baikal/";
+      description = lib.mdDoc ''
+        Baikal data directory.
+      '';
+    };
+
+    hostname = lib.mkOption {
+      type = lib.types.str;
+      example = "dav.example.com";
+      description = lib.mdDoc ''
+        The hostname to serve baikal on.
+      '';
+    };
+
+    nginx = mkOption {
+      type = types.submodule (
+        recursiveUpdate
+        (import ../web-servers/nginx/vhost-options.nix {inherit config lib;}) {}
+      );
+      default = {};
+      example = ''
+        {
+          # To enable encryption and let let's encrypt take care of certificate
+          forceSSL = true;
+          enableACME = true;
+        }
+      '';
+      description = lib.mdDoc ''
+        With this option, you can customize the nginx virtualHost settings.
+      '';
+    };
+
+    poolConfig = mkOption {
+      type = with types; attrsOf (oneOf [str int bool]);
+      default = {
+        "pm" = "dynamic";
+        "pm.max_children" = 32;
+        "pm.start_servers" = 2;
+        "pm.min_spare_servers" = 2;
+        "pm.max_spare_servers" = 4;
+        "pm.max_requests" = 500;
+      };
+      description = lib.mdDoc ''
+        Options for the baikal PHP pool. See the documentation on <literal>php-fpm.conf</literal>
+        for details on configuration directives.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    users.users.${user} = {
+      isSystemUser = true;
+      group = group;
+    };
+
+    services.phpfpm.pools.baikal= {
+      inherit user group;
+      # phpOptions = ''
+      #   log_errors = on
+      # '';
+      settings = {
+        # "listen.mode" = "0660";
+        "listen.owner" = user;
+        "listen.group" = group;
+      } // cfg.poolConfig;
+    };
+
+    systemd.services."phpfpm-baikal".serviceConfig.ReadWritePaths = [
+        cfg.dataDir
+        cfg.configDir
+    ];
+
+    services.nginx = {
+      enable = true;
+      virtualHosts.${cfg.hostname} = {
+        serverName = cfg.hostname;
+        root = "${pkg}/html/";
+        extraConfig = ''
+          index index.php;
+          rewrite ^/.well-known/caldav /dav.php redirect;
+          rewrite ^/.well-known/carddav /dav.php redirect;
+          charset utf-8;
+        '';
+        locations = {
+          "~ ^(.+\\.php)(.*)$" = {
+              # try_files $fastcgi_script_name =404;
+            extraConfig = ''
+              fastcgi_pass unix:${config.services.phpfpm.pools.baikal.socket};
+              fastcgi_split_path_info  ^(.+\.php)(.*)$;
+              fastcgi_param  PATH_INFO        $fastcgi_path_info;
+              fastcgi_param SCRIPT_FILENAME $realpath_root$fastcgi_script_name;
+              include ${config.services.nginx.package}/conf/fastcgi_params;
+
+              fastcgi_index index.php;
+              fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
+              include ${config.services.nginx.package}/conf/fastcgi_params;
+              include ${config.services.nginx.package}/conf/fastcgi.conf;
+            '';
+          };
+          "~ /(\\.ht|Core|Specific|config)" = {
+            extraConfig = ''
+             deny all;
+             return 404;
+            '';
+          };
+        };
+      };
+    };
+  };
+}
diff --git a/pkgs/servers/web-apps/baikal/default.nix b/pkgs/servers/web-apps/baikal/default.nix
new file mode 100644
index 000000000000..9af70fe420a7
--- /dev/null
+++ b/pkgs/servers/web-apps/baikal/default.nix
@@ -0,0 +1,36 @@
+{
+  stdenv,
+  lib,
+  fetchzip,
+  dataDir ? "/var/lib/baikal/",
+  configDir ? "/etc/baikal/",
+}:
+stdenv.mkDerivation rec {
+  pname = "baikal";
+  version = "0.9.3";
+
+  src = fetchzip {
+    url = "https://github.com/sabre-io/Baikal/releases/download/${version}/baikal-${version}.zip";
+    hash = "sha256-MHzLOOH0X0xjLTZrrxLTsR6Tp7Veqrv+OrFzj18MxJE=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir $out
+    cp -R * $out/
+    rm -rf $out/Specific
+    ln -s ${dataDir} $out/Specific
+    rm -rf $out/config
+    ln -s ${configDir} $out/config
+
+    sed -i '/$this->server =/a \        include "${configDir}/plugins.php";' $out/Core/Frameworks/Baikal/Core/Server.php
+  '';
+
+  meta = with lib; {
+    homepage = "https://sabre.io/baikal/";
+    description = "Baïkal is a lightweight CalDAV+CardDAV server";
+    license = licenses.gpl3;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0850c4ad65f4..81fc1a5afc45 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37312,6 +37312,8 @@ with pkgs;
 
   arpack = callPackage ../development/libraries/science/math/arpack { };
 
+  baikal = callPackage ../servers/web-apps/baikal { };
+
   blas = callPackage ../build-support/alternatives/blas { };
 
   blas-ilp64 = blas.override { isILP64 = true; };
