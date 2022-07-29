From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Purescript marked as unsupported on aarch64-darwin
Date: Fri, 29 Jul 2022 11:19:39 +0000
Message-ID: <183481.c1199163076@nixpkgs.nixlore.dev>
In-Reply-To: <183481@nixpkgs.nixlore.dev>
References: <183481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183481#issuecomment-1199163076
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth `haskellPackages.purescript` works fine for the moment and should in theory also on `aarch64-darwin`. The situation around purescript from source is, however, always in flux, e.g. it was only to compile it using GHC 8.10.7 until a few weeks ago.

Since there is no one willing to invest time into keeping purescript built from source long term and upstream purescript has expressed their lack of desire to support Stackage LTS or even Nightly dependencies in a (half) timely manner, there is *no guarantee* that purescript from `haskellPackages` will keep working.


> @jbuchermn, from source builds are always preferred in Nixpkgs AFAIK so such a PR would definitely be welcome.

Since the current purescript maintainers don't feel like it makes sense / they have the time and upstream has declined maintaining their software in a way that it makes it easier for us to package it, it is not welcome in a sense.

I think someone with experience working with Haskell in nixpkgs would need to step up and maintain purescript from source long term, but I'm not sure it'd always be feasible. The risk with building purescript from source is that it'll be a huge timesink for maintainers in the future and limit our ability to move with the Haskell ecosystem in nixpkgs, as purescript generally doesn't.

Edit: First concrete step forward would be to check if upstream has aarch64-darwin binaries / to request them.
