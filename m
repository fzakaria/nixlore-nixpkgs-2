From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell: pkgsStatic fixes
Date: Fri, 04 Mar 2022 01:41:51 +0000
Message-ID: <162374.c1058741730@nixpkgs.nixlore.dev>
In-Reply-To: <162374@nixpkgs.nixlore.dev>
References: <162374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374#issuecomment-1058741730
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would be fine with changing the meaning of top level haskellPackages as a compromise

I agree this was a good suggestion.  I think the current state of this PR makes a lot of sense, having `pkgsStatic.haskellPackages` explicitly pointing at `pkgsStatic.haskell.packages.native-bignum.ghc-902`.

> Have you tried actually building anything that uses FFI in TH? I guess that would need a dynamically linked library as well?

That's a good question.  Do you happen to know a package that uses FFI in TH off the top of your head?  I gave it some thought, but I couldn't come up with anything.  (I did try compiling `pkgsStatic.haskellPackages.zlib`, which does successfully compile, but I imagine it is unlikely to use TH.)

Although even if this doesn't work, I don't feel like it should hold up merging this PR, since this PR currently improves the status quo.
