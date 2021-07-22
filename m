From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Thu, 22 Jul 2021 13:58:52 +0000
Message-ID: <130441.rc674821769@nixpkgs.nixlore.dev>
In-Reply-To: <130441.patch.95cd2f7a1f7c@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev> <130441.patch.95cd2f7a1f7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#discussion_r674821769
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -18,18 +18,22 @@ let
> [...]
>    # it to a list of derivations suitable to be passed
>    # to `releaseTools.aggregate` as constituents.
> +  # Removes all non derivations from the input jobList.
> +  #
> +  # accumulateDerivations :: [ Either Derivation AttrSet ] -> [ Derivation ]
> +  #
> +  # > accumulateDerivations [ drv1 "string" { foo = drv2; bar = { baz = drv3; }; } ]
> +  # [ drv1 drv2 drv3 ]

Thanks for the documentation btw, very nice :)
