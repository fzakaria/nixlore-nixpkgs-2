From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Thu, 23 Mar 2023 13:29:06 +0000
Message-ID: <198130.rc1146200103@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc1144069524@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc1144069524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r1146200103
X-GitHub-Login: erictapen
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

Yes, that's what I mean. Why not use the name, upstream uses? It makes comparing the configs easier in the future.
