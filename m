From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Tue, 21 Mar 2023 23:12:43 +0000
Message-ID: <198130.rc1144076817@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc1008954325@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc1008954325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r1144076817
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -588,26 +588,184 @@ in {
> [...]
>            proxyWebsockets = true;
> +          priority = 2300;
> +
> +          extraConfig = ''
> +            proxy_set_header Proxy "";
> +
> +            proxy_buffering off;
> +            proxy_redirect off;

To me this looks fine, as in it replicates what upstream does? That is the only thing I understand about this tbh, wether it replicates the behaviour recommended by upstream.
