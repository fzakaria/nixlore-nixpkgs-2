From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nginx: update proxyCache option
Date: Sat, 25 Mar 2023 14:04:21 +0000
Message-ID: <222934.c1483833002@nixpkgs.nixlore.dev>
In-Reply-To: <222934@nixpkgs.nixlore.dev>
References: <222934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222934#issuecomment-1483833002
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> @Izorkin Hey, don't hesitate to join the NixOS Dev matrix to get instant messaging feedback on such questions.

Thanks. I don't use matrix. Is this channel on irc?

```diff
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 905dd5bef1f..024ab328bde 100644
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

+  mkProxyCache = concatStringsSep "\n" (mapAttrsToList (name: proxyCache: ''
+    proxy_cache_path /var/cache/nginx/${name} keys_zone=${proxyCache.keysZoneName}:${proxyCache.keysZoneSize} levels=${proxyCache.levels} use_temp_path=${if proxyCache.useTempPath then "on" else "off"} inactive=${proxyCache.inactive} max_size=${proxyCache.maxSize};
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

How can I filter by `enable` option?
```
    proxyCache = {
      "example" = {
        enable = false;
        keysZoneName = "example";
      };
      "test" = {
        enable = true;
        keysZoneName = "test";
      };
    };
```
