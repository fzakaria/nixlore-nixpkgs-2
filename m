From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hasura graphql-engine: 1.0.0 -> 2.0.5
Date: Mon, 16 Aug 2021 11:38:59 +0000
Message-ID: <133621.rc689460640@nixpkgs.nixlore.dev>
In-Reply-To: <133621.rc689458476@nixpkgs.nixlore.dev>
References: <133621@nixpkgs.nixlore.dev> <133621.rc689458476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133621#discussion_r689460640
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
> @@ -26,14 +26,14 @@ self: super: {
> [...]
> +  # hasura graphql-engine is not released to hackage.
> +  # https://github.com/hasura/graphql-engine/issues/7391
> +  ci-info = self.callPackage ../misc/haskell/hasura/ci-info.nix {};
> +  pg-client = self.callPackage ../misc/haskell/hasura/pg-client.nix {
> +    resource-pool = self.callPackage ../misc/haskell/hasura/pool.nix {};
> +  };
> +  graphql-parser = self.callPackage ../misc/haskell/hasura/graphql-parser.nix {};
> +  graphql-engine = self.callPackage ../misc/haskell/hasura/graphql-engine.nix {};

In any case we should use it since it is propagated from `pg-client` — conflicting packages tend to cause problems.
