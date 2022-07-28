From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: add defaultPort and defaultSSLPort options
Date: Thu, 28 Jul 2022 21:59:55 +0000
Message-ID: <183492.rc932712882@nixpkgs.nixlore.dev>
In-Reply-To: <183492.rc932704687@nixpkgs.nixlore.dev>
References: <183492@nixpkgs.nixlore.dev> <183492.rc932704687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183492#discussion_r932712882
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -446,6 +446,24 @@ in
>          ";
>        };
>  
> +      defaultSSLPort = mkOption {
> +        type = types.port;
> +        default = 443;
> +        example = literalExpression ''443'';

using `literalExpression` isn't necessary here anyway, numeric literals can just be written as is.
