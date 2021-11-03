From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] odoo: init at 15.0.20211029
Date: Wed, 03 Nov 2021 11:33:35 +0000
Message-ID: <144172.rc741850219@nixpkgs.nixlore.dev>
In-Reply-To: <144172.rc741837795@nixpkgs.nixlore.dev>
References: <144172@nixpkgs.nixlore.dev> <144172.rc741837795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144172#discussion_r741850219
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/finance/odoo.nix b/nixos/modules/services/finance/odoo.nix
> @@ -0,0 +1,122 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" "postgresql.service" ];
> +
> +      # pg_dump
> +      path = [ config.services.postgresql.package ];
> +
> +      requires = [ "postgresql.service" ];
> +      script = "HOME=$STATE_DIRECTORY ${cfg.package}/bin/odoo ${optionalString (cfg.addons != []) "--addons-path=${concatMapStringsSep "," escapeShellArg cfg.addons}"} -c ${cfgFile}";

No :disappointed: In this case you know what it is, though.
