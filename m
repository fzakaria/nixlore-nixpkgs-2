From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Sat, 26 Nov 2022 04:50:50 +0000
Message-ID: <198130.rc1032738178@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc1022627093@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc1022627093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r1032738178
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

I think this will make it harder to read nginx configuration.
I used a similar variant in PeerTube service:
https://github.com/NixOS/nixpkgs/blob/2afac7a20c199d8cbd2645597c02beb5edfa7614/nixos/modules/services/web-apps/peertube.nix#L467-L744
