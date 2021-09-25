From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Sat, 25 Sep 2021 02:00:10 +0000
Message-ID: <139174.rc715974326@nixpkgs.nixlore.dev>
In-Reply-To: <139174.rc715955329@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev> <139174.rc715955329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#discussion_r715974326
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -0,0 +1,142 @@
> [...]
> +      rate_limit.image_per_second = mkDefault 3600;
> +    };
> +
> +    # TODO: Check if this can't be put under /var/lib
> +    environment.etc."lemmy.json".source =
> +      settingsFormat.generate "config.hjson" cfg.settings;
> +
> +    services.postgresql.enable = true;

It only works with postgres, but as you correctly pointed out, the database could be on another server.
I'm guessing that here we need to have perhaps two more options.
- `useLocalPostgres` to confirm that the user wants to use the local postgres
- `initialisePostgres` to confirm that the user wants to initialize the database with the given script and not do it himself.
