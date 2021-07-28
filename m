From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Package gprbuild, xmlada, gnatcoll-* and properly build ada-mode
Date: Wed, 28 Jul 2021 10:49:31 +0000
Message-ID: <131076.rc678189610@nixpkgs.nixlore.dev>
In-Reply-To: <131076.rc676695897@nixpkgs.nixlore.dev>
References: <131076@nixpkgs.nixlore.dev> <131076.rc676695897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131076#discussion_r678189610
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15499,6 +15511,24 @@ in
> [...]
> +  gnatcoll-syslog = callPackage ../development/libraries/gnatcoll/bindings.nix { component = "syslog"; };
> +  gnatcoll-zlib = callPackage ../development/libraries/gnatcoll/bindings.nix { component = "zlib"; };
> +
> +  # gnatcoll-db repository
> +  gnatcoll-postgres = callPackage ../development/libraries/gnatcoll/db.nix { component = "postgres"; };
> +  gnatcoll-sql = callPackage ../development/libraries/gnatcoll/db.nix { component = "sql"; };
> +  gnatcoll-sqlite = callPackage ../development/libraries/gnatcoll/db.nix { component = "sqlite"; };
> +  gnatcoll-xref = callPackage ../development/libraries/gnatcoll/db.nix { component = "xref"; };

I don't think the overhead is worth it, really. We could think about an `ada` directory in `pkgs/development/libraries` though.
