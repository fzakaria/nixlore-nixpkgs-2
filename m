From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/postgresql: enrich ensure users and databases support
Date: Wed, 25 Oct 2023 14:02:33 +0000
Message-ID: <255961.rc1371823734@nixpkgs.nixlore.dev>
In-Reply-To: <255961.patch.eaf9880d9fa5@nixpkgs.nixlore.dev>
References: <255961@nixpkgs.nixlore.dev> <255961.patch.eaf9880d9fa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255961#discussion_r1371823734
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -532,7 +622,67 @@ in
> [...]
> +              ++ addL "CONNECTION LIMIT" ps.connectionLimit
> +              ++ addL "IS_TEMPLATE" ps.isTemplate);
> +
> +          # Run a single SQL command using psql with a list of additional
> +          # command line options.
> +          psqlCmd = cmd: args: concatStringsSep " " (
> +            [ "$PSQL -tA" ]
> +            ++ args

`args` doesn't seem to be used. What do you think of removing it?
