From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] haskellPackages: update stackage and hackage
Date: Mon, 26 Jul 2021 13:07:52 +0000
Message-ID: <130424.rc676586497@nixpkgs.nixlore.dev>
In-Reply-To: <130424.patch.95cd2f7a1f7c@nixpkgs.nixlore.dev>
References: <130424@nixpkgs.nixlore.dev> <130424.patch.95cd2f7a1f7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130424#discussion_r676586497
X-GitHub-Login: turion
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

Shouldn't functions like this go to `lib`?
