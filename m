From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update haskellPackages including a bump of Hackage and Stackage pin
Date: Wed, 28 Dec 2022 17:09:02 +0000
Message-ID: <122117.rc1058482753@nixpkgs.nixlore.dev>
In-Reply-To: <122117.rc1058479008@nixpkgs.nixlore.dev>
References: <122117@nixpkgs.nixlore.dev> <122117.rc1058479008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122117#discussion_r1058482753
X-GitHub-Login: maralorn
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

I assume this is caused by the fact that nixos 22.11 changed the generation of locales. Actually not sure how exactly to fix this.
