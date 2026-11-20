From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Fri, 20 Nov 2026 09:32:08 +0000
Message-ID: <198130.rc4640770490@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc2616571126@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc2616571126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r4640770490
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -1063,44 +1086,191 @@ in
> [...]
> +                    && config.services.nginx.virtualHosts.${cfg.localDomain}.http3
> +                  )
> +                  ''
> +                    add_header Alt-Svc 'h3=":$server_port"; ma=604800';
> +                  ''
> +                }
> +
> +                tcp_nodelay on;

In upstream mastodon this header is used.
