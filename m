From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Sat, 01 May 2021 17:48:07 +0000
Message-ID: <121391.rc624542011@nixpkgs.nixlore.dev>
In-Reply-To: <121391.rc624538078@nixpkgs.nixlore.dev>
References: <121391@nixpkgs.nixlore.dev> <121391.rc624538078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121391#discussion_r624542011
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/regenerate-hackage-packages.sh b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
> @@ -0,0 +1,19 @@
> [...]
> +#
> +# Related scripts are update-hackage.sh, for updating the snapshot of the
> +# Hackage database used by hackage2nix, and update-cabal2nix-latest.sh,
> +# for updating the version of hackage2nix used to perform this task.
> +
> +set -euo pipefail
> +
> +unpacked_hackage="$(nix-build -E 'with import ./. {}; runCommand "unpacked-cabal-hashes" { src = all-cabal-hashes; } "unpackPhase ; mv $sourceRoot $out"' --no-out-link)"

@hyperfekt Does the change I pushed look better?
