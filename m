From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Sun, 02 Apr 2023 20:27:50 +0000
Message-ID: <198130.rc1155370706@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc1144080002@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc1144080002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r1155370706
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -700,28 +714,157 @@ in {
> [...]
> +            ''}
> +
> +            tcp_nodelay on;
> +          '';
>          };
> +
> +        extraConfig = ''
> +          add_header Strict-Transport-Security 'max-age=63072000; includeSubDomains';

Update PR in upstream - https://github.com/mastodon/mastodon/pull/19644
