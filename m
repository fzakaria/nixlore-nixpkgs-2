From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/jitsi: Make JWT module interface nicer
Date: Mon, 26 Dec 2022 23:54:34 +0000
Message-ID: <207886.patch.78f18a79319c@nixpkgs.nixlore.dev>
In-Reply-To: <207886@nixpkgs.nixlore.dev>
References: <207886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207886/commits/78f18a79319cd7e16816c5c9ea0b936963a8d5de
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/jitsi-meet.nix  | 107 ++++++++++++++----
 nixos/tests/jitsi-meet.nix                    |  35 +-----
 2 files changed, 86 insertions(+), 56 deletions(-)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index f32bc1cd770b..b98eb09d1a07 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -56,6 +56,35 @@ in
       '';
     };
 
+    jwt = {
+      enable = mkOption {
+        type = bool;
+        default = false;
+        description = lib.mdDoc ''
+          Whether to enable JWT authentication.
+
+          This will automatically set services.prosody.authentication = "token" and generate a JWT secret.
+        '';
+      };
+      appId = mkOption {
+        type = str;
+        default = "jitsi";
+        example = "my-jwt-issuer.example.com";
+        description = lib.mdDoc ''
+          The application ID issuing JWTs.
+        '';
+      };
+      secretFile = mkOption {
+        type = nullOr (either string (either package path));
+        default = null;
+        example = "/run/keys/jitsi";
+        description = lib.mdDoc ''
+          File containing a secret to read for JWT authentication. If provided, must be populated manually.
+          A random alphanumeric string of 64 characters is ideal.
+        '';
+      };
+    };
+
     config = mkOption {
       type = attrs;
       default = { };
@@ -174,6 +203,7 @@ in
   config = mkIf cfg.enable {
     services.prosody = mkIf cfg.prosody.enable {
       enable = mkDefault true;
+      authentication = mkIf cfg.jwt.enable "token";
       xmppComplianceSuite = mkDefault false;
       modules = {
         admin_adhoc = mkDefault false;
@@ -191,9 +221,14 @@ in
           name = "Jitsi Meet MUC";
           roomLocking = false;
           roomDefaultPublicJids = true;
-          extraConfig = ''
-            storage = "memory"
-          '';
+          extraConfig = lib.mkMerge [
+            (mkBefore ''
+              storage = "memory"
+            '')
+            (mkIf cfg.jwt.enable ''
+              modules_enabled = { "token_verification" }
+            '')
+          ];
         }
         {
           domain = "internal.${cfg.hostName}";
@@ -207,27 +242,37 @@ in
       ];
       extraModules = [ "pubsub" "smacks" ];
       extraPluginPaths = [ "${pkgs.jitsi-meet-prosody}/share/prosody-plugins" ];
-      extraConfig = lib.mkMerge [ (mkAfter ''
-        Component "focus.${cfg.hostName}" "client_proxy"
-          target_address = "focus@auth.${cfg.hostName}"
-        '')
+      extraConfig = lib.mkMerge [
         (mkBefore ''
           cross_domain_websocket = true;
           consider_websocket_secure = true;
         '')
+        (mkIf cfg.jwt.enable ''
+          app_id = "${cfg.jwt.appId}"
+          app_secret = os.getenv('JITSI_JWT_SECRET') or ""
+        '')
+        (mkAfter ''
+          Component "focus.${cfg.hostName}" "client_proxy"
+            target_address = "focus@auth.${cfg.hostName}"
+        '')
       ];
       virtualHosts.${cfg.hostName} = {
         enabled = true;
         domain = cfg.hostName;
-        extraConfig = ''
-          authentication = "anonymous"
-          c2s_require_encryption = false
-          admins = { "focus@auth.${cfg.hostName}" }
-          smacks_max_unacked_stanzas = 5
-          smacks_hibernation_time = 60
-          smacks_max_hibernated_sessions = 1
-          smacks_max_old_sessions = 1
-        '';
+        extraConfig = lib.mkMerge [
+          (mkBefore ''
+            authentication = "${if cfg.jwt.enable then "token" else "anonymous"}"
+            c2s_require_encryption = false
+            admins = { "focus@auth.${cfg.hostName}" }
+            smacks_max_unacked_stanzas = 5
+            smacks_hibernation_time = 60
+            smacks_max_hibernated_sessions = 1
+            smacks_max_old_sessions = 1
+          '')
+          (mkIf cfg.jwt.enable ''
+            allow_empty_token = false
+          '')
+        ];
         ssl = {
           cert = "/var/lib/jitsi-meet/jitsi-meet.crt";
           key = "/var/lib/jitsi-meet/jitsi-meet.key";
@@ -283,7 +328,10 @@ in
       };
 
       script = let
-        secrets = [ "jicofo-component-secret" "jicofo-user-secret" "jibri-auth-secret" "jibri-recorder-secret" ] ++ (optional (cfg.videobridge.passwordFile == null) "videobridge-secret");
+        jwtSecretFile = if cfg.jwt.secretFile == null then "jwt-secret" else "${cfg.jwt.secretFile}";
+        secrets = [ "jicofo-component-secret" "jicofo-user-secret" "jibri-auth-secret" "jibri-recorder-secret" ]
+          ++ (optional (cfg.videobridge.passwordFile == null) "videobridge-secret")
+          ++ (optional (cfg.jwt.enable && cfg.jwt.secretFile == null) "jwt-secret");
       in
       ''
         cd /var/lib/jitsi-meet
@@ -297,12 +345,16 @@ in
 
         # for easy access in prosody
         echo "JICOFO_COMPONENT_SECRET=$(cat jicofo-component-secret)" > secrets-env
+        if [ -f "${jwtSecretFile}" ]; then
+          echo "JITSI_JWT_SECRET=$(cat "${jwtSecretFile}")" >> secrets-env
+        fi
+
         chown root:jitsi-meet secrets-env
         chmod 640 secrets-env
       ''
       + optionalString cfg.prosody.enable ''
         # generate self-signed certificates
-        if [ ! -f /var/lib/jitsi-meet.crt ]; then
+        if [ ! -f /var/lib/jitsi-meet/jitsi-meet.crt ]; then
           ${getBin pkgs.openssl}/bin/openssl req \
             -x509 \
             -newkey rsa:4096 \
@@ -410,13 +462,18 @@ in
       userPasswordFile = "/var/lib/jitsi-meet/jicofo-user-secret";
       componentPasswordFile = "/var/lib/jitsi-meet/jicofo-component-secret";
       bridgeMuc = "jvbbrewery@internal.${cfg.hostName}";
-      config = mkMerge [{
-        "org.jitsi.jicofo.ALWAYS_TRUST_MODE_ENABLED" = "true";
-      #} (lib.mkIf cfg.jibri.enable {
-       } (lib.mkIf (config.services.jibri.enable || cfg.jibri.enable) {
-        "org.jitsi.jicofo.jibri.BREWERY" = "JibriBrewery@internal.${cfg.hostName}";
-        "org.jitsi.jicofo.jibri.PENDING_TIMEOUT" = "90";
-      })];
+      config = mkMerge [
+        {
+          "org.jitsi.jicofo.ALWAYS_TRUST_MODE_ENABLED" = "true";
+        }
+        (lib.mkIf (config.services.jibri.enable || cfg.jibri.enable) {
+          "org.jitsi.jicofo.jibri.BREWERY" = "JibriBrewery@internal.${cfg.hostName}";
+          "org.jitsi.jicofo.jibri.PENDING_TIMEOUT" = "90";
+        })
+        (lib.mkIf cfg.jwt.enable {
+          "org.jitsi.jicofo.auth.URL" = "JWT:${cfg.hostName}";
+        })
+      ];
     };
 
     services.jibri = mkIf cfg.jibri.enable {
diff --git a/nixos/tests/jitsi-meet.nix b/nixos/tests/jitsi-meet.nix
index 122d0acfbe28..5bc4ad073fde 100644
--- a/nixos/tests/jitsi-meet.nix
+++ b/nixos/tests/jitsi-meet.nix
@@ -30,37 +30,10 @@ import ./make-test-python.nix ({ pkgs, ... }: {
       services.jitsi-meet = {
         enable = true;
         hostName = "jwtserver";
-      };
-      services.jitsi-videobridge.openFirewall = true;
-      services.jicofo = {
-        config = {
-          authentication = ''
-            type = JWT
-            login-url = "jwtserver"
-          '';
-        };
-      };
-      services.prosody = {
-        enable = true;
-        authentication = "token";
-        extraConfig = ''
-          app_id = "nixos";
-          app_secret = "b+bXFmEL3eIax/vjaHvcoDgQPcat8iF59QU6yq4Sb2niTXGg";
-        '';
-
-        muc = [
-          {
-            domain = "conference.jwtserver";
-            extraConfig = ''
-              modules_enabled = { "token_verification" };
-            '';
-          }
-        ];
-        virtualHosts."jwtserver" = {
-          extraConfig = ''
-            authentication = "token";
-            allow_empty_token = false;
-          '';
+        jwt = {
+          enable = true;
+          appId = "nixos";
+          secretFile = pkgs.writeText "jitsi-test-jwt" "b+bXFmEL3eIax/vjaHvcoDgQPcat8iF59QU6yq4Sb2niTXGg";
         };
       };
 
