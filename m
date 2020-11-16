From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] haskellPackages.hail: relax cabal dependencies to unbreak
Date: Mon, 16 Nov 2020 13:55:31 +0000
Message-ID: <103962.r531340188@nixpkgs.nixlore.dev>
In-Reply-To: <103962@nixpkgs.nixlore.dev>
References: <103962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103962#pullrequestreview-531340188
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Ah, sorry for the lack of documentation around this, but on the release branches you'll actually need to update the `hail` entry in `pkgs/development/haskell-modules/hackage-packages.nix`, since that file doesn't get updated automatically.

- Please remove the `broken = true;` and `hydraPlatforms = ` line for the `hail` derivation in `pkgs/development/haskell-modules/hackage-packages.nix`
- Leave the change in `pkgs/development/haskell-modules/configuration-hackage2nix.yaml`, in case someone _would_ want to regenerate the package set.
