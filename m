From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Sun, 09 Jan 2022 11:23:03 +0000
Message-ID: <140774.c1008278819@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1008278819
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann just to be clear here. Ghc doesn't do *any* dead code elimination by itself. It relies on the linker to do so and tries to produce code that's kinda dead-strippable. But there is no major logic in GHC to do DCE outside of split-sections for ELF and subsections_via_symbols for Mach-O.

The right fix imho is to fix cabal to not be an utterly idiotic tool with its stupid Paths_ module.

Relying on DCE to fix your broken code is not the right strategy. Fix the broken code from the get go would be.
