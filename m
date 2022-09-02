From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Fri, 02 Sep 2022 13:06:09 +0000
Message-ID: <119132.rc961659887@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc961133205@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc961133205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r961659887
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
> @@ -0,0 +1,438 @@
> [...]
> +          '';
> +          locations."/" = {
> +            inherit proxyPass;
> +          };
> +          locations."~ ^/(js|css)" = {
> +            root = "${package}/lib/mobilizon-${package.version}/priv/static";
> +            extraConfig = ''
> +              etag off;

I copied that from [upstreams Nginx config](https://framagit.org/framasoft/mobilizon/-/blob/main/support/nginx/mobilizon-release.conf#L83). Maybe @tcitworld has an idea why?
