From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Sun, 23 Jul 2023 09:46:57 +0000
Message-ID: <243619.c1646795852@nixpkgs.nixlore.dev>
In-Reply-To: <243619@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#issuecomment-1646795852
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to have Hydra cross-compile GHC for all platforms?

It could potentially simplify bootstrapping on unsupported platforms by substituting the derivation instead of having to manually build it on a supported platform, copy the closure to the host, and write some rather elaborate code to convince Nixpkgs to use it as a boot compiler.

In fact, we could even configure Nixpkgs to do so by default on unsupported platforms, so that users can just `nix-shell -p ghc` and get a working compiler.
