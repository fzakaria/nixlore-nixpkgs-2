From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Sat, 01 May 2021 19:01:54 +0000
Message-ID: <121391.rc624551015@nixpkgs.nixlore.dev>
In-Reply-To: <121391.rc624550059@nixpkgs.nixlore.dev>
References: <121391@nixpkgs.nixlore.dev> <121391.rc624550059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121391#discussion_r624551015
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/regenerate-hackage-packages.sh b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
> @@ -0,0 +1,20 @@
> [...]
> +# for updating the version of hackage2nix used to perform this task.
> +
> +set -euo pipefail
> +
> +extractionDerivation='with import ./. {}; runCommand "unpacked-cabal-hashes" { } "tar xf ${all-cabal-hashes} --strip-components=1 --one-top-level=$out"'
> +unpacked_hackage="$(nix-build -E "$extractionDerivation" --no-out-link)"
> +
> +eval ${1:-hackage2nix} --hackage "$unpacked_hackage" --preferred-versions <(for n in "$unpacked_hackage"/*/preferred-versions; do cat "$n"; echo; done) --nixpkgs "$PWD" --config pkgs/development/haskell-modules/configuration-hackage2nix.yaml

Well then let’s remove it until someone needs it. It’s easy enough to add again.
