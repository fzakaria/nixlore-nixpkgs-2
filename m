From: "jqqqqqqqqqq" <jqqqqqqqqqq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add default listen port options
Date: Tue, 15 Nov 2022 01:49:21 +0000
Message-ID: <198529.rc1022235231@nixpkgs.nixlore.dev>
In-Reply-To: <198529.rc1020813538@nixpkgs.nixlore.dev>
References: <198529@nixpkgs.nixlore.dev> <198529.rc1020813538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198529#discussion_r1022235231
X-GitHub-Login: jqqqqqqqqqq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -449,6 +449,24 @@ in
> [...]
> +          If vhosts do not specify listen.port, use these ports for HTTP by default.
> +        '';
> +      };
> +
> +      defaultSSLListenPort = mkOption {
> +        type = types.port;
> +        default = 443;
> +        example = 443;

> How does this interact with other modules like acme?

I checked acme config and it doesn't rely on default listen ports. Probably it will break with webroot setup because some challanges require 80/443/8443. In that case use has to make sure the website is reachable with these ports.

This PR aims to provide a lazy way to setup nginx behind some local load balancer by listening on arbitrary ports. If such load balancer exists, then acme should work fine.
