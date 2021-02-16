From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] sourcehut: default nginx setup
Date: Tue, 16 Feb 2021 00:38:28 +0000
Message-ID: <113244.patch.5dc917c87563@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244/commits/5dc917c87563e832ad2dc108a0871c4cc7f77a03
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/misc/sourcehut/builds.nix        |  7 ++++
 .../services/misc/sourcehut/default.nix       | 27 +++++++++++++--
 .../services/misc/sourcehut/dispatch.nix      |  7 ++++
 nixos/modules/services/misc/sourcehut/git.nix | 34 +++++++++++++++++--
 nixos/modules/services/misc/sourcehut/hg.nix  |  8 +++++
 nixos/modules/services/misc/sourcehut/hub.nix |  7 ++++
 .../modules/services/misc/sourcehut/lists.nix |  7 ++++
 nixos/modules/services/misc/sourcehut/man.nix |  7 ++++
 .../modules/services/misc/sourcehut/meta.nix  |  7 ++++
 .../modules/services/misc/sourcehut/paste.nix |  7 ++++
 .../modules/services/misc/sourcehut/todo.nix  |  7 ++++
 11 files changed, 120 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/sourcehut/builds.nix b/nixos/modules/services/misc/sourcehut/builds.nix
index 0c8ab6f9d505..fd4459ae85c4 100644
--- a/nixos/modules/services/misc/sourcehut/builds.nix
+++ b/nixos/modules/services/misc/sourcehut/builds.nix
@@ -201,5 +201,12 @@ in
       "builds.sr.ht::worker".controlcmd = mkDefault "${image_dir}/images/control";
       "builds.sr.ht::worker".timeout = mkDefault "3m";
     };
+
+    services.nginx.virtualHosts."builds.${cfg.hostName}" = {
+      forceSSL = true;
+      locations."/".proxyPass = "http://${cfg.address}:${toString port}";
+      locations."/query".proxyPass = "http://${cfg.address}:${toString (port + 100)}";
+      locations."/static".root = "${pkgs.sourcehut.buildsrht}/${pkgs.sourcehut.python.sitePackages}/buildsrht";
+    };
   };
 }
diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
index 6aa4ce6d69a8..b667bf9b4c1c 100644
--- a/nixos/modules/services/misc/sourcehut/default.nix
+++ b/nixos/modules/services/misc/sourcehut/default.nix
@@ -4,7 +4,7 @@ with lib;
 let
   cfg = config.services.sourcehut;
   cfgIni = cfg.settings;
-  settingsFormat = pkgs.formats.ini {};
+  settingsFormat = pkgs.formats.ini { };
 
   # Specialized python containing all the modules
   python = pkgs.sourcehut.python.withPackages (ps: with ps; [
@@ -35,6 +35,17 @@ in
       ./builds.nix
       ./lists.nix
       ./dispatch.nix
+      (mkRemovedOptionModule [ "services" "sourcehut" "nginx" "enable" ] ''
+        The sourcehut module supports `nginx` as a local reverse-proxy by default and doesn't
+        support other reverse-proxies officially.
+
+        However it's possible to use an alternative reverse-proxy by
+
+          * disabling nginx
+          * adjusting the relevant settings for server addresses and ports directly
+
+        Further details about this can be found in the `Sourcehut`-section of the NixOS-manual.
+      '')
     ];
 
   options.services.sourcehut = {
@@ -56,6 +67,13 @@ in
       '';
     };
 
+    hostName = mkOption {
+      type = types.str;
+      description = ''
+        Host name used by reverse-proxy.
+      '';
+    };
+
     address = mkOption {
       type = types.str;
       default = "127.0.0.1";
@@ -113,8 +131,11 @@ in
 
     virtualisation.docker.enable = true;
     environment.etc."sr.ht/config.ini".source =
-        settingsFormat.generate "sourcehut-config.ini" (mapAttrsRecursive (
-            path: v: if v == null then "" else v) cfg.settings);
+      settingsFormat.generate "sourcehut-config.ini" (mapAttrsRecursive
+        (
+          path: v: if v == null then "" else v
+        )
+        cfg.settings);
 
     environment.systemPackages = [ cfg.python ];
 
diff --git a/nixos/modules/services/misc/sourcehut/dispatch.nix b/nixos/modules/services/misc/sourcehut/dispatch.nix
index 3c54ba7b9290..27a4b0485109 100644
--- a/nixos/modules/services/misc/sourcehut/dispatch.nix
+++ b/nixos/modules/services/misc/sourcehut/dispatch.nix
@@ -113,5 +113,12 @@ in
       "dispatch.sr.ht::gitlab".repo-cache = mkDefault "./repo-cache";
       # "dispatch.sr.ht::gitlab"."gitlab.com" = mkDefault "GitLab:application id:secret";
     };
+
+    services.nginx.virtualHosts."dispatch.${cfg.hostName}" = {
+      forceSSL = true;
+      locations."/".proxyPass = "http://${cfg.address}:${toString port}";
+      locations."/query".proxyPass = "http://${cfg.address}:${toString (port + 100)}";
+      locations."/static".root = "${pkgs.sourcehut.dispatchsrht}/${pkgs.sourcehut.python.sitePackages}/dispatchsrht";
+    };
   };
 }
diff --git a/nixos/modules/services/misc/sourcehut/git.nix b/nixos/modules/services/misc/sourcehut/git.nix
index 533dcc6cc669..cb6bcf9aff1b 100644
--- a/nixos/modules/services/misc/sourcehut/git.nix
+++ b/nixos/modules/services/misc/sourcehut/git.nix
@@ -178,9 +178,39 @@ in
       # value. When someone tries to log in as this user, this program is executed
       # and is expected to omit an AuthorizedKeys file.
       #
+      # Discard of the string context is in order to allow derivation-dervied strings.
+      # This is safe if the relevant package is installed which will be the case if the setting is utilized.
+      #
       # Uncomment the relevant lines to enable the various sr.ht dispatchers.
-      "git.sr.ht::dispatch"."/run/current-system/sw/bin/gitsrht-keys" = mkDefault "${user}:${user}";
-      "git.sr.ht::dispatch"."/run/current-system/sw/bin/buildsrht-keys" = mkDefault "buildsrht:buildsrht";
+      "git.sr.ht::dispatch".${builtins.unsafeDiscardStringContext "${pkgs.sourcehut.gitsrht}/bin/gitsrht-keys"} = mkDefault "${user}:${user}";
+      "git.sr.ht::dispatch".${builtins.unsafeDiscardStringContext "${pkgs.sourcehut.buildsrht}/bin/buildsrht-keys"} = mkDefault "buildsrht:buildsrht";
+    };
+
+    services.nginx.virtualHosts."git.${cfg.hostName}" = {
+      forceSSL = true;
+      locations."/".proxyPass = "http://${cfg.address}:${toString port}";
+      locations."/query".proxyPass = "http://${cfg.address}:${toString (port + 100)}";
+      locations."/static".root = "${pkgs.sourcehut.gitsrht}/${pkgs.sourcehut.python.sitePackages}/gitsrht";
+      extraConfig = ''
+            location = /authorize {
+            proxy_pass http://${cfg.address}:${toString port};
+            proxy_pass_request_body off;
+            proxy_set_header Content-Length "";
+            proxy_set_header X-Original-URI $request_uri;
+        }
+            location ~ ^/([^/]+)/([^/]+)/(HEAD|info/refs|objects/info/.*|git-upload-pack).*$ {
+                auth_request /authorize;
+                root /var/lib/git;
+                fastcgi_pass unix:/run/fcgiwrap.sock;
+                fastcgi_param SCRIPT_FILENAME ${pkgs.git}/bin/git-http-backend;
+                fastcgi_param PATH_INFO $uri;
+                fastcgi_param GIT_PROJECT_ROOT $document_root;
+                fastcgi_read_timeout 500s;
+                include ${pkgs.nginx}/conf/fastcgi_params;
+                gzip off;
+            }
+      '';
+
     };
   };
 }
diff --git a/nixos/modules/services/misc/sourcehut/hg.nix b/nixos/modules/services/misc/sourcehut/hg.nix
index 905f6e43b781..e95089b0d2fe 100644
--- a/nixos/modules/services/misc/sourcehut/hg.nix
+++ b/nixos/modules/services/misc/sourcehut/hg.nix
@@ -161,5 +161,13 @@ in
       # Uncomment the relevant lines to enable the various sr.ht dispatchers.
       "hg.sr.ht::dispatch"."/run/current-system/sw/bin/hgsrht-keys" = mkDefault "${user}:${user}";
     };
+
+    # TODO: requires testing and addition of hg-specific requirements
+    services.nginx.virtualHosts."hg.${cfg.hostName}" = {
+      forceSSL = true;
+      locations."/".proxyPass = "http://${cfg.address}:${toString port}";
+      locations."/query".proxyPass = "http://${cfg.address}:${toString (port + 100)}";
+      locations."/static".root = "${pkgs.sourcehut.hgsrht}/${pkgs.sourcehut.python.sitePackages}/hgsrht";
+    };
   };
 }
diff --git a/nixos/modules/services/misc/sourcehut/hub.nix b/nixos/modules/services/misc/sourcehut/hub.nix
index b3f95ef18d00..0cfc220441eb 100644
--- a/nixos/modules/services/misc/sourcehut/hub.nix
+++ b/nixos/modules/services/misc/sourcehut/hub.nix
@@ -102,5 +102,12 @@ in
       "hub.sr.ht".oauth-client-id = mkDefault null;
       "hub.sr.ht".oauth-client-secret = mkDefault null;
     };
+
+    services.nginx.virtualHosts."hub.${cfg.hostName}" = {
+      forceSSL = true;
+      locations."/".proxyPass = "http://${cfg.address}:${toString port}";
+      locations."/query".proxyPass = "http://${cfg.address}:${toString (port + 100)}";
+      locations."/static".root = "${pkgs.sourcehut.hubsrht}/${pkgs.sourcehut.python.sitePackages}/hubsrht";
+    };
   };
 }
diff --git a/nixos/modules/services/misc/sourcehut/lists.nix b/nixos/modules/services/misc/sourcehut/lists.nix
index 6120fecf5b63..e05357306e61 100644
--- a/nixos/modules/services/misc/sourcehut/lists.nix
+++ b/nixos/modules/services/misc/sourcehut/lists.nix
@@ -174,5 +174,12 @@ in
       "lists.sr.ht::worker".reject-mimetypes = mkDefault "text/html";
 
     };
+
+    services.nginx.virtualHosts."lists.${cfg.hostName}" = {
+      forceSSL = true;
+      locations."/".proxyPass = "http://${cfg.address}:${toString port}";
+      locations."/query".proxyPass = "http://${cfg.address}:${toString (port + 100)}";
+      locations."/static".root = "${pkgs.sourcehut.listssrht}/${pkgs.sourcehut.python.sitePackages}/listssrht";
+    };
   };
 }
diff --git a/nixos/modules/services/misc/sourcehut/man.nix b/nixos/modules/services/misc/sourcehut/man.nix
index a83d9655c6f4..3b14e06ad2d0 100644
--- a/nixos/modules/services/misc/sourcehut/man.nix
+++ b/nixos/modules/services/misc/sourcehut/man.nix
@@ -110,5 +110,12 @@ in
       "man.sr.ht".oauth-client-id = mkDefault null;
       "man.sr.ht".oauth-client-secret = mkDefault null;
     };
+
+    services.nginx.virtualHosts."man.${cfg.hostName}" = {
+      forceSSL = true;
+      locations."/".proxyPass = "http://${cfg.address}:${toString port}";
+      locations."/query".proxyPass = "http://${cfg.address}:${toString (port + 100)}";
+      locations."/static".root = "${pkgs.sourcehut.mansrht}/${pkgs.sourcehut.python.sitePackages}/mansrht";
+    };
   };
 }
diff --git a/nixos/modules/services/misc/sourcehut/meta.nix b/nixos/modules/services/misc/sourcehut/meta.nix
index aafdf3310654..e3f6ab9711cc 100644
--- a/nixos/modules/services/misc/sourcehut/meta.nix
+++ b/nixos/modules/services/misc/sourcehut/meta.nix
@@ -199,5 +199,12 @@ in
       "meta.sr.ht::billing".stripe-public-key = mkDefault null;
       "meta.sr.ht::billing".stripe-secret-key = mkDefault null;
     };
+
+    services.nginx.virtualHosts."meta.${cfg.hostName}" = {
+      forceSSL = true;
+      locations."/".proxyPass = "http://${cfg.address}:${toString port}";
+      locations."/query".proxyPass = "http://${cfg.address}:${toString (port + 100)}";
+      locations."/static".root = "${pkgs.sourcehut.metasrht}/${pkgs.sourcehut.python.sitePackages}/metasrht";
+    };
   };
 }
diff --git a/nixos/modules/services/misc/sourcehut/paste.nix b/nixos/modules/services/misc/sourcehut/paste.nix
index 1d136875ddda..4ac2445951f8 100644
--- a/nixos/modules/services/misc/sourcehut/paste.nix
+++ b/nixos/modules/services/misc/sourcehut/paste.nix
@@ -121,5 +121,12 @@ in
       "paste.sr.ht".oauth-client-secret = mkDefault null;
       "paste.sr.ht".webhooks = mkDefault "redis://${rcfg.bind}:${toString rcfg.port}/5";
     };
+
+    services.nginx.virtualHosts."paste.${cfg.hostName}" = {
+      forceSSL = true;
+      locations."/".proxyPass = "http://${cfg.address}:${toString port}";
+      locations."/query".proxyPass = "http://${cfg.address}:${toString (port + 100)}";
+      locations."/static".root = "${pkgs.sourcehut.pastesrht}/${pkgs.sourcehut.python.sitePackages}/pastesrht";
+    };
   };
 }
diff --git a/nixos/modules/services/misc/sourcehut/todo.nix b/nixos/modules/services/misc/sourcehut/todo.nix
index ff19e9b59937..13e281f0d8f4 100644
--- a/nixos/modules/services/misc/sourcehut/todo.nix
+++ b/nixos/modules/services/misc/sourcehut/todo.nix
@@ -134,5 +134,12 @@ in
 
       "todo.sr.ht::mail".posting-domain = mkDefault "example.org";
     };
+
+    services.nginx.virtualHosts."todo.${cfg.hostName}" = {
+      forceSSL = true;
+      locations."/".proxyPass = "http://${cfg.address}:${toString port}";
+      locations."/query".proxyPass = "http://${cfg.address}:${toString (port + 100)}";
+      locations."/static".root = "${pkgs.sourcehut.todosrht}/${pkgs.sourcehut.python.sitePackages}/todosrht";
+    };
   };
 }
