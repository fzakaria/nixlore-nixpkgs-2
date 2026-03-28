From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Sat, 28 Mar 2026 18:23:35 +0000
Message-ID: <198130.rc3005142066@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc2616570775@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc2616570775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r3005142066
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -248,6 +248,29 @@ let
> [...]
> +      lib.optionalString
> +        (
> +          config.services.nginx.virtualHosts.${cfg.localDomain}.quic
> +          && config.services.nginx.virtualHosts.${cfg.localDomain}.http3
> +        )
> +        ''
> +          add_header Alt-Svc 'h3=":$server_port"; ma=604800';
> +        '';

I can create a separate PR later.
This header is already automatically added to the Peertube server configuration.
