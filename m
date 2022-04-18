From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc865Binary: add powerpc64le bootstrap
Date: Mon, 18 Apr 2022 08:25:39 +0000
Message-ID: <168213.c1101212641@nixpkgs.nixlore.dev>
In-Reply-To: <168213@nixpkgs.nixlore.dev>
References: <168213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168213#issuecomment-1101212641
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for remembering to undraftify this!

> you'd not be able to reach this yet due to some compilation failure in `stdenv` bootstrap?

#168199 has merged, so this PR is now usable if you cherry-pick the one-liner in #168983 -- that PR is only draftified because I would feel guilty about asking for it to be merged without first nailing down exactly why it is needed and documenting the reason.  I should have time to take a crack at that on Tuesday.

> How should we procede here?

I'm not sure if you were asking other committers, or me, or all of the above; in any case, I recommend that this be merged.

The only lingering issue here is the [occasional segfaults encountered](https://github.com/NixOS/nixpkgs/pull/168213#issuecomment-1099780754) during the process of using the haskell.org-provided bootstrapping binaries to compile `ghc-8.10.7`.  I have always been able to get past this by simply running `nix-build` a second time.  I have not experienced any problems after `ghc-8.10.7` has been built.  In particular I use `nix-tree` and `nix-diff` very frequently, and both of them work wonderfully.  `nix-tree` in particular performs remarkably well on my powerpc64le machine.

The occasional build needing to be restarted is definitely not ideal, but I think it is way better than nothing at all.  Perhaps a separate bug should be opened noting the flakiness of the ghc865Binary->ghc8107 build step.  In theory I could go digging into this (it has been almost 7 years since I did any work on GHC internals; is it still all System FC?), but I'm not entirely sure what the payback would be if I were to find the root cause.  We'd still need to get the `haskell.org` folks to do a new build for powerpc64le which includes the bugfix... if we can get them to post new tarballs that effort would probably be better spent on posting bootstrap binaries for a newer version of GHC.

Speaking of which, are you in contact with the people who would have the authority to run such a build and post trustworthy bootstrap tarballs?  They could use nixpkgs to do this reliably with one screenful of commands pasted into a terminal, which would save them the headache of having to figure out how to put together a working build environment.

> IUIC

Please expand acronym?  Google's best guess is [some kind of religious organization](https://www.google.com/search?hl=en&q=iuic).
