From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] naproche: fix build with GHC 9
Date: Wed, 20 Apr 2022 07:53:55 +0000
Message-ID: <169400.c1103582940@nixpkgs.nixlore.dev>
In-Reply-To: <169400@nixpkgs.nixlore.dev>
References: <169400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169400#issuecomment-1103582940
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple points:

- In general, Haskell packages (even packages with only an exectuable) should be uploaded to Hackage.  That way, Haskellers can get them through their normal channels (like `cabal`, `stack`, Nixpkgs, haskell.nix, other Linux distros, etc).  Uploading your Haskell programs to Hackage means that you mostly don't have to do any work to keep it up-to-date in Nixpkgs.  It gets automatically updated to the latest release on Hackage.  If you're not the maintainer, I'd highly recommend creating an issue upstream urging the maintainer to release to Hackage.  (Although it appears that it wouldn't have helped in this case, since you're using an un-released version.  But in general it still holds true.)

- > Is there somewhere I need to register naproche so it will get caught here in the next round of updates

    You can add `naproche` to the list in

    https://github.com/NixOS/nixpkgs/blob/0bbb65673c0ba31047c9ba6c4cd211556b534a4e/pkgs/top-level/release-haskell.nix#L140-L145

    This makes sure that `naproche` will appear in the build reports for the `haskell-updates` PRs.  Here's an example build report:

    https://github.com/NixOS/nixpkgs/pull/168049#issuecomment-1102643457

- It is generally easier for us to have Haskell-related PRs targetting the `haskell-updates` branch instead of `master` (although this shouldn't prevent this PR from getting merged in as-is).  In the future, you can also feel free to ping @-NixOS/haskell to get your Haskell-related PRs reviewed/merged.
