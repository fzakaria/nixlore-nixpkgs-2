From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: disable static PIE
Date: Sat, 22 May 2021 10:52:08 +0000
Message-ID: <122586.c846390869@nixpkgs.nixlore.dev>
In-Reply-To: <122586@nixpkgs.nixlore.dev>
References: <122586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122586#issuecomment-846390869
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj 

In the Haskell infrastructure, we have a file that defines a bunch of packages that are built by Hydra for the [`haskell-updates`](https://github.com/NixOS/nixpkgs/pull/123682) branch:

https://github.com/NixOS/nixpkgs/blob/d45bcb549ec7146148ea498a93178f48b9a1cfd6/pkgs/top-level/release-haskell.nix

If you look on Hydra you can see the builds for this jobset: https://hydra.nixos.org/jobset/nixpkgs/haskell-updates

We've been debating adding some sort of `pkgsStatic.haskellPackages.FOO` job to make sure that statically linking Haskell executables works at least somewhat.  Would you be willing to be added as a maintainer for a job like this?

If you're a maintainer, you'll be pinged on PRs like the above when the job breaks.  For example: https://github.com/NixOS/nixpkgs/pull/123682#issuecomment-845581510.  Here, you can see that the `taffybar` derivation is broken, and rvl has been pinged to fix it.

Is this something you'd be willing to do?

(Our guess is that static linking probably won't fail that often, so in practice this probably wouldn't require too much work.)

----------------------------------------------

Anyone else is of course welcome to volunteer to be a maintainer for this as well.  

cc @maralorn @sternenseemann @nh2
