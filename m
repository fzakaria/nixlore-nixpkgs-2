From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: add mechanism to add meta.mainProgram
Date: Mon, 09 May 2022 16:52:14 +0000
Message-ID: <171895.c1121341787@nixpkgs.nixlore.dev>
In-Reply-To: <171895@nixpkgs.nixlore.dev>
References: <171895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171895#issuecomment-1121341787
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've started to work on this, doesn't seem too hard. It should be no problem to add this feature in the next `cabal2nix` release.

That sounds like a much better solution. Thanks!

> With this solution, updating the list requires building / downloading all packages that have isExecutable set and checking manually or looking at the respective cabal files. This is much less maintainable than having not to worry about it as all because it is set in the automatically generated package set.

FWIW, this isn't actually the case. I've got got a nix expression that outputs the `name`, `pname`, and `outPath`, for everything in `haskellPackages` (or any part of `nixpkgs`) and uses `nix store ls --store https://cache.nixos.org` to check whether each package has a single binary that isn't named the same as the package's `name`/`pname`. Takes about 5 mins to run, and doesn't require building/downloading the packages.
