From: "Hedtke, Moritz" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Move to settings option
Date: Mon, 12 Apr 2021 20:34:48 +0000
Message-ID: <119262.patch.cfc58be8efbb@nixpkgs.nixlore.dev>
In-Reply-To: <119262@nixpkgs.nixlore.dev>
References: <119262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119262/commits/cfc58be8efbb8f6c8c7437ee44a0fc2fe8ee5692
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/peertube.nix | 94 +++++++++-----------
 1 file changed, 44 insertions(+), 50 deletions(-)

diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
index 92eaa9dd9df1..3ad43623df30 100644
--- a/nixos/modules/services/web-apps/peertube.nix
+++ b/nixos/modules/services/web-apps/peertube.nix
@@ -2,44 +2,7 @@
 
 let
   cfg = config.services.peertube;
-
-  configFile = pkgs.writeText  "production.yaml" ''
-    listen:
-      port: ${toString cfg.listenHttp}
-
-    webserver:
-      https: ${toString (if cfg.enableWebHttps then "true" else "false")}
-      hostname: '${cfg.localDomain}'
-      port: ${toString cfg.listenWeb}
-
-    database:
-      hostname: '${cfg.database.host}'
-      port: ${toString cfg.database.port}
-      name: '${cfg.database.name}'
-      username: '${cfg.database.user}'
-
-    redis:
-      hostname: ${toString cfg.redis.host}
-      port: ${toString cfg.redis.port}
-      ${lib.optionalString cfg.redis.enableUnixSocket "socket: '/run/redis/redis.sock'"}
-
-    storage:
-      tmp: '/var/lib/peertube/storage/tmp/'
-      avatars: '/var/lib/peertube/storage/avatars/'
-      videos: '/var/lib/peertube/storage/videos/'
-      streaming_playlists: '/var/lib/peertube/storage/streaming-playlists/'
-      redundancy: '/var/lib/peertube/storage/redundancy/'
-      logs: '/var/lib/peertube/storage/logs/'
-      previews: '/var/lib/peertube/storage/previews/'
-      thumbnails: '/var/lib/peertube/storage/thumbnails/'
-      torrents: '/var/lib/peertube/storage/torrents/'
-      captions: '/var/lib/peertube/storage/captions/'
-      cache: '/var/lib/peertube/storage/cache/'
-      plugins: '/var/lib/peertube/storage/plugins/'
-      client_overrides: '/var/lib/peertube/storage/client-overrides/'
-
-    ${cfg.extraConfig}
-  '';
+  settingsFormat = pkgs.formats.yaml {};
 
   cfgService = {
     # Access write directories
@@ -109,18 +72,12 @@ in {
       description = "Enable or disable HTTPS protocol";
     };
 
-    extraConfig = lib.mkOption {
-      type = lib.types.lines;
-      default = "";
-      example = ''
-        listen:
-          hostname: '0.0.0.0'
-        trust_proxy:
-          - '192.168.10.21'
-        log:
-          level: 'debug'
+    settings = lib.mkOption {
+      type = settingsFormat.type;
+      default = {};
+      description = ''
+        <link xlink:href="https://example.com/docs/foo">Configuration for peertube</link>
       '';
-      description = "Extra config options for peertube";
     };
 
     serviceEnvironmentFile = lib.mkOption {
@@ -257,6 +214,43 @@ in {
       }
     ];
 
+    services.peertube.settings = {
+      listen = {
+        port = cfg.listenHttp;
+      };
+      webserver = {
+        https = cfg.enableWebHttps;
+        hostname = cfg.hostname;
+        port = cfg.listenWeb;
+      };
+      redis = {
+        hostname = cfg.redis.host;
+        port = cfg.redis.port;
+        socket = if cfg.redis.enableUnixSocket then "/run/redis/redis.sock" else null;
+      };
+      database = {
+        hostname = cfg.database.host;
+        port = cfg.database.port;
+        name = cfg.database.name;
+        username = cfg.database.user;
+      };
+      storage = {
+        tmp = "/var/lib/peertube/storage/tmp/";
+        avatars = "/var/lib/peertube/storage/avatars/";
+        videos = "/var/lib/peertube/storage/videos/";
+        streaming_playlists = "/var/lib/peertube/storage/streaming-playlists/";
+        redundancy = "/var/lib/peertube/storage/redundancy/";
+        logs = "/var/lib/peertube/storage/logs/";
+        previews = "/var/lib/peertube/storage/previews/";
+        thumbnails = "/var/lib/peertube/storage/thumbnails/";
+        torrents = "/var/lib/peertube/storage/torrents/";
+        captions = "/var/lib/peertube/storage/captions/";
+        cache = "/var/lib/peertube/storage/cache/";
+        plugins = "/var/lib/peertube/storage/plugins/";
+        client_overrides = "/var/lib/peertube/storage/client-overrides/";
+      };
+    };
+
     systemd.tmpfiles.rules = [
       "d '/var/lib/peertube/config' 0700 ${cfg.user} ${cfg.group} - -"
       "z '/var/lib/peertube/config' 0700 ${cfg.user} ${cfg.group} - -"
@@ -323,7 +317,7 @@ in {
           ''}
           EOF
           ln -sf ${cfg.package}/config/default.yaml /var/lib/peertube/config/default.yaml
-          ln -sf ${configFile} /var/lib/peertube/config/production.yaml
+          ln -sf ${settingsFormat.generate "production.yaml" cfg.settings} /var/lib/peertube/config/production.yaml
         '';
         in "${preStartScript}";
         ExecStart = let startScript = pkgs.writeScript "peertube-start.sh" ''
