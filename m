From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Mon, 24 May 2021 07:26:56 +0000
Message-ID: <124055.rc637744319@nixpkgs.nixlore.dev>
In-Reply-To: <124055.patch.885512d693d4@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.patch.885512d693d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r637744319
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -0,0 +1,270 @@
> [...]
> +    ];
> +
> +    services.postgresql = mkIf cfg.database.postgres.setup {
> +      enable = true;
> +    };
> +
> +    services.clickhouse = mkIf cfg.database.clickhouse.setup {
> +      enable = true;

I was checking and the nixpkgs version of clickhouse is 6 months old.
I remember on the plausible project, there was a discussion about pinning the clickhouse version in the docker thing. We should probably just make sure that the clickhouse db is a new enough version at least.
