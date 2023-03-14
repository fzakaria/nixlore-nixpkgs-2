From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zoneminder, nixos/zoneminder: 1.36.28 -> 1.36.31, fix issues relating to upgrade
Date: Tue, 14 Mar 2023 00:05:01 +0000
Message-ID: <199729.rc1134735459@nixpkgs.nixlore.dev>
In-Reply-To: <199729.rc1014670582@nixpkgs.nixlore.dev>
References: <199729@nixpkgs.nixlore.dev> <199729.rc1014670582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199729#discussion_r1134735459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/zoneminder.nix b/nixos/modules/services/misc/zoneminder.nix
> @@ -326,6 +327,15 @@ in {
> [...]
> +
> +          # Update ZM's Nix store path in the configuration table. Do nothing if the config doesn't
> +          # contain ZM's Nix store path.
> +          ${config.services.mysql.package}/bin/mysql -u zoneminder zm << EOF
> +            UPDATE Config
> +              SET Value = REGEXP_REPLACE(Value, "^/nix/store/[^-/]+-zoneminder-[^/]+", "${pkgs.zoneminder}")
> +              WHERE Name = "ZM_FONT_FILE_LOCATION";
> +          EOF

If that is changed, you need to recompile everything and it is hardcoded in a lot of places.
