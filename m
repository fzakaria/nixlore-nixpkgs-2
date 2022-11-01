From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add option mediaAutoRemove
Date: Tue, 01 Nov 2022 21:53:14 +0000
Message-ID: <199040.rc1010936755@nixpkgs.nixlore.dev>
In-Reply-To: <199040.patch.dd272ce01f67@nixpkgs.nixlore.dev>
References: <199040@nixpkgs.nixlore.dev> <199040.patch.dd272ce01f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199040#discussion_r1010936755
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -575,6 +583,38 @@ in {
> [...]
> +          ${cfg.package}/bin/tootctl media remove --days=30
> +          ${cfg.package}/bin/tootctl preview_cards remove --days=30
> +        '';
> +        User = cfg.user;
> +        Group = cfg.group;
> +        EnvironmentFile = "/var/lib/mastodon/.secrets_env";
> +        PrivateTmp = true;
> +      };

```suggestion
      } // cfgService;
```

Probably?
