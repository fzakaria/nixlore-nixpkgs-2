From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nginx: update proxyCache option
Date: Fri, 24 Mar 2023 18:59:08 +0000
Message-ID: <222934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222934
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently added the proxyCache option to nginx:
```
      proxyCache = {
        enable = true;
        keysZoneName = "CACHE";
        inactive = "7d";
      };
```
that creates this configuration:
```
  proxy_cache_path /var/cache/nginx levels=1:2 keys_zone=CACHE:10m inactive=7d max_size=1g;
```

It turns out that nginx supports multiple `proxy_cache_path` entries. Example:
```
  proxy_cache_path /var/cache/nginx/all levels=1:2 keys_zone=all:10m inactive=7d max_size=1g;
  proxy_cache_path /var/cache/nginx/mastodon levels=1:2 keys_zone=mastodon:10m inactive=7d max_size=1g;
```

I want to make this variant:
```
      proxyCache = {
        "all" = {
          enable = true;
          keysZoneName = "all";
          inactive = "7d";
        };
        "mastodon" = {
          enable = true;
          keysZoneName = "mastodon";
          inactive = "7d";
        };
      };
```

Draft:
```diff
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 905dd5bef1f..ee7c303d8cd 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -232,13 +232,7 @@ let

       server_tokens ${if cfg.serverTokens then "on" else "off"};

-      ${optionalString cfg.proxyCache.enable ''
-        proxy_cache_path /var/cache/nginx keys_zone=${cfg.proxyCache.keysZoneName}:${cfg.proxyCache.keysZoneSize}
-                                          levels=${cfg.proxyCache.levels}
-                                          use_temp_path=${if cfg.proxyCache.useTempPath then "on" else "off"}
-                                          inactive=${cfg.proxyCache.inactive}
-                                          max_size=${cfg.proxyCache.maxSize};
-      ''}
+      ${mkProxyCache}

       ${cfg.commonHttpConfig}

@@ -418,6 +412,10 @@ let
     }
   '') (sortProperties (mapAttrsToList (k: v: v // { location = k; }) locations)));

+  mkProxyCache = concatStringsSep "\n" ((name: ''
+    proxy_cache_path /var/cache/nginx/${name}
+  '') cfg.proxyCache);
+
   mkBasicAuth = name: zone: optionalString (zone.basicAuthFile != null || zone.basicAuth != {}) (let
     auth_file = if zone.basicAuthFile != null
       then zone.basicAuthFile
@@ -779,7 +777,7 @@ in
       };

       proxyCache = mkOption {
-        type = types.submodule {
+        type = types.attrsOf (types.submodule ({ ... }: {
           options = {
             enable = mkEnableOption (lib.mdDoc "Enable proxy cache");

@@ -839,7 +837,7 @@ in
               description = lib.mdDoc "Set maximum cache size";
             };
           };
-        };
+        }));
         default = {};
         description = lib.mdDoc "Configure proxy cache";
       };

```

Error:
```
error: cannot coerce a set to a string

       at /home/user/nixpkgs/nixos/modules/services/web-servers/nginx/default.nix:416:39:

          415|   mkProxyCache = concatStringsSep "\n" ((name: ''
          416|     proxy_cache_path /var/cache/nginx/${name}
             |                                       ^
          417|   '') cfg.proxyCache);
(use '--show-trace' to show detailed location information)

```

Help is needed.
cc @SuperSandro2000 @RaitoBezarius @ajs124

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222934
