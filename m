From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC: build with hadrian
Date: Sat, 16 Jul 2022 18:45:16 +0000
Message-ID: <137127.c1186263290@nixpkgs.nixlore.dev>
In-Reply-To: <137127@nixpkgs.nixlore.dev>
References: <137127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137127#issuecomment-1186263290
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann, while it is true that `ghcs-nix` does not currently support cross-compilation, I would be surprised if there is actually a non-cross configuration that the `nixpkgs` derivation supports but `ghcs-nix` can not.

>  I had a look and fear that we actually need to compile a custom hadrian for every GHC derivation since not everything we do can be mapped to the default flavours and transformers.

Note that flavours and flavour transformers are not the only means of configuring a hadrian build. The [key-value configuration mechanism](https://gitlab.haskell.org/ghc/ghc/-/blob/097759f9f85ded496b21cf28e83cbdad1bf9a65b/hadrian/doc/user-settings.md#key-value-and-key-value-style-settings) is nearly as expressive as the `make` build system. I am happy to advise if you run into something that you can't work out.

> upstream seems set on killing our beloved make build system.

Indeed, good riddance to it and its many stringly-typed dollar signs.

In all seriousness, Hadrian is a significant step up in maintainability. Modifying the `make` build system was an incredibly fraught process which I previously dreaded.
