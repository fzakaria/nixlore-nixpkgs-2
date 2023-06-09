From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/24] those who package even further
Date: Fri, 09 Jun 2023 16:32:57 +0000
Message-ID: <236877.patch.04da2e2bb8eb@nixpkgs.nixlore.dev>
In-Reply-To: <236877@nixpkgs.nixlore.dev>
References: <236877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236877/commits/04da2e2bb8eb54f94b16fa2bd32f48e00927db1a
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/baserow.nix | 35 ++++++++++++++++-----
 nixos/tests/web-apps/baserow.nix            | 20 ++++++++++--
 pkgs/servers/baserow/nuxt.config.prod.js    |  7 +++++
 3 files changed, 53 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/servers/baserow/nuxt.config.prod.js

diff --git a/nixos/modules/services/web-apps/baserow.nix b/nixos/modules/services/web-apps/baserow.nix
index 710ed990b6b0..791b76a82d0a 100644
--- a/nixos/modules/services/web-apps/baserow.nix
+++ b/nixos/modules/services/web-apps/baserow.nix
@@ -13,6 +13,15 @@ let
   defaultEnvironment = cfg.environment // {
     PYTHONPATH = pythonPath;
   };
+  templateNuxtProdConfig = pkgs.writeText "nuxt.config.prod.js.in" ''
+  import base from './nuxt.config.base.js';
+
+  export default base(
+    @baseModules@,
+    @premiumModules@,
+    @enterpriseModules@
+  )
+  '';
   environmentAsFile = pkgs.writeText "baserow-environment" (concatStringsSep "\n"
     (mapAttrsToList (key: value: "${key}=\"${toString value}\"") cfg.environment));
   # TODO: handle env file and secrets.
@@ -71,6 +80,7 @@ in
         DJANGO_REDIS_URL = mkDefault "unix://${config.services.redis.servers.baserow.unixSocket}";
         DJANGO_CHANNEL_REDIS_URL = mkDefault "unix://${config.services.redis.servers.baserow.unixSocket}";
         DJANGO_SETTINGS_MODULE = mkDefault "baserow.config.settings.base";
+        BASEROW_TRIGGER_SYNC_TEMPLATES_AFTER_MIGRATION = mkDefault "false";
         NUXT_TELEMETRY_DISABLED = mkDefault "1";
       };
 
@@ -119,9 +129,7 @@ in
             Type = "oneshot";
             ExecStart = ''
               ${baserowManageScript}/bin/baserow-manage migrate
-              # When BASEROW_TRIGGER_SYNC_TEMPLATES_AFTER_MIGRATION is true
-              # We don't need to do it.
-              # baserow-manage sync_templates
+              ${baserowManageScript}/bin/baserow-manage sync_templates
             '';
           };
         };
@@ -133,18 +141,31 @@ in
 
           environment = defaultEnvironment // {
             NODE_MODULES = "${ui}/node_modules";
-            NODE_OPTIONS = "--openssl-legacy-provider";
+            NODE_OPTIONS = "--openssl-legacy-provider --dns-result-order=verbatim";
           };
 
           preStart = ''
-            ln -sf ${ui}/web-frontend/.nuxt /var/lib/baserow/
+            ln -sf ${ui}/web-frontend/.nuxt /var/lib/baserow/frontend/
+            ln -sf ${ui}/premium /var/lib/baserow/
+            ln -sf ${ui}/enterprise /var/lib/baserow/
+            ln -sf ${ui}/web-frontend/modules /var/lib/baserow/frontend/
+            mkdir -p /var/lib/baserow/frontend/config
+            ${pkgs.xorg.lndir}/bin/lndir -ignorelinks ${ui}/web-frontend/config /var/lib/baserow/frontend/config
+            ln -sf ${(pkgs.substituteAll {
+              src = templateNuxtProdConfig;
+              baseImport = "${ui}/web-frontend/config/nuxt.config.base.js";
+              baseModules = "${ui}/web-frontend";
+              premiumModules = "${ui}/premium/web-frontend";
+              enterpriseModules = "${ui}/enterprise/web-frontend";
+            })} /var/lib/baserow/frontend/config/nuxt.config.prod.js
           '';
 
           serviceConfig = defaultServiceConfig // {
-            WorkingDirectory = "/var/lib/baserow";
+            WorkingDirectory = "/var/lib/baserow/frontend";
+            StateDirectory = [ "baserow" "baserow/frontend" ];
             # https://github.com/nuxt/nuxt/issues/20714
             ExecStart = ''
-              ${ui}/web-frontend/node_modules/.bin/nuxt start
+              ${ui}/web-frontend/node_modules/.bin/nuxt start --config-file config/nuxt.config.local.js
             '';
           };
         };
diff --git a/nixos/tests/web-apps/baserow.nix b/nixos/tests/web-apps/baserow.nix
index 0a464352f565..0056f5b18502 100644
--- a/nixos/tests/web-apps/baserow.nix
+++ b/nixos/tests/web-apps/baserow.nix
@@ -10,7 +10,12 @@ import ../make-test-python.nix ({ lib, pkgs, ... }: {
       enable = true;
       environment = {
         # Needed for the frontend.
+        PUBLIC_BACKEND_URL = "http://localhost/api/";
+        BASEROW_DISABLE_PUBLIC_URL_CHECK = "1";
+        PRIVATE_BACKEND_URL = "http://[::1]:8000";
         BASEROW_PUBLIC_URL = "http://localhost";
+        BASEROW_BACKEND_DEBUG = "on";
+        BASEROW_BACKEND_LOG_LEVEL = "DEBUG";
         # Ensure we are allowed to do those requests.
         BASEROW_EXTRA_ALLOWED_HOSTS	= "localhost,[::1],127.0.0.1";
       };
@@ -37,7 +42,7 @@ import ../make-test-python.nix ({ lib, pkgs, ... }: {
           '';
         };
         locations."/" = {
-          proxyPass = "http://127.0.0.1:3000";
+          proxyPass = "http://[::1]:3000";
         };
       };
     };
@@ -52,10 +57,21 @@ import ../make-test-python.nix ({ lib, pkgs, ... }: {
 
     # Backend
     print(machine.succeed(
-        "curl -sSfL http://localhost/api/settings/"
+        "curl -sSfL http://localhost/api/_health/"
     ))
 
     # Frontend
+    machine.wait_for_unit("baserow-nuxt.service")
     machine.wait_for_open_port(3000)
+    # Test connection to backend through frontend
+    print(machine.succeed(
+        "curl -sSfL http://localhost/login/"
+    ))
+    print(machine.succeed(
+        "curl -sSfL http://localhost/_health/"
+    ))
+
+
+
   '';
 })
diff --git a/pkgs/servers/baserow/nuxt.config.prod.js b/pkgs/servers/baserow/nuxt.config.prod.js
new file mode 100644
index 000000000000..4645e4cddba0
--- /dev/null
+++ b/pkgs/servers/baserow/nuxt.config.prod.js
@@ -0,0 +1,7 @@
+import base from './nuxt.config.base.js';
+
+export default base(
+  @baseModules@,
+  @premiumModules@,
+  @enterpriseModules@
+)
