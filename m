From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Thu, 23 Mar 2023 14:11:03 +0000
Message-ID: <198130.rc1146261743@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc1144069524@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc1144069524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r1146261743
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -700,28 +714,157 @@ in {
>  
>      services.nginx = lib.mkIf cfg.configureNginx {
>        enable = true;
> -      recommendedProxySettings = true; # required for redirections to work
> +
> +      commonHttpConfig = ''
> +        proxy_cache_path /var/cache/nginx levels=1:2 keys_zone=all_cache:10m inactive=7d max_size=1g;

The name of the zone has no effect on the operation of the cache, it can be anything.

I recently added the proxyCache option to nginx:
```
      proxyCache = {
        enable = true;
        keysZoneName = "all_cache";
        inactive = "7d";
      };
```
I can change it to `keysZoneName = "CACHE";`


But nginx allows you to set several proxy_cache_path parameters:
```
  proxy_cache_path /var/cache/nginx/all levels=1:2 keys_zone=all:10m inactive=7d max_size=1g;
  proxy_cache_path /var/cache/nginx/mastodon levels=1:2 keys_zone=mastodon:10m inactive=7d max_size=1g;
```

I want to redo the `nginx.proxyCache` option and make the configuration look like this:
```
      proxyCache = {
        "mastodon" = {
          enable = true;
          keysZoneName = "mastodon";
          inactive = "7d";
        };
      };
```

In the process, I encountered errors that I don't know how to correct.
