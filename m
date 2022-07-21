From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: Use proper absolute path in haskell builds
Date: Thu, 21 Jul 2022 06:37:50 +0000
Message-ID: <182023.c1191098728@nixpkgs.nixlore.dev>
In-Reply-To: <182023@nixpkgs.nixlore.dev>
References: <182023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182023#issuecomment-1191098728
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@exi 

> could you maybe give me a hint on how to test this?

I'm mainly concerned about cross compilation.  So things like `pkgsStatic` or `pkgsCross`.

We have a Hydra jobset for the `haskell-updates` branch, which you could take a look at here:

https://github.com/NixOS/nixpkgs/blob/0952243f1f5194f7a8defcd6681c9d905681daea/pkgs/top-level/release-haskell.nix

The more stuff you can confirm working from this jobset, the easier it would be for us to go ahead and just merge this PR.

The static stuff would probably be the most helpful, since when doing static compilation your build ghc and host ghc will be different (I think?):

https://github.com/NixOS/nixpkgs/blob/0952243f1f5194f7a8defcd6681c9d905681daea/pkgs/top-level/release-haskell.nix#L313-L343

So, for instance, building stuff like:

- `pkgsStatic.haskellPackages.cabal2nix`
- `pkgsStatic.haskellPackages.lens`

etc.

Also, building stuff from `pkgsCross` would be nice, but I don't know as much about that.  Maybe @sternenseemann could take a look at this as well?

I'm also interested if you could put together some sort of example that absolutely needs different compilers to build setup.hs and then the actual Haskell code, since I've never seen someone trying to do this in practice.

Also, I asked above, but do `cabal-install` and `stack` themselves support using different compilers to compile setup.hs and then the actual haskell code?  I'm not sure how useful it would be to have support for it in Nixpkgs, but none of the Haskell dev tools support it.
