From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell builds do not always build/source test dependencies
Date: Fri, 20 Nov 2020 07:30:43 +0000
Message-ID: <104349.c730961130@nixpkgs.nixlore.dev>
In-Reply-To: <104349@nixpkgs.nixlore.dev>
References: <104349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104349#issuecomment-730961130
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But the test dependencies (same for bench depends) are included in the arguments to mkDerivation iff doCheck (or doBench) is true: https://github.com/nixos/nixpkgs/blob/4718ba1ab10d109e2383854c5c56c2c2340c00c1/pkgs/development/haskell-modules/generic-builder.nix#L538-L546

I do see the rationale for disabling this though, but I think there's no harm in enabling these both by default as they do nothing when nothing in the package set requests test or bench depends. 

This of course ignores other effects of `doCheck` and `doBench`, but I don't think any of those (like enabling the checkPhase) affect the `env` derivation.
