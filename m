From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] haskellPackages: update stackage and hackage
Date: Mon, 26 Jul 2021 13:25:45 +0000
Message-ID: <130424.rc676600993@nixpkgs.nixlore.dev>
In-Reply-To: <130424.rc676586497@nixpkgs.nixlore.dev>
References: <130424@nixpkgs.nixlore.dev> <130424.rc676586497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130424#discussion_r676600993
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -81,8 +85,45 @@ let
> [...]
> +  # removeMany
> +  #   :: [a]  -- list of elements to remove
> +  #   -> [a]  -- list of elements from which to remove
> +  #   -> [a]
> +  #
> +  # > removeMany ["aarch64-linux" "x86_64-darwin"] ["aarch64-linux" "x86_64-darwin" "x86_64-linux"]
> +  # ["x86_64-linux"]
> +  removeMany = itemsToRemove: list: lib.foldr lib.remove list itemsToRemove;

I guess, but adding stuff to `lib` should get a bit of consensus and on the flipside is also subject to a lot of bikeshedding. If someone feels like it, they can feel free to move this into `lib` though.
