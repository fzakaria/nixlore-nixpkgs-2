From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginx: acme-related improvements migrated from sources linked in PR description.
Date: Fri, 21 Oct 2022 22:07:54 +0000
Message-ID: <196939.rc1002215626@nixpkgs.nixlore.dev>
In-Reply-To: <196939.patch.3d457386bc18@nixpkgs.nixlore.dev>
References: <196939@nixpkgs.nixlore.dev> <196939.patch.3d457386bc18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196939#discussion_r1002215626
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -275,13 +275,23 @@ let
> [...]
>  
>          acmeLocation = optionalString (vhost.enableACME || vhost.useACMEHost != null) ''
> -          location /.well-known/acme-challenge {
> +          # Hide /acme-challenge subdirectory and return 404 on all requests.
> +          # It is somewhat more secure than letting Nginx return 403.
> +          location = /.well-known/acme-challenge/ {
> +            return 404;
> +          };

Needed remove `;` character.
