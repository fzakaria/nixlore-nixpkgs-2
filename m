From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Tue, 04 Jul 2023 18:34:56 +0000
Message-ID: <198130.rc1252281857@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc1251938491@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc1251938491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r1252281857
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -761,28 +777,174 @@ in {
> [...]
> +          alias = "/var/lib/mastodon/public-system/";
> +          priority = 2290;
> +
> +          extraConfig = ''
> +            add_header Cache-Control 'public, max-age=2419200, immutable';
> +            ${nginxCommonHeaders}
> +          '';
> +        };

There are several different options, and you have to include variables for each one. It seems to me that this just makes it harder to view configuration.
