From: "sloane-shark" <sloane-shark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Fri, 29 Jul 2022 21:45:04 +0000
Message-ID: <140774.c1199965548@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1199965548
X-GitHub-Login: sloane-shark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[I made an initial attempt to rework the patch here.](https://github.com/matthewess/nixpkgs/commit/23ff6fb941751b8ecbd821c5ab261ffa88370485) Unfortunately, I think I messed something up, as building `.#haskell.packages.ghc923.ghcid` worked, but no `bin` output was included. Sharing this here in case anyone can clean this up and get it working quicker than I can.

e: hold on, i think i made a mistake, i should have tried `.#haskell.packages.ghc923.ghcid.bin`, which works! `.#haskell.packages.ghc923.ormolu` also works. I'll see if I can get a PR up today.
