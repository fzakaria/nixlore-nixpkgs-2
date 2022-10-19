From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell development shells are not very useful
Date: Wed, 19 Oct 2022 13:24:24 +0000
Message-ID: <196753.c1284013034@nixpkgs.nixlore.dev>
In-Reply-To: <196753@nixpkgs.nixlore.dev>
References: <196753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196753#issuecomment-1284013034
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The point is that the environment you are dropped into directly is not intended to be a development environment, it is the derivation's build environment and only useful for debugging issues in the derivation build process. That build process is relatively low level and explicit about package dbs it creates (it does create multiple ones, so that's why `ghcWithPackages` isn't used).

For development environment you want to avoid that, likely, so we provide a friendlier environment via `env` which uses `ghcWithPackages` internally. Whether `cabal-install` should be in there is a matter of taste, you can use a globally installed one with an impure shell FWIW. Extra tools like `shellFor` allow you to add it in a pure manner.

I think the confusion stems from the original “overloading” of `nix-shell` which was intended for debugging package environments, but then got (ab)used for dev environments fairly quickly. Haskell has separated the two use cases from the beginning in order to be able to more cleanly separate the build steps (Setup.hs, main build) of a Haskell package in the derivation build.

TL;DR: The Haskell infra distinguishes between the derivation environment shell and a development shell and this is good, actually.

I've added the documentation label since this is not explicitly stated in a good place atm, but iirc I added a note about this in my in draft nixpkgs manual section.
