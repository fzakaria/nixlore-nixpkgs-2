From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell: pkgsStatic fixes
Date: Tue, 01 Mar 2022 16:39:52 +0000
Message-ID: <162374.c1055634997@nixpkgs.nixlore.dev>
In-Reply-To: <162374@nixpkgs.nixlore.dev>
References: <162374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374#issuecomment-1055634997
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* I'd drop d8dcb588aed526a632c3060c1b091908c7cf31df, since it changes the meaning of `haskell.packages.ghc*` / `haskellPackages` between `pkgs` and `pkgsStatic` which I find problematic. Especially since the compiler build itself is not affected, this doesn't seem necessary?
* Can you add a package to the `staticHaskellPackages` jobset in `pkgs/top-level/release-haskell.nix` which doesn't build without `-fexternal-dynamic-refs`? This would help keeping tabs on it.
