From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] haskellPackages.servant: stop building documentation
Date: Wed, 30 Dec 2020 01:47:34 +0000
Message-ID: <107858.c752298694@nixpkgs.nixlore.dev>
In-Reply-To: <107858@nixpkgs.nixlore.dev>
References: <107858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107858#issuecomment-752298694
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres 
> Is this documentation hard to be built? Or it is just a matter of updating a hash?

It is not hard to build the documentation.  The code that I have removed in this PR is responsible for building the documentation.  It is relatively straightforward.

The only hard part is keeping the hash updated.  In https://github.com/NixOS/nixpkgs/pull/107858#issuecomment-751930363 I try to make the argument that since no one seems to be keeping this hash updated, we should just remove the documentation generation.

Although please keep in mind that there are two sets of documentation for Servant.  There are the haddocks (https://hackage.haskell.org/package/servant-0.18.2/docs/Servant-API.html), as well as the tutorials site (https://docs.servant.dev/en/stable/cookbook/index.html).

This PR is removing the tutorials site, _not_ the Haddocks.

Upstream doesn't distribute tutorials site along with the `servant` package, so I don't think it is too crazy that we wouldn't either.

-----------------------------------------

@teto 

> Can't we hardcode the doc version and assert that the hardcoded version matches super.servant.version?

Yes, we could do that.

I think @maralorn tried something like that for some other derivations in `haskellPackages`, but he ended up removing it.  Maybe it was annoying to always keep updated?

We definitely want `servant` to always be buildable in nixpkgs (because it is used by important tools like `cachix`), and I'm worried about increasing any friction in keeping it working.

_If_ there was someone that reliably bumped this servant docs hash, I would be much less eager to remove it.  However, in the past couple years, there hasn't been.

> The doc could be made optional so that it doesn't break the build.

Hmm, I can't quite imagine how this would work.  How would you go about writing something like this?

> Putting it in another derivation can be confusing: harder to find and is that a servant package or just the servant doc?

I completely agree.  Having the documentation be in a separate derivation would be more confusing.

However, my argument is that it would be worth it in order to reduce the maintenance burden.  If we moved the documentation to a separate derivation, and then someone started always updating the hash in a timely manner, I would feel much better about adding the documentation back to the main `haskellPackages.servant` derivation.

(Another possibility would be restructuring the derivations in a way that the ryantm bot would do the updates for us.  I'm not sure what would need to happen for this to work.)
