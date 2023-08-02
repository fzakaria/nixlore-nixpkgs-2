From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc*Binary: make sure meta can always be evaluated
Date: Wed, 02 Aug 2023 15:46:35 +0000
Message-ID: <246805.c1662460366@nixpkgs.nixlore.dev>
In-Reply-To: <246805@nixpkgs.nixlore.dev>
References: <246805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246805#issuecomment-1662460366
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testable using `lib.mapAttrs (_: lib.meta.availableOn stdenv.buildPlatform) (lib.filterAttrs (n: _: lib.hasInfix "Binary" n) haskell.compiler)`
