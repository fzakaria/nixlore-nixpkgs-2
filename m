From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: add nginx option
Date: Wed, 22 Nov 2023 22:58:07 +0000
Message-ID: <255776.rc1402782087@nixpkgs.nixlore.dev>
In-Reply-To: <255776.patch.55b237325cfc@nixpkgs.nixlore.dev>
References: <255776@nixpkgs.nixlore.dev> <255776.patch.55b237325cfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255776#discussion_r1402782087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -209,8 +220,14 @@ in
> [...]
> +          else if cfg.webserver == "nginx" then
> +            let
> +              hasSSL = host: host.forceSSL || host.addSSL;
> +            in
> +            "${if hasSSL config.services.nginx.virtualHosts.${cfg.nginx.hostName} then "https" else "http"}://${cfg.nginx.hostName}"
>            else
>              "http://localhost";
>          defaultText = literalExpression ''

You forgot to update the defaulText here
