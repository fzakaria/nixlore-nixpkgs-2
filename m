From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Support create database locally
Date: Sat, 16 Apr 2022 15:49:11 +0000
Message-ID: <150858.rc851644026@nixpkgs.nixlore.dev>
In-Reply-To: <150858.rc851642719@nixpkgs.nixlore.dev>
References: <150858@nixpkgs.nixlore.dev> <150858.rc851642719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150858#discussion_r851644026
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -811,6 +835,24 @@ in {
> [...]
> +          ensurePermissions = { "${cfg.config.dbname}.*" = "ALL PRIVILEGES"; };
> +        }];
> +        # FIXME(@Ma27) Nextcloud isn't compatible with mariadb 10.6,
> +        # this is a workaround.
> +        # See https://help.nextcloud.com/t/update-to-next-cloud-21-0-2-has-get-an-error/117028/22
> +        settings = {
> +          mysqld = {
> +            innodb_read_only_compressed = 0;

You *could* mention in the `description` of `createLocally` that we modify the database configuration as required. Additionally we can check the type and version of `config.services.mysql.package` so we only apply this setting if needed.
