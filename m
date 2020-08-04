From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: fix several issues
Date: Tue, 04 Aug 2020 17:53:31 +0000
Message-ID: <94454.rc465227380@nixpkgs.nixlore.dev>
In-Reply-To: <94454.patch.f42f8a6d3c59@nixpkgs.nixlore.dev>
References: <94454@nixpkgs.nixlore.dev> <94454.patch.f42f8a6d3c59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94454#discussion_r465227380
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -57,7 +57,10 @@ in
>          type = types.path;
>          example = "/var/lib/postgresql/11";
>          description = ''
> -          Data directory for PostgreSQL.
> +          The data directory for PostgreSQL. If left as the default value
> +          this directory will automatically be created before the PostgreSQL server starts, otherwise
> +          the sysadmin is responsible for ensuring the directory exists with appropriate ownership
> +          and permissions.

Maybe explain what the default is (e.g. with `defaultText`)? The option doesn't have an option-default, so folks reading the manual will be instructed to use the default, but have to check the source to find out what it actually is.
