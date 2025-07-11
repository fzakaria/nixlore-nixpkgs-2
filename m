From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Fri, 11 Jul 2025 06:10:15 +0000
Message-ID: <198130.rc2199712085@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc2195653295@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc2195653295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r2199712085
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -1063,44 +1086,191 @@ in
> [...]
> +                add_header Cache-Control 'public, max-age=2419200, immutable';
> +                add_header Content-Security-Policy "default-src 'none'; form-action 'none'";
> +                add_header X-Content-Type-Options 'nosniff';
> +                ${nginxCommonHeaders}
> +              '';
> +            };
> +
> +            locations."^~ /api/v1/streaming/" = {

It is always recommended to put a slash in `location`. The documentation also provides examples with slashes.
https://docs.nginx.com/nginx/admin-guide/web-server/reverse-proxy/
https://nginx.org/en/docs/http/ngx_http_proxy_module.html#proxy_pass

In the mastodon configuration, the slash was removed for compatibility with one of the clients.
