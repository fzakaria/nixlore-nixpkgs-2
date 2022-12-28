From: "andys8" <andys8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update haskellPackages including a bump of Hackage and Stackage pin
Date: Wed, 28 Dec 2022 17:19:31 +0000
Message-ID: <122117.rc1058488159@nixpkgs.nixlore.dev>
In-Reply-To: <122117.rc1058479008@nixpkgs.nixlore.dev>
References: <122117@nixpkgs.nixlore.dev> <122117.rc1058479008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122117#discussion_r1058488159
X-GitHub-Login: andys8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/regenerate-hackage-packages.sh b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
> @@ -1,23 +1,28 @@
> [...]
>  # Hackage database used by hackage2nix, and update-cabal2nix-unstable.sh,
>  # for updating the version of hackage2nix used to perform this task.
>  
>  set -euo pipefail
>  
> +# To prevent hackage2nix fails because of encoding.
> +# See: https://github.com/NixOS/nixpkgs/pull/122023
> +export LC_ALL=C.UTF-8

Not sure, I'm not using NixOS, only the package manager (2.8.1). In my case the fix would be to remove the line, but I don't know if this is now true for everybody, only with my setup or it can be done conditionally.
