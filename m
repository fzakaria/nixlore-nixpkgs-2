From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Add support for PostgreSQL in database.createLocally
Date: Fri, 07 Apr 2023 19:29:51 +0000
Message-ID: <225196.rc1160917249@nixpkgs.nixlore.dev>
In-Reply-To: <225196.patch.ae95a74c3957@nixpkgs.nixlore.dev>
References: <225196@nixpkgs.nixlore.dev> <225196.patch.ae95a74c3957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225196#discussion_r1160917249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1003,22 +997,30 @@ in {
> [...]
> +        # FIXME(@Ma27) Nextcloud isn't compatible with mariadb 10.6,
> +        # this is a workaround.
> +        # See https://help.nextcloud.com/t/update-to-next-cloud-21-0-2-has-get-an-error/117028/22
> +        settings = mkIf (versionOlder cfg.package.version "24") {
> +          mysqld = {
> +            innodb_read_only_compressed = 0;
> +          };
> +        };

This got removed in 6a0b0a5de9b563254ae886d9e1709acd43e612b5 already. I think you did a mistake when resolving the merge conflict from nixos-22.11
