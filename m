From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell update infrastructure: clean up the update-stackage maintainer script
Date: Sun, 02 May 2021 13:17:19 +0000
Message-ID: <121510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121510
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/121391 added some scripts that will be responsible for regenerating the Haskell package set from Hackage.

One of these scripts is `maintainers/scripts/haskell/update-stackage.sh`: https://github.com/NixOS/nixpkgs/blob/5d4dc79acbb98f935f55fec733c16c0d730cbdeb/maintainers/scripts/haskell/update-stackage.sh

This is responsible for updating the pinned packages from Stackage Nightly in the file pkgs/development/haskell-modules/configuration-hackage2nix.yaml.

One section of this script ignores the package versions from Stackage for a given set of packages:

https://github.com/NixOS/nixpkgs/blob/5d4dc79acbb98f935f55fec733c16c0d730cbdeb/maintainers/scripts/haskell/update-stackage.sh#L22-L41

This was useful when Nixpkgs used to track Stackage LTS, but no longer necessary since we now track Stackage Nightly.

Most packages should be removed from this section, except for Nixpkgs-specific packages (like `jailbreak-cabal`, `distribution-nixpkgs`, and `cabal2nix`).

Note that the above file is only currently on the `haskell-updates` branch.  A PR fixing this should go to the `haskell-updates` branch.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121510
