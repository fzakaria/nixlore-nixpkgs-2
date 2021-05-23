From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Sun, 23 May 2021 00:26:45 +0000
Message-ID: <124055.rc637466766@nixpkgs.nixlore.dev>
In-Reply-To: <124055.patch.885512d693d4@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.patch.885512d693d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r637466766
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -0,0 +1,270 @@
> [...]
> +      {
> +        plausible = {
> +          inherit (pkgs.plausible.meta) description;
> +          documentation = [ "https://plausible.io/docs/self-hosting" ];
> +          wantedBy = [ "multi-user.target" ]
> +            ++ optional cfg.database.clickhouse.setup "clickhouse.service"
> +            ++ optional cfg.database.postgres.setup "postgresql.service";
> +          after = optional cfg.database.postgres.setup "plausible-postgres.service";

What about the clickhouse service here, the service will start properly even if the clickhouse service is not available? Just asking.
