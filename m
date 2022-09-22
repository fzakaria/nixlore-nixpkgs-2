From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC: build with hadrian
Date: Thu, 22 Sep 2022 14:23:27 +0000
Message-ID: <137127.c1255102219@nixpkgs.nixlore.dev>
In-Reply-To: <137127@nixpkgs.nixlore.dev>
References: <137127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137127#issuecomment-1255102219
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ghcHEAD` will now be built with hadrian (in `haskell-updates` only atm), but there are a few regressions:

* Building a cross-compiler doesn't work due to [ghc#22090](https://gitlab.haskell.org/ghc/ghc/-/issues/22090)
* Static seems to be broken in an even worse way, but I've deferred looking at that until cross works again, since it is a prerequisite for the former.
* Probably more, unknown stuff.

I will _not_ port any GHC versions `< 9.5` to hadrian, as it is lacking features we are using (especially on those versions). There is no significant advantage in migrating for us anyways.
