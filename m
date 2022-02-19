From: "smunix" <smunix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.packages.ghc921: use random_1_2_1 (and related fixes)
Date: Sat, 19 Feb 2022 23:07:57 +0000
Message-ID: <140144.c1046121357@nixpkgs.nixlore.dev>
In-Reply-To: <140144@nixpkgs.nixlore.dev>
References: <140144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140144#issuecomment-1046121357
X-GitHub-Login: smunix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `nixpkgs/haskell-updates` with flakes, I am hitting this error. Anyone else has seen this?

```sh
λ ❯ nix build .#921/stc
warning: Git tree '/home/smunix/Programming/compilers/stc' is dirty
error: attribute 'random_1_2_1' missing

       at /nix/store/ibzaj9sgbph29yfh37q6vfiv3mbm5ml8-source/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix:202:22:

          201|   # The test suite indirectly depends on random, which leads to infinite recursion
          202|   random = dontCheck super.random_1_2_1;
             |                      ^
          203|

```
