From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Sun, 31 Jul 2022 10:26:36 +0000
Message-ID: <183717.rc933963526@nixpkgs.nixlore.dev>
In-Reply-To: <183717.patch.f23a1e6a54bb@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev> <183717.patch.f23a1e6a54bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#discussion_r933963526
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/mysql.nix b/nixos/modules/config/mysql.nix
> @@ -0,0 +1,471 @@
> [...]
> +      '' + optionalString (cfg.pam.statusColumn != null) ''
> +        users.status_column=${cfg.pam.statusColumn}
> +      '' + optionalString (cfg.pam.updateTable != null) ''
> +        users.update_table=${cfg.pam.updateTable}
> +      '' + optionalString cfg.pam.logging.enable ''
> +        log.enabled=true
> +        log.table=${cfg.pam.logging.table}
> +        log.message_column=${cfg.pam.logging.msgColumn}

I think this won't evaluate by default with logging enabled because then `msgColumn` and friends are `null`.

It should be OK to leave no default (or a sensible one), this shouldn't cause any problems because this is only evaluated if `logging.enable` is `true` and then we actually want "option is used but not defined"-errors.
