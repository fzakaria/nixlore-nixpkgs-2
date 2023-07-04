From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Tue, 04 Jul 2023 18:32:07 +0000
Message-ID: <198130.rc1252280835@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc1032070962@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc1032070962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r1252280835
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -100,6 +100,20 @@ let
> [...]
>  
> +  nginxCommonHeaders = ''
> +    add_header Strict-Transport-Security 'max-age=63072000; includeSubDomains';
> +  '' + lib.optionalString config.services.nginx.virtualHosts.${cfg.localDomain}.http3 ''
> +    add_header Alt-Svc 'h3=":443"; ma=86400';
> +  '';
> +
> +  nginxProxyHeaders = ''

I'm not sure that changing the `proxy_set_header` settings won't break anything.
