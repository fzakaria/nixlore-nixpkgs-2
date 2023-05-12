From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ferretdb: init
Date: Fri, 12 May 2023 11:55:17 +0000
Message-ID: <231138.rc1192269759@nixpkgs.nixlore.dev>
In-Reply-To: <231138.patch.f6ba822952b8@nixpkgs.nixlore.dev>
References: <231138@nixpkgs.nixlore.dev> <231138.patch.f6ba822952b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231138#discussion_r1192269759
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/ferretdb.nix b/nixos/modules/services/databases/ferretdb.nix
> @@ -0,0 +1,97 @@
> [...]
> +        description = lib.mdDoc "Group under which FerretDB runs.";
> +      };
> +
> +      settings = lib.mkOption {
> +        type =
> +          lib.types.submodule { freeformType = with lib.types; attrsOf str; };
> +        default = {
> +          FERRETDB_POSTGRESQL_URL = "postgres://localhost/ferretdb?host=/run/postgresql";

This being set inside the option default means it will be overridden (instead of merged) once any other settings are defined with normal priority:

I suggest setting `services.ferretdb.settings.FERRETDB_POSTGRESQL_URL = lib.mkDefault ...;` inside the config block
