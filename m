From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-updates haskellPackages.lzma hydra build fail
Date: Sat, 10 Apr 2021 14:56:35 +0000
Message-ID: <118996.c817149137@nixpkgs.nixlore.dev>
In-Reply-To: <118996@nixpkgs.nixlore.dev>
References: <118996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118996#issuecomment-817149137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don‘t know, why you couldn‘t find this.

Ofborg didn't find it either. I did local ``nix-env -f . -qaP`` with aliases off and looked at ofborgs results until there where zero rebuilds.

> The Haskell tooling has now replaced it with { lzma = null; } because it couldn‘t find the system dep.

Shouldn't that have triggered a rebuild? Also I would consider this a bug because it should fail loudly if a package vanishes.

> One potential exception being "python" and "python3", but did those aliases get removed @SuperSandro2000?

python might change some time in the future but python3 points to python38 right now and python39 in the future. They are allowed alias in nixpkgs unlike the ones in aliases.nix.
