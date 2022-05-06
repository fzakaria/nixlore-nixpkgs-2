From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] haskellPackages: update stackage and hackage
Date: Fri, 06 May 2022 14:18:55 +0000
Message-ID: <171099.c1119674502@nixpkgs.nixlore.dev>
In-Reply-To: <171099@nixpkgs.nixlore.dev>
References: <171099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171099#issuecomment-1119674502
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NorfairKing We always (or at least almost always) immediately open a new PR after closing the current `haskell-updates` PR.  In fact we have a script that does it for us:

https://github.com/NixOS/nixpkgs/blob/46e402fc6e4c403f29d793bdda5d5ed4313bcf69/maintainers/scripts/haskell/merge-and-open-pr.sh

The next PR is https://github.com/NixOS/nixpkgs/pull/171763.

If you want to get this PR in as quick as possible, then basically we need help fixing packages that have become broken by this hackage bump (or possibly due to other changes in the rest of Nixpkgs).

You can find the Hydra status in https://hydra.nixos.org/jobset/nixpkgs/haskell-updates, and an easier-to-read build report at https://github.com/cdepillabout/nix-haskell-updates-status.

[At this very moment](https://github.com/cdepillabout/nix-haskell-updates-status/tree/e5c7cb1c0ad7f20e9b235db7679f694cb98c7d35), it appears there was some flakey failure on aarch64-linux, which makes the build report look like there are lots of failures, but if we restart the failed builds on Hydra, it is likely that most of these errors go away.  It is quite possible that there are few errors that need fixing.
