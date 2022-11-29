From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell package `steeloverseer`: 2.1.0.0 -> 2.1.0.1
Date: Tue, 29 Nov 2022 13:22:45 +0000
Message-ID: <203566.c1330647074@nixpkgs.nixlore.dev>
In-Reply-To: <203566@nixpkgs.nixlore.dev>
References: <203566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203566#issuecomment-1330647074
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this! The `hackage-packages.nix` file is generated automatically, so changing it manually does not make sense, as the changes would be rolled back. We regularly do bulk updates of the package set via the [haskell-updates](https://github.com/nixos/nixpkgs/pulls?q=is%3Apr+is%3Aopen+head%3A[haskell-updates](https://github.com/nixos/nixpkgs/pulls?q=is%3Apr+is%3Aopen+head%3Ahaskell-updates)) branch and this update will automatically be included the next time the package set is generated from updated upstream data.

When that happens I'll try to remember to remove the broken flag or you can PR it targeting `haskell-updates`. To do this you can simply modify the yaml config (as you have done) and run `./maintainers/scripts/haskell/regenerate-hackage-packages.sh` from the repository root to apply it.

Note that we are currently doing a large scale change on the haskell package set (updating the default GHC version), so it may take a few weeks to finish the bulk update this time around.
