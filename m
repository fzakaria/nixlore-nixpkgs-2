From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Tue, 01 Sep 2020 15:28:05 +0000
Message-ID: <95369.rc481231087@nixpkgs.nixlore.dev>
In-Reply-To: <95369.rc476195147@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev> <95369.rc476195147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#discussion_r481231087
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16187,17 +16187,9 @@ in
> [...]
> -     I don't want to merge code into master that generates evaluation errors, I
> -     have no other idea but to comment them out entirely.
> -
> -  inherit (callPackage ../servers/hasura { })
> -    hasura-cli
> -    hasura-graphql-engine;
> -   */
> +  hasura-graphql-engine = haskell.lib.justStaticExecutables haskell.packages.ghc8101.graphql-engine;

The alternative would be just not calling `justStaticExecutables` on the package. But I don‘t really care either way. If people wan‘t it as a lib, they won‘t use this top-level name, so I don‘t see the harm.
