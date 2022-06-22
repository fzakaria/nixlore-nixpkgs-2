From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reanimate-svg: disable tests & unmark broken
Date: Wed, 22 Jun 2022 04:02:48 +0000
Message-ID: <178511.c1162611564@nixpkgs.nixlore.dev>
In-Reply-To: <178511@nixpkgs.nixlore.dev>
References: <178511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178511#issuecomment-1162611564
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schuelermine Thanks for sending this.  A couple requests:

- Could you rebase this on the `haskell-updates` branch?  We normally ask all haskell-related changes to be merged into that branch.  We have a separate release process for merging `haskell-updates` into `master`: https://github.com/NixOS/nixpkgs/pull/178022
- `pkgs/development/haskell-modules/hackage-packages.nix` generally shouldn't be edited by hand, since it is automatically generated.  Instead, you can run `maintainers/scripts/haskell/regenerate-hackage-packages.sh` in order to regenerate it.
- You should add `dontCheck` for `reanimate-svg` in `pkgs/development/haskell-modules/configuration-common.nix`.  Grep through that file for `dontCheck` to see how other packages do it.  Also make sure to add a comment for why `dontCheck` is necessary.
- (nitpick) the commit title should probably start with `haskellPackages.reanimate-svg:` instead of just `reanimate-svg:`.
