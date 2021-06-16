From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal2nix: wrap with runtime dependencies
Date: Wed, 16 Jun 2021 17:26:10 +0000
Message-ID: <127107.c862568479@nixpkgs.nixlore.dev>
In-Reply-To: <127107@nixpkgs.nixlore.dev>
References: <127107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127107#issuecomment-862568479
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`callCabal2nix` actually uses `buildPackages.cabal2nix-unwrapped` which makes quite a bit of sense, i. e. it should *never* call `nix` or `nix-prefetch-*` in the context its called.

I think I'll rework this PR.
