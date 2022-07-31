From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Sun, 31 Jul 2022 12:29:54 +0000
Message-ID: <183717.rc933979607@nixpkgs.nixlore.dev>
In-Reply-To: <183717.rc933963526@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev> <183717.rc933963526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#discussion_r933979607
X-GitHub-Login: NetaliDev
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

That was my idea: if logging is enabled but `msgColumn` and so are not set, the evaluation should fail because the user has to define this values if he wants logging.
