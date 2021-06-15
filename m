From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Tue, 15 Jun 2021 00:46:35 +0000
Message-ID: <126531.rc651368357@nixpkgs.nixlore.dev>
In-Reply-To: <126531.patch.08ea63831aba@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.patch.08ea63831aba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r651368357
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
> @@ -0,0 +1,235 @@
> [...]
> +      ];
> +    };
> +
> +    services.mysql = optionalAttrs (useMysql && cfg.config.database.createDatabase) {
> +      enable = mkDefault true;
> +      package = mkDefault pkgs.mariadb;
> +
> +      ensureDatabases = [ cfg.config.database.database ];

I have mixed (mostly negative) feelings about the `ensureDatabases` options.

After reading [this](https://vikunja.io/docs/utf-8-settings/) I suggest you consider if setting `createLocally` will land your sysadmins in an [uncomfortable spot](https://github.com/NixOS/nixpkgs/pull/87712) where they have to convert database character sets and collations (read the release notes section of the linked PR :disappointed:). If you test out that database character sets and collations are being properly provisioned feel free to continue with the understanding that `ensure*` options can promote a `configuration.nix` which does not match the deployed system.
