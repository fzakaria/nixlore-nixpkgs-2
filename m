From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Thu, 24 Oct 2024 22:59:50 +0000
Message-ID: <198130.rc1815791373@nixpkgs.nixlore.dev>
In-Reply-To: <198130.patch.a920a83c0bca@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.patch.a920a83c0bca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r1815791373
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -175,6 +175,22 @@ let
> [...]
> +  ''
> +    # Upstream does not supported HTTP3 protocol.
> +    + lib.optionalString (config.services.nginx.virtualHosts.${cfg.localDomain}.quic && config.services.nginx.virtualHosts.${cfg.localDomain}.http3) ''
> +    add_header Alt-Svc 'h3=":$server_port"; ma=604800';
> +  '';
> +
> +  nginxProxyHeaders = ''
> +    proxy_set_header Host $host;

I've must have messed up something while testing and didn't really test fully. This line broke my setup because it contained the host of the instance twice seperated by `, `. This is probably because we have a haproxy with proxy procotol infront of it.
