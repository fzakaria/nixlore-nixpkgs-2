From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainer team wanted for looking after pkgsStatic
Date: Wed, 18 Nov 2020 07:30:50 +0000
Message-ID: <103290.c729492850@nixpkgs.nixlore.dev>
In-Reply-To: <103290@nixpkgs.nixlore.dev>
References: <103290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103290#issuecomment-729492850
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, what packages to build, and what to block on?

Most of the work in fixing these packages seems to stem from bespoke build systems used by packages. Packages which use well understood build systems seem to fare much better, for example Haskell package. Standard usage of autotools and CMake also seem to cope well. Perhaps to get a good bang-for-our-buck the dependencies to build CMake project, Haskell packages and sensible autotools projects would be a good start. I don't know much about other packaging ecosystems in nixpkgs, but I suspect that if we get one Rust package building then the rest probably fall out, similar for other languages maybe,

> I was more thinking of a notification on regression, like the emails hydra used to send.

Where would be the best place to start on this? Alternatively is it possible to use github issues for this, i.e. the build failure triggers the creation of an issue in which the interested parties are @-mentioned?

> mainly for a `pkgsSharedStatic` as suggested

@nh2 I believe that the closest we have at the moment is in the `static-haskell-nix` repo, what would it take to get `pkgsSharedStatic` in `nixpkgs`?

In terms of building packages for distribution to non-nixos systems, `pkgsSharedStatic` is sufficient. But I'm sure that some people are interested in this for reasons beyond that for which a package set with no dynamic linking is better suited.
