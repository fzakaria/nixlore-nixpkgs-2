From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.{ghcWithPackages, ghcWithHoogle}: make overrideable
Date: Mon, 24 Jan 2022 20:25:17 +0000
Message-ID: <146770.c1020515305@nixpkgs.nixlore.dev>
In-Reply-To: <146770@nixpkgs.nixlore.dev>
References: <146770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146770#issuecomment-1020515305
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overriding was already possible before this PR with the slightly different
```nix
(haskellPackages.ghcWithPackages (ps: with ps; [mtl])).override { withLLVM = true; }
```
Now this is broken. Sigh...

@sternenseemann please update https://haskell4nix.readthedocs.io/frequently-asked-questions.html#how-to-get-an-environment-with-ghc-and-llvm as well (on Github at https://github.com/NixOS/cabal2nix/tree/master/doc)
