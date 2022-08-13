From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: links from manuals to source code
Date: Sat, 13 Aug 2022 10:40:24 +0000
Message-ID: <184982.c1214135753@nixpkgs.nixlore.dev>
In-Reply-To: <184982@nixpkgs.nixlore.dev>
References: <184982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184982#issuecomment-1214135753
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the Haskell community

In Haskell, this is easily achievable. In Nix land, we don't by default have a namespace where our function definitions map to. Nonetheless `nixdoc` [can](https://github.com/nix-community/nixdoc/pull/8/files) already do it, although it requires some help from Nixpkgs via `locations.xml`. It works: https://nixos.org/manual/nixpkgs/stable/#chap-functions (though locations may be out of date until the manual redeploys, fwiw).

> community opted for including the link to source as a design choice.

This is not true. It was implemented by the original haddock author and I doubt that the feature was even discussed with the community, which was tiny and very different at that time.

More significantly, Haskell libraries are _notorious for having sparse documentation_.

> as a design choice

The GHC manual, which does not rely on haddock, is a pretty good reference work and does not link to its implementation. If this was a community-wide design choice, wouldn't GHC link to its source?

> immediately drawing attention if it is undocumented

Not immediately.

------------

I'm not opposed to haddock-style links in reference documentation like we already have, and I'm not opposed to the development of tooling to support this for, say, bash functions.
However, linking from arbitrary parts of the manual to the source may not be a net positive because of the opportunity cost and allowing a bad practice.
