From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update haskellPackages including a bump of Hackage and Stackage pin
Date: Fri, 30 Dec 2022 10:55:26 +0000
Message-ID: <122117.rc1059339885@nixpkgs.nixlore.dev>
In-Reply-To: <122117.rc1058479008@nixpkgs.nixlore.dev>
References: <122117@nixpkgs.nixlore.dev> <122117.rc1058479008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122117#discussion_r1059339885
X-GitHub-Login: sternenseemann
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

`en_US.UTF-8` is relatively likely to not be present on NixOS systems nowadays. Plain `C` should be present on any POSIX-conformant system? `C.UTF-8` doesn't exist on macOS where `en_US.UTF-8` is always available though.
