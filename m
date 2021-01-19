From: "Laurent Barattero" <afix@larueluberlu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: add cgit sub-service
Date: Tue, 19 Jan 2021 07:54:31 +0000
Message-ID: <109915.patch.90922d4d8e0a@nixpkgs.nixlore.dev>
In-Reply-To: <109915@nixpkgs.nixlore.dev>
References: <109915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109915/commits/90922d4d8e0a75be9c6bcc41a54c153d9161e4ce
X-GitHub-Login: afix-space
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/web-servers/nginx/cgit.nix       | 112 ++++++++++++++++++
 2 files changed, 113 insertions(+)
 create mode 100644 nixos/modules/services/web-servers/nginx/cgit.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1ccfba684536..8230fef2d25f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -919,6 +919,7 @@
   ./services/web-servers/mighttpd2.nix
   ./services/web-servers/minio.nix
   ./services/web-servers/molly-brown.nix
+  ./services/web-servers/nginx/cgit.nix
   ./services/web-servers/nginx/default.nix
   ./services/web-servers/nginx/gitweb.nix
   ./services/web-servers/phpfpm/default.nix
diff --git a/nixos/modules/services/web-servers/nginx/cgit.nix b/nixos/modules/services/web-servers/nginx/cgit.nix
new file mode 100644
index 000000000000..f7e69679cb40
--- /dev/null
+++ b/nixos/modules/services/web-servers/nginx/cgit.nix
@@ -0,0 +1,112 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.nginx.cgit;
+  configFile = pkgs.writeText "cgitrc"
+    ''
+      css=/cgit.css
+      logo=/cgit.png
+      favicon=/favicon.ico
+
+      # user configuration
+      ${cfg.configText}
+    '';
+in
+{
+
+  options.services.nginx.cgit = {
+
+    enable = mkOption {
+      default = false;
+      type = types.bool;
+      description = ''
+        If true, enable cgit (fast web interface for git repositories) as a
+        sub-service in nginx.
+      '';
+    };
+
+    location = mkOption {
+      default = "/";
+      type = types.str;
+      description = ''
+        Location to serve cgit on.
+      '';
+    };
+
+    configText = mkOption {
+      default = "";
+      example = ''
+        virtual-root=/
+        source-filter=''${pkgs.cgit}/lib/cgit/filters/syntax-highlighting.py
+        about-filter=''${pkgs.cgit}/lib/cgit/filters/about-formatting.sh
+        cache-size=1000
+        scan-path=/srv/git
+      '';
+      type = types.lines;
+      description = ''
+        Verbatim contents of the cgit runtime configuration file. Documentation
+        (with cgitrc example file) is available in "man cgitrc". Or online:
+        http://git.zx2c4.com/cgit/tree/cgitrc.5.txt
+      '';
+    };
+
+    virtualHost = mkOption {
+      default = "_";
+      type = types.str;
+      description = ''
+        VirtualHost to serve cgit on. Default is catch-all.
+      '';
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+
+    # make the cgitrc manpage available
+    environment.systemPackages = [ pkgs.cgit ];
+
+    services.fcgiwrap.enable = true;
+
+    services.nginx = {
+      virtualHosts.${cfg.virtualHost} = {
+        locations."${cfg.location}" = {
+          extraConfig =
+          ''
+            gzip off;
+            root ${pkgs.cgit}/cgit/;
+            try_files   $uri @cgit;
+          '';
+        };
+        locations."~* ^/(cgit.(css|png)|favicon.ico|robots.txt)" = {
+          root = "${pkgs.cgit}/cgit/";
+        };
+        locations."@cgit" = {
+          extraConfig =
+            let pathInfo = if cfg.location == "/"
+              then
+              ''
+                fastcgi_param   PATH_INFO   $uri;
+              ''
+              else
+              ''
+                fastcgi_split_path_info  ^(${cfg.location}/)(/?.+)$;
+                fastcgi_param  PATH_INFO  $fastcgi_path_info;
+              '';
+            in
+            ''
+              include ${pkgs.nginx}/conf/fastcgi_params;
+              fastcgi_param   CGIT_CONFIG     ${configFile};
+              fastcgi_param   SCRIPT_FILENAME ${pkgs.cgit}/cgit/cgit.cgi;
+              fastcgi_param   QUERY_STRING    $args;
+              fastcgi_param   HTTP_HOST       $server_name;
+              fastcgi_pass    unix:/run/fcgiwrap.socket;
+            '' + pathInfo;
+        };
+      };
+    };
+
+  };
+
+}
