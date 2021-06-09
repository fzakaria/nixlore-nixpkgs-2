From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/haskell: begin bringing back haskell documentation to the nixpkgs manual
Date: Wed, 09 Jun 2021 22:33:47 +0000
Message-ID: <126382.c858145175@nixpkgs.nixlore.dev>
In-Reply-To: <126382@nixpkgs.nixlore.dev>
References: <126382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126382#issuecomment-858145175
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (e.g. the implicit haskell.nix advertising.)

Don't necessarily need to argue about that :)

> But we also need the tutorial style explanations for how to install a package, package a package, setup a dev environment. And I am not certain in which order they belong in there.

I definitely want to include them again, I don't want to remove any documentation we have already. Restructuring is gonna be easy when we have more content. Specifically I absolutely want to have the following items from the existing documentation:

* the section on `ghcWithPackages`
* A section on development environments using `shellFor` and `developPackage` (which we hadn't before, I think?)
* A section on generating haskell nix expressions using `cabal2nix` and the ifd helpers to do that
* The documentation of `NIX_GHC`
* A section on overriding and overlaying `haskellPackages`

What I'm less inclined to prominently port is all the documentation on having development environments using `ghcWithPackages` in your user profile. `nix-env` package management is deprecated for a reason and I wouldn't recommend using `haskellPackages` in this way.

What I'm uncertain currently is where to best fit in `haskell-language-server` and `stack`. I don't use both so, I'm unsure how to best integrate them into what I have in mind so far, but I definitely don't want their documentation to become an afterthought.

For `stack`, however, I am a bit sceptical: They develop their nix integration completely independently from us which doesn't always lead to too happy outcomes, so I'm not sure if we really should endorse its use as part of the documentation of our infrastructure.

My rough TOC would be

* General overview
* Generic Builder, generating expressions using `cabal2nix`
* Overriding, overlaying `haskellPackages`
* `ghcWithPackages`
* Development Environments (`shellFor`, `developPackage`, hls (?), `pkg.env`, ...)
* Contributing
* FAQ / Troubleshooting

However we may need to reorder some stuff depending on how it turns out. Ideally we'd also be able to add the documentation of `haskell.lib` in a nice way (#126375).
