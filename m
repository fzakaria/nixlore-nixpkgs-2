From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: native riscv64-linux: error: cannot bootstrap GHC on this platform ('riscv64-linux' with libc 'defaultLibc')
Date: Wed, 27 Nov 2024 22:10:37 +0000
Message-ID: <231537.c2504881468@nixpkgs.nixlore.dev>
In-Reply-To: <231537@nixpkgs.nixlore.dev>
References: <231537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231537#issuecomment-2504881468
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross compiling GHC is supported for all GHCs that use the make build system and tested (e.g. [here](https://hydra.nixos.org/job/nixpkgs/haskell-updates/pkgsCross.riscv64.haskell.compiler.ghc8107.x86_64-linux) and [here](https://hydra.nixos.org/job/nixpkgs/haskell-updates/pkgsCross.riscv64.haskell.compiler.ghc948.x86_64-linux)).

This was implemented in the PR you linked yourself. Hadrian unfortunately behaves adversely, so cross compilation of GHC isn't supported with hadrian yet. The merge of the NCG backend may make it interesting to work on this again, so we don't have to deal with the unregistered backend. On the other hand, GHC 9.13 is not interesting for bootstrapping.

All of this is mostly orthogonal to native bootstrap of GHC (which this issue is about). Here, it'd be interesting to know whether GHC upstream plans to release riscv64 bindists. Our mid to longterm plan is to bootstrap riscv64 based on a cross compiled GHC, but this will require implementing the appropriate infrastructure and eventually coordination to make it possible out of the box.
