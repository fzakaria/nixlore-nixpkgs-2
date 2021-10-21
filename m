From: "dalpd" <dalpd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc-vis: Disable library profiling
Date: Thu, 21 Oct 2021 06:24:52 +0000
Message-ID: <142425.c948296347@nixpkgs.nixlore.dev>
In-Reply-To: <142425@nixpkgs.nixlore.dev>
References: <142425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142425#issuecomment-948296347
X-GitHub-Login: dalpd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Probably doing `wrapProgram "$out/bin/ghc-vis" --prefix ":" "${lib.getBin graphviz}/bin"` in `postInstall`.
> 
> That'll have to be done in whatever executable uses ghc-vis, it doesn't itself produce any executables.
> 
> @dalpd If you do have an executable in haskellPackages depending on ghc-vis you could do something like this: https://github.com/nixos/nixpkgs/blob/524d665f4d2b9446f9b67cfed60515b0070bb79c/pkgs/development/haskell-modules/configuration-common.nix#L1395-L1399 as suggested above

Thanks for the suggestions!

I actually tried using `wrapProgram` before but since the package should have something it can wrap under */bin it didn't work, then I had the idea of adding a hollow binary just to be able to wrap it but I dropped it after not making much progress with that as well and it's probably making this more complicated than it should be so I think having to add `graphviz` at my development shell is fine for now.
