From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Tue, 15 Nov 2022 13:16:24 +0000
Message-ID: <198130.rc1022774621@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc1022627093@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc1022627093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r1022774621
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -587,27 +601,166 @@ in {
> [...]
> +          priority = 2210;
> +
> +          extraConfig = ''
> +            add_header Cache-Control 'public, max-age=2419200, must-revalidate';
> +            ${nginxCommonHeaders}
> +          '';
> +        };
> +

Duplicate lines have already been moved to the `nginxCommonHeaders` variable.
