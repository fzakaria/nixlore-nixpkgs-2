From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is there random_1_2_0 in hackage-packages.nix?
Date: Mon, 29 Jun 2020 20:12:53 +0000
Message-ID: <91733.c651334823@nixpkgs.nixlore.dev>
In-Reply-To: <91733@nixpkgs.nixlore.dev>
References: <91733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91733#issuecomment-651334823
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When generating the `hackage-packages.nix` [`hackage2nix`](https://github.com/NixOS/cabal2nix/tree/master/hackage2nix) uses a configuration which has certain default versions for packages set (based on stackage LTS haskell). This is intended to provide a package set with package versions that are overall compatible with each other. Unlike stackage, `hackage-package.nix` also contains the latest version of a package if an older version is set, in your case `random_1_2_0`. [This](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L1811) is the entry for `random` from LTS haskell.
