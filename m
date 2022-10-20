From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Tweak nginx config for Let's Encrypt ACME challenges
Date: Thu, 20 Oct 2022 13:27:53 +0000
Message-ID: <195745.c1285539927@nixpkgs.nixlore.dev>
In-Reply-To: <195745@nixpkgs.nixlore.dev>
References: <195745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195745#issuecomment-1285539927
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Example:
> 
> ```diff
> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> index aa782b4267e..c1aa4850582 100644
> --- a/nixos/modules/services/web-servers/nginx/default.nix
> +++ b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -275,13 +275,18 @@ let
>          redirectListen = filter (x: !x.ssl) defaultListen;
> 
>          acmeLocation = optionalString (vhost.enableACME || vhost.useACMEHost != null) ''
> -          location /.well-known/acme-challenge {
> +          location = /.well-known/acme-challenge/ {
> +            return 404;
> +          };
> +          location ^~ /.well-known/acme-challenge/ {
> +            default_type "text/plain";
> +            auth_basic off;
>              ${optionalString (vhost.acmeFallbackHost != null) "try_files $uri @acme-fallback;"}
>              ${optionalString (vhost.acmeRoot != null) "root ${vhost.acmeRoot};"}
> -            auth_basic off;
>            }
>            ${optionalString (vhost.acmeFallbackHost != null) ''
>              location @acme-fallback {
> +              default_type "text/plain";
>                auth_basic off;
>                proxy_pass http://${vhost.acmeFallbackHost};
>              }
> ```

I'd rather have the additional changes/optimizations (which may well be reasonable, but are semantic changes) in their own commit.  That way, if there's some unforeseen problem with them, they can easily be reverted without losing the location match bugfix in the process.  I don't mind to make the followup PR as well if desired, so it doesn't seem like i'm just trying to punt (small) work onto someone else.
