From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Sat, 13 Dec 2025 22:35:52 +0000
Message-ID: <198130.rc2616570388@nixpkgs.nixlore.dev>
In-Reply-To: <198130.patch.a920a83c0bca@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.patch.a920a83c0bca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r2616570388
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -1063,44 +1086,191 @@ in
> [...]
> +
> +              extraConfig = ''
> +                add_header Cache-Control 'public, max-age=2419200, immutable';
> +                add_header Content-Security-Policy "default-src 'none'; form-action 'none'";
> +                add_header X-Content-Type-Options 'nosniff';
> +                ${nginxCommonHeaders}
> +              '';
> +            };

Can we use a regex in the location to collapse all of these into one location block?
