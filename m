From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peertube: 4.2.1 -> 4.2.2
Date: Tue, 09 Aug 2022 13:38:07 +0000
Message-ID: <184003.rc941352331@nixpkgs.nixlore.dev>
In-Reply-To: <184003.patch.0b98d77ff50b@nixpkgs.nixlore.dev>
References: <184003@nixpkgs.nixlore.dev> <184003.patch.0b98d77ff50b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184003#discussion_r941352331
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -411,7 +411,9 @@ in {
>          EOF
>          ln -sf ${cfg.package}/config/default.yaml /var/lib/peertube/config/default.yaml
>          ln -sf ${configFile} /var/lib/peertube/config/production.json
> -        npm start
> +        # Fails start when unable to write cache directory https://github.com/npm/cli/issues/4996
> +        npm cache clean --cache /var/cache/peertube/.npm --force
> +        npm start --cache /var/cache/peertube/.npm

would you mind checking whether setting `npm_config_cache` works? 
```diff
diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
index 2fb05209c5c8..e0092a679be4 100644
--- a/nixos/modules/services/web-apps/peertube.nix
+++ b/nixos/modules/services/web-apps/peertube.nix
@@ -13,6 +13,7 @@ let
     NODE_EXTRA_CA_CERTS = "/etc/ssl/certs/ca-certificates.crt";
     NPM_CONFIG_PREFIX = cfg.package;
     HOME = cfg.package;
+    npm_config_cache = "/var/cache/peertube/.npm";
   };
 
   systemCallsList = [ "@cpu-emulation" "@debug" "@keyring" "@ipc" "@memlock" "@mount" "@obsolete" "@privileged" "@setuid" ];
```
