From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arion: 0.1.2.0 -> 0.1.3.0
Date: Fri, 04 Jun 2021 09:20:36 +0000
Message-ID: <125563.c854524498@nixpkgs.nixlore.dev>
In-Reply-To: <125563@nixpkgs.nixlore.dev>
References: <125563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125563#issuecomment-854524498
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh, I'm surprised this works. I didn't realize you could just completely override existing packages in `pkgs/development/haskell-modules/non-hackage-packages.nix`.

It works because the non hackage packages are added to the package set in the form of an overlay: https://github.com/NixOS/nixpkgs/blob/b382a5e61366a3e0b96945ced22fd24685c91cf4/pkgs/development/haskell-modules/default.nix#L31-L39

I think the approach makes a lot of sense for now, it is one that will always work regardless how much a package's cabal file changes between the version we have and the version we need.
