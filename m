From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/24] this can only be hell
Date: Fri, 09 Jun 2023 16:32:56 +0000
Message-ID: <236877.patch.20c04239aadd@nixpkgs.nixlore.dev>
In-Reply-To: <236877@nixpkgs.nixlore.dev>
References: <236877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236877/commits/20c04239aadd9dc8f821b4a0efb03475574f9b4c
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/baserow.nix |  7 +++---
 pkgs/servers/baserow/frontend.nix           | 24 ++++++++++++++++-----
 2 files changed, 23 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/web-apps/baserow.nix b/nixos/modules/services/web-apps/baserow.nix
index 9b4ea36c2a68..710ed990b6b0 100644
--- a/nixos/modules/services/web-apps/baserow.nix
+++ b/nixos/modules/services/web-apps/baserow.nix
@@ -14,7 +14,7 @@ let
     PYTHONPATH = pythonPath;
   };
   environmentAsFile = pkgs.writeText "baserow-environment" (concatStringsSep "\n"
-    (mapAttrsToList (key: value: "${key}=\"${toString value}\"")));
+    (mapAttrsToList (key: value: "${key}=\"${toString value}\"") cfg.environment));
   # TODO: handle env file and secrets.
   baserowManageScript = pkgs.writeShellScriptBin "baserow-manage" ''
     set -a
@@ -71,6 +71,7 @@ in
         DJANGO_REDIS_URL = mkDefault "unix://${config.services.redis.servers.baserow.unixSocket}";
         DJANGO_CHANNEL_REDIS_URL = mkDefault "unix://${config.services.redis.servers.baserow.unixSocket}";
         DJANGO_SETTINGS_MODULE = mkDefault "baserow.config.settings.base";
+        NUXT_TELEMETRY_DISABLED = mkDefault "1";
       };
 
       services.redis.servers.baserow.enable = true;
@@ -136,14 +137,14 @@ in
           };
 
           preStart = ''
-            ln -sf ${ui}/.nuxt /var/lib/baserow/
+            ln -sf ${ui}/web-frontend/.nuxt /var/lib/baserow/
           '';
 
           serviceConfig = defaultServiceConfig // {
             WorkingDirectory = "/var/lib/baserow";
             # https://github.com/nuxt/nuxt/issues/20714
             ExecStart = ''
-              ${ui}/node_modules/.bin/nuxt start
+              ${ui}/web-frontend/node_modules/.bin/nuxt start
             '';
           };
         };
diff --git a/pkgs/servers/baserow/frontend.nix b/pkgs/servers/baserow/frontend.nix
index 40dcf640ac85..d711f2524c38 100644
--- a/pkgs/servers/baserow/frontend.nix
+++ b/pkgs/servers/baserow/frontend.nix
@@ -7,13 +7,17 @@
 , fixup_yarn_lock
 , pkg-config
 , libsass
-, nodejs-16_x
+, nodejs_18
+, breakpointHook
 }:
 
 let
   # For Node.js 16.x: https://gitlab.com/baserow/baserow/-/issues/1714
-  yarn_env = (pkgs.yarn.override { nodejs = nodejs-16_x; });
-  node = nodejs-16_x;
+  yarn_env = (pkgs.yarn.override { nodejs = nodejs_18; });
+  node = nodejs_18;
+  # Fix me for later: computation of `baserow_${modDir}` is very incorrect.
+  mkBaserowFrontendModule = modDir: "${modDir}/web-frontend/modules/baserow_${modDir}/module.js";
+  modules = lib.concatStringsSep "," (map mkBaserowFrontendModule [ "$out/premium" "$out/enterprise" ]);
 in
 stdenv.mkDerivation rec {
   pname = "baserow-front";
@@ -25,7 +29,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-eU//9iO8Eng+CcG6RlDediBHYI5EyHgGkN96Q7ZDnvI=";
   };
 
-  nativeBuildInputs = [ python3 yarn_env fixup_yarn_lock nodejs-16_x pkg-config libsass ];
+  nativeBuildInputs = [ python3 yarn_env prefetch-yarn-deps nodejs_18 pkg-config libsass breakpointHook ];
 
   offlineCache = fetchYarnDeps {
     yarnLock = src + "/web-frontend/yarn.lock";
@@ -55,11 +59,21 @@ stdenv.mkDerivation rec {
 
     NUXT_TELEMETRY_DISABLED=1 yarn build-local
     cd ../
+
     runHook postBuild
   '';
 
   installPhase = ''
-    cp -r web-frontend $out
+    mkdir -p $out
+    cp -r web-frontend $out/web-frontend
+    # Built-in plugins
+    mkdir -p $out/premium
+    cp -r premium/web-frontend $out/premium/web-frontend
+    mkdir -p $out/enterprise
+    cp -r enterprise/web-frontend $out/enterprise/web-frontend
+    # Wrap nuxt with `ADDITIONAL_MODULES`
+    # wrapProgram $out/node_modules/.bin/nuxt \
+    #  --set ADDITIONAL_MODULES "${modules}"
   '';
 
   distPhase = "true";
