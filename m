From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.05 haskellPackages.range-set-list is broken and breaks proto3-suite and grpc-haskell
Date: Tue, 24 Aug 2021 20:54:45 +0000
Message-ID: <125484.c904967191@nixpkgs.nixlore.dev>
In-Reply-To: <125484@nixpkgs.nixlore.dev>
References: <125484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125484#issuecomment-904967191
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a hack for this in nixpkgs: `haskell.lib.doJailbreak drv` removes all version constraints for a given package. You can also add such calls to our configuration overlays for `haskellPackages` (e. g. `pkgs/development/haskell-modules/configuration-common.nix`) via a PR if you want to fix it upstream.

One caveat is that this doesn't work for conditional dependencies which are hidden behind a cabal flag.
