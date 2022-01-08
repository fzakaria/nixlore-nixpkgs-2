From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Sat, 08 Jan 2022 07:09:38 +0000
Message-ID: <140774.c1007899967@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1007899967
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did mention this on GHC's IRC channel and it looks like it's a problem to do with the LLVM back-end.  once we move to NCG, it looks like this problem will be fixed.  Another solution that was suggested is to use Cabal's [relocatable](https://cabal.readthedocs.io/en/3.4/cabal-project.html#cfg-field-relocatable) option.  That prevents paths from being set in the phantom `Paths`module. I'm not too sure how to enable this option in the nix haskell machinery though?
