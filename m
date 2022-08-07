From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/patroni: init
Date: Sun, 07 Aug 2022 13:43:26 +0000
Message-ID: <185039.rc939670337@nixpkgs.nixlore.dev>
In-Reply-To: <185039.patch.c13d9d0f2387@nixpkgs.nixlore.dev>
References: <185039@nixpkgs.nixlore.dev> <185039.patch.c13d9d0f2387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185039#discussion_r939670337
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/patroni/default.nix b/nixos/modules/services/cluster/patroni/default.nix
> @@ -0,0 +1,277 @@
> [...]
> +      type = types.listOf types.path;
> +      default = [ ];
> +      example = literalExpression "with pkgs.postgresql_11.pkgs; [ postgis pg_repack ]";
> +      description = mdDoc ''
> +        List of PostgreSQL plugins. PostgreSQL version for each plugin should
> +        match version for `services.postgresql.package` value.
> +      '';
> +    };

why not have only `postgresqlPackage` with an example how to add plugins? if we can ensure that versions are not mixed we probably should.
