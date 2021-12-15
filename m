From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.shellFor creates invalid NIX_GHC_DOCDIR
Date: Wed, 15 Dec 2021 17:04:04 +0000
Message-ID: <150666.c994986392@nixpkgs.nixlore.dev>
In-Reply-To: <150666@nixpkgs.nixlore.dev>
References: <150666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150666#issuecomment-994986392
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a very good observation.

Of course the burning question is: Has this ever worked or what changed?

In the wrapper code we have `docDir` pointing at `$out/share/doc/ghc/html`. Which apparently doesn‘t exist.
More concerning the only directory called `html` that I can find in the wrapper result is at `$out/lib/ghc-8.10.7/html` and it appears to only contain js/css assets but no actual documentation. There is not a single html file in the wrapper result.

Instead the docs dir is apparently part of the `-doc` output of the original ghc build. That dir does not seem to be included by the `symlinkJoin` that we are using for the wrapper.

It’s a typical "how can this ever have worked" situation. Can someone shed a bit of light on this?

@KAction May I ask how you discovered this? Is there a concrete use case which was broken by this?
