From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Fri, 20 Nov 2026 09:32:02 +0000
Message-ID: <198130.rc4640769417@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc2616571017@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc2616571017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r4640769417
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -1063,44 +1086,191 @@ in
> [...]
> +                  (
> +                    config.services.nginx.virtualHosts.${cfg.localDomain}.quic
> +                    && config.services.nginx.virtualHosts.${cfg.localDomain}.http3
> +                  )
> +                  ''
> +                    add_header Alt-Svc 'h3=":$server_port"; ma=604800';
> +                  ''
> +                }

This change won't break anything, and it's only activated if the HTTP 3 protocol is enabled on the host. I consider this a safe setting.
