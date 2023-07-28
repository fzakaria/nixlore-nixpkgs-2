From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: remove unnecessary acme locations to allow double proxied setups
Date: Fri, 28 Jul 2023 17:21:42 +0000
Message-ID: <245737.rc1277817883@nixpkgs.nixlore.dev>
In-Reply-To: <245737.rc1277810889@nixpkgs.nixlore.dev>
References: <245737@nixpkgs.nixlore.dev> <245737.rc1277810889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245737#discussion_r1277817883
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -362,7 +362,9 @@ let
>  
>          redirectListen = filter (x: !x.ssl) defaultListen;
>  
> -        acmeLocation = optionalString (vhost.enableACME || vhost.useACMEHost != null) ''
> +        # The acme-challenge location doesn't need to be added if we are not using any automated
> +        # certificate provisioning and can also be omitted when we use a certificate obtained via a DNS-01 challenge
> +        acmeLocation = optionalString (vhost.enableACME || (vhost.useACMEHost != null && config.security.acme.certs.${vhost.useACMEHost}.dnsProvider == null)) ''

If the dnsProvider is set (i.e. != null), then the certificate will use a DNS challenge and not a HTTP challenge, so there's no need for the nginx well-known/acme-challenge location
