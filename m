From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: adding advanced logs configuration
Date: Tue, 04 Apr 2023 16:48:27 +0000
Message-ID: <224654.c1496293926@nixpkgs.nixlore.dev>
In-Reply-To: <224654@nixpkgs.nixlore.dev>
References: <224654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224654#issuecomment-1496293926
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you fix the typo in the commit message

Fixed.

Theoretically, could add logging to the http, server and location sections. I just don't know how to

Trying to add the `logFormats` parameter:
```diff
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index f2cf7a28b11..acfff3bde37 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -102,6 +102,11 @@ let
     proxy_set_header        X-Forwarded-Server $host;
   '';

+  logFormatsConfig = concatStringsSep "\n" (mapAttrsToList (name: logFormats: ''
+    log_format ${name} ${logFormats.escape}
+      ${logFormats.format};
+  '') cfg.logFormats);
+
   upstreamConfig = toString (flip mapAttrsToList cfg.upstreams (name: upstream: ''
     upstream ${name} {
       ${toString (flip mapAttrsToList upstream.servers (name: server: ''
@@ -241,6 +246,8 @@ let

       server_tokens ${if cfg.serverTokens then "on" else "off"};

+      ${logFormatsConfig}
+
       ${optionalString cfg.proxyCache.enable ''
         proxy_cache_path /var/cache/nginx keys_zone=${cfg.proxyCache.keysZoneName}:${cfg.proxyCache.keysZoneSize}
                                           levels=${cfg.proxyCache.levels}
@@ -808,6 +815,35 @@ in
           '';
       };

+      logFormats = mkOption {
+        type = types.attrsOf (types.submodule ({ ... }: {
+          options = {
+            enable = mkEnableOption (lib.mdDoc "configure custom log format");
+
+            escape = mkOption {
+              type = types.enum [ "default" "json" "none" ];
+              default = "default";
+              example = "json";
+              description = lib.mdDoc ''
+                Allows setting `json` or `default` characters escaping in
+                variables, by default, default escaping is used. The `none`
+                value disables escaping.
+              '';
+            };
+
+            format = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              description = lib.mdDoc ''
+                Specifies log format.
+              '';
+            };
+          };
+        }));
+        default = {};
+        description = lib.mdDoc "Configure custom log format";
+      };
+
       proxyCache = mkOption {
         type = types.submodule {
           options = {
```

```
    logFormats = {
      "test" = {
        enable = true;
        escape = "json";
        format = ''
          $remote_addr - $remote_user [$time_local]
        '';
      };
      "test2" = {
        enable = true;
        escape = "none";
        format = ''
          '$remote_addr - $remote_user [$time_local] '
          '"$request" $status $bytes_sent '
          '"$http_referer" "$http_user_agent" "$gzip_ratio"'
        '';
      };
    };
```
Only the formatting is messy:
```
  server_tokens off;
  log_format test json
  $remote_addr - $remote_user [$time_local]
  ;
  log_format test2 none
  '$remote_addr - $remote_user [$time_local] '
  '"$request" $status $bytes_sent '
  '"$http_referer" "$http_user_agent" "$gzip_ratio"'
  ;
  server {
```

Is there any way to change formatting?
