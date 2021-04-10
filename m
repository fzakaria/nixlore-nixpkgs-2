From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-updates haskellPackages.lzma hydra build fail
Date: Sat, 10 Apr 2021 14:31:06 +0000
Message-ID: <118996.c817145584@nixpkgs.nixlore.dev>
In-Reply-To: <118996@nixpkgs.nixlore.dev>
References: <118996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118996#issuecomment-817145584
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don‘t know, why you couldn‘t find this. `haskellPackages` is recursed into. That PR broke multiple of them. 

There were multiple `{ inherit (pkgs) lzma; }` in `pkgs/development/haskell-modules/hackage-packages.nix` at the time this was merged.
The Haskell tooling has now replaced it with `{ lzma = null; }` because it couldn‘t find the system dep.

We now need to put that rename in the cabal2nix aliases. I checked apparently none of the haskell packages dependent on any other removed alias.

One potential exception being "python" and "python3", but did those aliases get removed @SuperSandro2000?
