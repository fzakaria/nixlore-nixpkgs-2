From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Sat, 29 May 2021 15:45:20 +0000
Message-ID: <124055.rc641953054@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc637744319@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc637744319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r641953054
X-GitHub-Login: Ma27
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

Do you think it's worth the effort? As in: how likely are breaking changes that'll bite us? I'm wondering if it's OK to leave it as-is (we have a VM test that should help us find these issues) and whether we should make these changes in case they become necessary.
