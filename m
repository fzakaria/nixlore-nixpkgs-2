From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] sourcehut: re-structure settings
Date: Tue, 16 Feb 2021 00:38:30 +0000
Message-ID: <113244.patch.d99becdbe167@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244/commits/d99becdbe1679e8767a147a4e23eb1d668f95a25
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/misc/sourcehut/builds.nix  | 17 +++++++++++------
 .../modules/services/misc/sourcehut/default.nix |  9 ++++++---
 .../services/misc/sourcehut/dispatch.nix        |  4 ++--
 nixos/modules/services/misc/sourcehut/git.nix   |  2 +-
 nixos/modules/services/misc/sourcehut/hg.nix    |  4 ++--
 nixos/modules/services/misc/sourcehut/hub.nix   |  4 ++--
 nixos/modules/services/misc/sourcehut/lists.nix |  6 +++---
 nixos/modules/services/misc/sourcehut/man.nix   |  4 ++--
 nixos/modules/services/misc/sourcehut/meta.nix  |  6 +++---
 nixos/modules/services/misc/sourcehut/paste.nix |  4 ++--
 nixos/modules/services/misc/sourcehut/todo.nix  |  6 +++---
 11 files changed, 37 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/services/misc/sourcehut/builds.nix b/nixos/modules/services/misc/sourcehut/builds.nix
index fd4459ae85c4..9945ed3fa764 100644
--- a/nixos/modules/services/misc/sourcehut/builds.nix
+++ b/nixos/modules/services/misc/sourcehut/builds.nix
@@ -75,8 +75,6 @@ in
       '';
     };
 
-
-
   };
 
   config = with scfg; let
@@ -173,10 +171,9 @@ in
       };
     };
 
-
     services.sourcehut.settings = {
       # URL builds.sr.ht is being served at (protocol://domain)
-      "builds.sr.ht".origin = mkDefault "http://builds.sr.ht.local";
+      "builds.sr.ht".origin = mkDefault "http://builds.${cfg.originBase}";
       # Address and port to bind the debug server to
       "builds.sr.ht".debug-host = mkDefault "0.0.0.0";
       "builds.sr.ht".debug-port = mkDefault port;
@@ -195,14 +192,22 @@ in
 
       # Location for build logs, images, and control command
     } // lib.attrsets.optionalAttrs scfg.enableWorker {
-      "builds.sr.ht::worker".name = mkDefault "runner.sr.ht.local";
+      # Default worker stores logs that are accessible via this address:port
+      "builds.sr.ht::worker".name = mkDefault "127.0.0.1:5020";
       "builds.sr.ht::worker".buildlogs = mkDefault "${scfg.statePath}/logs";
       "builds.sr.ht::worker".images = mkDefault "${image_dir}/images";
       "builds.sr.ht::worker".controlcmd = mkDefault "${image_dir}/images/control";
       "builds.sr.ht::worker".timeout = mkDefault "3m";
     };
 
-    services.nginx.virtualHosts."builds.${cfg.hostName}" = {
+    services.nginx.virtualHosts."logs.sr.ht" =
+      if scfg.enableWorker then {
+        listen = with builtins; let address = split ":" cfg.settings."builds.sr.ht::worker".name;
+        in [{ addr = elemAt address 0; port = lib.toInt (elemAt address 2); }];
+        locations."/logs".root = "${scfg.statePath}";
+      } else { };
+
+    services.nginx.virtualHosts."builds.${cfg.originBase}" = {
       forceSSL = true;
       locations."/".proxyPass = "http://${cfg.address}:${toString port}";
       locations."/query".proxyPass = "http://${cfg.address}:${toString (port + 100)}";
diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
index 7ee409f74980..49c258587b13 100644
--- a/nixos/modules/services/misc/sourcehut/default.nix
+++ b/nixos/modules/services/misc/sourcehut/default.nix
@@ -67,10 +67,11 @@ in
       '';
     };
 
-    hostName = mkOption {
+    originBase = mkOption {
       type = types.str;
+      default = with config.networking; hostName + lib.optionalString (domain != null) ".${domain}";
       description = ''
-        Host name used by reverse-proxy.
+        Host name used by reverse-proxy and for default settings. Will host services at git."''${originBase}". For example: git.sr.ht
       '';
     };
 
@@ -101,7 +102,9 @@ in
     };
 
     settings = mkOption {
-      type = settingsFormat.type;
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+      };
       default = { };
       description = ''
         The configuration for the sourcehut network.
diff --git a/nixos/modules/services/misc/sourcehut/dispatch.nix b/nixos/modules/services/misc/sourcehut/dispatch.nix
index 27a4b0485109..f2edeafbd4e7 100644
--- a/nixos/modules/services/misc/sourcehut/dispatch.nix
+++ b/nixos/modules/services/misc/sourcehut/dispatch.nix
@@ -90,7 +90,7 @@ in
 
     services.sourcehut.settings = {
       # URL dispatch.sr.ht is being served at (protocol://domain)
-      "dispatch.sr.ht".origin = mkDefault "http://dispatch.sr.ht.local";
+      "dispatch.sr.ht".origin = mkDefault "http://dispatch.${cfg.originBase}";
       # Address and port to bind the debug server to
       "dispatch.sr.ht".debug-host = mkDefault "0.0.0.0";
       "dispatch.sr.ht".debug-port = mkDefault port;
@@ -114,7 +114,7 @@ in
       # "dispatch.sr.ht::gitlab"."gitlab.com" = mkDefault "GitLab:application id:secret";
     };
 
-    services.nginx.virtualHosts."dispatch.${cfg.hostName}" = {
+    services.nginx.virtualHosts."dispatch.${cfg.originBase}" = {
       forceSSL = true;
       locations."/".proxyPass = "http://${cfg.address}:${toString port}";
       locations."/query".proxyPass = "http://${cfg.address}:${toString (port + 100)}";
diff --git a/nixos/modules/services/misc/sourcehut/git.nix b/nixos/modules/services/misc/sourcehut/git.nix
index cb6bcf9aff1b..85ec3a18ea4b 100644
--- a/nixos/modules/services/misc/sourcehut/git.nix
+++ b/nixos/modules/services/misc/sourcehut/git.nix
@@ -186,7 +186,7 @@ in
       "git.sr.ht::dispatch".${builtins.unsafeDiscardStringContext "${pkgs.sourcehut.buildsrht}/bin/buildsrht-keys"} = mkDefault "buildsrht:buildsrht";
     };
 
-    services.nginx.virtualHosts."git.${cfg.hostName}" = {
+    services.nginx.virtualHosts."git.${cfg.originBase}" = {
       forceSSL = true;
       locations."/".proxyPass = "http://${cfg.address}:${toString port}";
       locations."/query".proxyPass = "http://${cfg.address}:${toString (port + 100)}";
diff --git a/nixos/modules/services/misc/sourcehut/hg.nix b/nixos/modules/services/misc/sourcehut/hg.nix
index e95089b0d2fe..763765fa8bd3 100644
--- a/nixos/modules/services/misc/sourcehut/hg.nix
+++ b/nixos/modules/services/misc/sourcehut/hg.nix
@@ -129,7 +129,7 @@ in
 
     services.sourcehut.settings = {
       # URL hg.sr.ht is being served at (protocol://domain)
-      "hg.sr.ht".origin = mkDefault "http://hg.sr.ht.local";
+      "hg.sr.ht".origin = mkDefault "http://hg.${cfg.originBase}";
       # Address and port to bind the debug server to
       "hg.sr.ht".debug-host = mkDefault "0.0.0.0";
       "hg.sr.ht".debug-port = mkDefault port;
@@ -163,7 +163,7 @@ in
     };
 
     # TODO: requires testing and addition of hg-specific requirements
-    services.nginx.virtualHosts."hg.${cfg.hostName}" = {
+    services.nginx.virtualHosts."hg.${cfg.originBase}" = {
       forceSSL = true;
       locations."/".proxyPass = "http://${cfg.address}:${toString port}";
       locations."/query".proxyPass = "http://${cfg.address}:${toString (port + 100)}";
diff --git a/nixos/modules/services/misc/sourcehut/hub.nix b/nixos/modules/services/misc/sourcehut/hub.nix
index 0cfc220441eb..e7ab281ffb5c 100644
--- a/nixos/modules/services/misc/sourcehut/hub.nix
+++ b/nixos/modules/services/misc/sourcehut/hub.nix
@@ -89,7 +89,7 @@ in
 
     services.sourcehut.settings = {
       # URL hub.sr.ht is being served at (protocol://domain)
-      "hub.sr.ht".origin = mkDefault "http://hub.sr.ht.local";
+      "hub.sr.ht".origin = mkDefault "http://hub.${cfg.originBase}";
       # Address and port to bind the debug server to
       "hub.sr.ht".debug-host = mkDefault "0.0.0.0";
       "hub.sr.ht".debug-port = mkDefault port;
@@ -103,7 +103,7 @@ in
       "hub.sr.ht".oauth-client-secret = mkDefault null;
     };
 
-    services.nginx.virtualHosts."hub.${cfg.hostName}" = {
+    services.nginx.virtualHosts."hub.${cfg.originBase}" = {
       forceSSL = true;
       locations."/".proxyPass = "http://${cfg.address}:${toString port}";
       locations."/query".proxyPass = "http://${cfg.address}:${toString (port + 100)}";
diff --git a/nixos/modules/services/misc/sourcehut/lists.nix b/nixos/modules/services/misc/sourcehut/lists.nix
index e05357306e61..87817d33be72 100644
--- a/nixos/modules/services/misc/sourcehut/lists.nix
+++ b/nixos/modules/services/misc/sourcehut/lists.nix
@@ -139,7 +139,7 @@ in
 
     services.sourcehut.settings = {
       # URL lists.sr.ht is being served at (protocol://domain)
-      "lists.sr.ht".origin = mkDefault "http://lists.sr.ht.local";
+      "lists.sr.ht".origin = mkDefault "http://lists.${cfg.originBase}";
       # Address and port to bind the debug server to
       "lists.sr.ht".debug-host = mkDefault "0.0.0.0";
       "lists.sr.ht".debug-port = mkDefault port;
@@ -162,7 +162,7 @@ in
       # Allow creation
       "lists.sr.ht".allow-new-lists = mkDefault "no";
       # Posting Domain
-      "lists.sr.ht".posting-domain = mkDefault "lists.sr.ht.local";
+      "lists.sr.ht".posting-domain = mkDefault "lists.${cfg.originBase}";
 
       # Path for the lmtp daemon's unix socket. Direct incoming mail to this socket.
       # Alternatively, specify IP:PORT and an SMTP server will be run instead.
@@ -175,7 +175,7 @@ in
 
     };
 
-    services.nginx.virtualHosts."lists.${cfg.hostName}" = {
+    services.nginx.virtualHosts."lists.${cfg.originBase}" = {
       forceSSL = true;
       locations."/".proxyPass = "http://${cfg.address}:${toString port}";
       locations."/query".proxyPass = "http://${cfg.address}:${toString (port + 100)}";
diff --git a/nixos/modules/services/misc/sourcehut/man.nix b/nixos/modules/services/misc/sourcehut/man.nix
index 3b14e06ad2d0..980733e9e0a8 100644
--- a/nixos/modules/services/misc/sourcehut/man.nix
+++ b/nixos/modules/services/misc/sourcehut/man.nix
@@ -97,7 +97,7 @@ in
 
     services.sourcehut.settings = {
       # URL man.sr.ht is being served at (protocol://domain)
-      "man.sr.ht".origin = mkDefault "http://man.sr.ht.local";
+      "man.sr.ht".origin = mkDefault "http://man.${cfg.originBase}";
       # Address and port to bind the debug server to
       "man.sr.ht".debug-host = mkDefault "0.0.0.0";
       "man.sr.ht".debug-port = mkDefault port;
@@ -111,7 +111,7 @@ in
       "man.sr.ht".oauth-client-secret = mkDefault null;
     };
 
-    services.nginx.virtualHosts."man.${cfg.hostName}" = {
+    services.nginx.virtualHosts."man.${cfg.originBase}" = {
       forceSSL = true;
       locations."/".proxyPass = "http://${cfg.address}:${toString port}";
       locations."/query".proxyPass = "http://${cfg.address}:${toString (port + 100)}";
diff --git a/nixos/modules/services/misc/sourcehut/meta.nix b/nixos/modules/services/misc/sourcehut/meta.nix
index e3f6ab9711cc..ee7125822b70 100644
--- a/nixos/modules/services/misc/sourcehut/meta.nix
+++ b/nixos/modules/services/misc/sourcehut/meta.nix
@@ -160,7 +160,7 @@ in
 
     services.sourcehut.settings = {
       # URL meta.sr.ht is being served at (protocol://domain)
-      "meta.sr.ht".origin = mkDefault "http://meta.sr.ht.local";
+      "meta.sr.ht".origin = mkDefault "https://meta.${cfg.originBase}";
       # Address and port to bind the debug server to
       "meta.sr.ht".debug-host = mkDefault "0.0.0.0";
       "meta.sr.ht".debug-port = mkDefault port;
@@ -179,7 +179,7 @@ in
       # If "no", public registration will not be permitted.
       "meta.sr.ht::settings".registration = mkDefault "no";
       # Where to redirect new users upon registration
-      "meta.sr.ht::settings".onboarding-redirect = mkDefault "http://example.org";
+      "meta.sr.ht::settings".onboarding-redirect = mkDefault "https://meta.${cfg.originBase}";
       # How many invites each user is issued upon registration (only applicable if
       # open registration is disabled)
       "meta.sr.ht::settings".user-invites = mkDefault 5;
@@ -200,7 +200,7 @@ in
       "meta.sr.ht::billing".stripe-secret-key = mkDefault null;
     };
 
-    services.nginx.virtualHosts."meta.${cfg.hostName}" = {
+    services.nginx.virtualHosts."meta.${cfg.originBase}" = {
       forceSSL = true;
       locations."/".proxyPass = "http://${cfg.address}:${toString port}";
       locations."/query".proxyPass = "http://${cfg.address}:${toString (port + 100)}";
diff --git a/nixos/modules/services/misc/sourcehut/paste.nix b/nixos/modules/services/misc/sourcehut/paste.nix
index 4ac2445951f8..a4c0b5b5ef2b 100644
--- a/nixos/modules/services/misc/sourcehut/paste.nix
+++ b/nixos/modules/services/misc/sourcehut/paste.nix
@@ -107,7 +107,7 @@ in
 
     services.sourcehut.settings = {
       # URL paste.sr.ht is being served at (protocol://domain)
-      "paste.sr.ht".origin = mkDefault "http://paste.sr.ht.local";
+      "paste.sr.ht".origin = mkDefault "http://paste.${cfg.originBase}";
       # Address and port to bind the debug server to
       "paste.sr.ht".debug-host = mkDefault "0.0.0.0";
       "paste.sr.ht".debug-port = mkDefault port;
@@ -122,7 +122,7 @@ in
       "paste.sr.ht".webhooks = mkDefault "redis://${rcfg.bind}:${toString rcfg.port}/5";
     };
 
-    services.nginx.virtualHosts."paste.${cfg.hostName}" = {
+    services.nginx.virtualHosts."paste.${cfg.originBase}" = {
       forceSSL = true;
       locations."/".proxyPass = "http://${cfg.address}:${toString port}";
       locations."/query".proxyPass = "http://${cfg.address}:${toString (port + 100)}";
diff --git a/nixos/modules/services/misc/sourcehut/todo.nix b/nixos/modules/services/misc/sourcehut/todo.nix
index 13e281f0d8f4..34ebccefb9f0 100644
--- a/nixos/modules/services/misc/sourcehut/todo.nix
+++ b/nixos/modules/services/misc/sourcehut/todo.nix
@@ -106,7 +106,7 @@ in
 
     services.sourcehut.settings = {
       # URL todo.sr.ht is being served at (protocol://domain)
-      "todo.sr.ht".origin = mkDefault "http://todo.sr.ht.local";
+      "todo.sr.ht".origin = mkDefault "http://todo.${cfg.originBase}";
       # Address and port to bind the debug server to
       "todo.sr.ht".debug-host = mkDefault "0.0.0.0";
       "todo.sr.ht".debug-port = mkDefault port;
@@ -132,10 +132,10 @@ in
       # group.
       "todo.sr.ht::mail".sock-group = mkDefault "postfix";
 
-      "todo.sr.ht::mail".posting-domain = mkDefault "example.org";
+      "todo.sr.ht::mail".posting-domain = mkDefault "todo.${cfg.originBase}";
     };
 
-    services.nginx.virtualHosts."todo.${cfg.hostName}" = {
+    services.nginx.virtualHosts."todo.${cfg.originBase}" = {
       forceSSL = true;
       locations."/".proxyPass = "http://${cfg.address}:${toString port}";
       locations."/query".proxyPass = "http://${cfg.address}:${toString (port + 100)}";
