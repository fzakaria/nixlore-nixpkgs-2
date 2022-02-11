From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ghcjs.ghcWithPackages` fails with "error: value is a path while a set was expected" for certain packages
Date: Fri, 11 Feb 2022 05:26:58 +0000
Message-ID: <158600.c1035894485@nixpkgs.nixlore.dev>
In-Reply-To: <158600@nixpkgs.nixlore.dev>
References: <158600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158600#issuecomment-1035894485
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rzetterberg I tried this with latest nixpkgs and did not observe this issue. But I did observe another problem, the `ghcjs` is not available in the shell created by `ghcWithPackages`.
I also gave `haskell.packages.ghcjs.developPackage` a try on a cabal package using `reflex-dom`. That worked when `withHoogle` is set to `false`. I could get the shell with `ghcjs` and the `cabal build` succedded.

`nix-shell -E 'with import ~/latest-nixpkgs { }; haskell.packages.ghcjs.developPackage { root = ./.; withHoogle = false;}'`
