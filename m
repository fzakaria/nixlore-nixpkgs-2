From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sun, 18 Jul 2021 10:14:17 +0000
Message-ID: <130441.c882033183@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-882033183
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My guess is that this is because `pkgsStatic.haskell.compiler.integer-simple.ghc8104` would be trying to build a completely statically-linked GHC?  Whereas `pkgsStatic.haskell.packages.integer-simple.ghc8104.hello` is using a musl-enabled dynamically linked compiler to build a static library?

`pkgsStatic` is cross compiled, so the compiler derivation is `pkgsStatic.buildPackages.haskell.compiler.ghc8104` which is neither statically linked nor uses musl at all.

> What is this logic needed for? Why can't we just use ghc8102BinaryMinimal for everything? I would think that the boot GHC doesn't make a big difference on the resulting GHC (as long as the boot GHC has some minimal functionality), but maybe this is incorrect?

AFAIK this is mostly historically baggage. GHC's build system doesn't like to be reverse bootstrapped, so compiling 8.8.4 with 8.10.2 would normally fail. However at some point there were problems with the binary 8.6.5 on some platforms which lead to 8.10.2 being used and a patch introduced which allowed reverse bootstrapping. The condition was apparently introduced to [avoid a full rebuild at the time](https://github.com/NixOS/nixpkgs/pull/129289#discussion_r663970655).

Since reverse bootstrapping works well enough, I'd suggest we use 8.10.2 for everything in the future, so we can remove `ghc865Binary` which is a derivation of inferior quality as opposed to `ghc8102Binary` at this point.
