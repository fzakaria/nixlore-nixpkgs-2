From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Mon, 31 Oct 2022 11:03:57 +0000
Message-ID: <198130.rc1009289450@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc1008954366@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc1008954366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r1009289450
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -588,26 +588,184 @@ in {
> [...]
> +            proxy_redirect off;
> +
> +            tcp_nodelay on;
> +          '';
> +        };
> +
> +        locations."@proxy" = {
> +          proxyPass = (if cfg.enableUnixSocket then "http://unix:/run/mastodon-web/web.socket" else "http://127.0.0.1:${toString(cfg.webPort)}");

Fixed!
