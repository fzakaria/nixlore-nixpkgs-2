From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zoneminder, nixos/zoneminder: 1.36.28 -> 1.36.31, fix issues relating to upgrade
Date: Sat, 05 Nov 2022 17:45:21 +0000
Message-ID: <199729.rc1014670582@nixpkgs.nixlore.dev>
In-Reply-To: <199729.patch.86b48684bb02@nixpkgs.nixlore.dev>
References: <199729@nixpkgs.nixlore.dev> <199729.patch.86b48684bb02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199729#discussion_r1014670582
X-GitHub-Login: peat-psuwit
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

This code assumes that the Nix store is at `/nix/store`. Is there a variable or something which I can use to determine the path to Nix store here?
