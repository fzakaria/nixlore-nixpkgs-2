From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Sat, 26 Oct 2024 12:15:51 +0000
Message-ID: <198130.rc1817841221@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc1815791373@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc1815791373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r1817841221
X-GitHub-Login: Izorkin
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

Can you publish the resulting nginx configuration? As I was told by Angie/nginx tech support, this situation can occur if the 'proxy_set_header Host $host;' parameter is used 2 times.
