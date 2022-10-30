From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/peertube: update configuration
Date: Sun, 30 Oct 2022 22:30:38 +0000
Message-ID: <198724.rc1008937329@nixpkgs.nixlore.dev>
In-Reply-To: <198724.rc1008934716@nixpkgs.nixlore.dev>
References: <198724@nixpkgs.nixlore.dev> <198724.rc1008934716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198724#discussion_r1008937329
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -68,6 +68,13 @@ let
> [...]
>    nginxCommonHeaders = ''
> +    ${lib.optionalString cfg.enableWebHttps ''
> +      add_header Strict-Transport-Security    'max-age=63072000; includeSubDomains';
> +    ''}
> +    ${lib.optionalString config.services.nginx.virtualHosts.${cfg.localDomain}.http3 ''
> +      add_header Alt-Svc                      'h3=":443"; ma=86400';
> +    ''}
> +

Fixed!
