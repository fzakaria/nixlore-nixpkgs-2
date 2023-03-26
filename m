From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bring the Haskell documentation back into nixpkgs
Date: Sun, 26 Mar 2023 14:00:23 +0000
Message-ID: <121403.c1484105317@nixpkgs.nixlore.dev>
In-Reply-To: <121403@nixpkgs.nixlore.dev>
References: <121403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121403#issuecomment-1484105317
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is something about versioned attributes here: https://nixos.org/manual/nixpkgs/unstable/#haskell-available-packages

The issue you are encountering is that you want callCabal2nix use a different cabal2nix then the one from your package set.

Maybe you can use `super.callCabal2nix` and manually pass in all overriden packages to yours. Or you try `(haskellPackages.callCabal2nix ...).overrideScope` to apply your overlay only to the package after cabal2nix was used.
