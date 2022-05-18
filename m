From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Support create database locally
Date: Wed, 18 May 2022 09:43:18 +0000
Message-ID: <150858.rc875691486@nixpkgs.nixlore.dev>
In-Reply-To: <150858.patch.9103d41a9ded@nixpkgs.nixlore.dev>
References: <150858@nixpkgs.nixlore.dev> <150858.patch.9103d41a9ded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150858#discussion_r875691486
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -811,6 +834,32 @@ in {
> [...]
> +        # this is a workaround.
> +        # See https://help.nextcloud.com/t/update-to-next-cloud-21-0-2-has-get-an-error/117028/22
> +        settings = {
> +          mysqld = {
> +            innodb_read_only_compressed = 0;
> +          };
> +        };
> +        initialScript = pkgs.writeText "mysql-init" ''

Hmm why did we even add this? It's inconsistent to the `ensure*` thing and only runs on the *very first* install of `mysql`.
