From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginx: acme-related improvements migrated from sources linked in PR description.
Date: Fri, 22 Sep 2023 11:23:28 +0000
Message-ID: <196939.rc1334252392@nixpkgs.nixlore.dev>
In-Reply-To: <196939.patch.3d457386bc18@nixpkgs.nixlore.dev>
References: <196939@nixpkgs.nixlore.dev> <196939.patch.3d457386bc18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196939#discussion_r1334252392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -348,16 +348,25 @@ let
>          # The acme-challenge location doesn't need to be added if we are not using any automated
>          # certificate provisioning and can also be omitted when we use a certificate obtained via a DNS-01 challenge
>          acmeLocation = optionalString (vhost.enableACME || (vhost.useACMEHost != null && config.security.acme.certs.${vhost.useACMEHost}.dnsProvider == null)) ''
> +          # See https://gist.github.com/mingderwang/bdf30ead416c9dc0b29710f864c88517 for source of this block
> +          # Hide /acme-challenge subdirectory and return 404 on all requests.
> +          # It is somewhat more secure than letting Nginx return 403.
> +          # Ending slash is important!

```suggestion
          # Hide /.well-known/acme-challenge directory and return 404 on all requests
```
for nginx rules the slashes are always important.

the linked source is not that great. It links two other sources which both do not contain the part we are looking for.
