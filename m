From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.glualint: init at 1.24.3
Date: Wed, 07 Jun 2023 13:52:30 +0000
Message-ID: <233112.c1580871378@nixpkgs.nixlore.dev>
In-Reply-To: <233112@nixpkgs.nixlore.dev>
References: <233112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233112#issuecomment-1580871378
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! I see one of the marked broken dependencies is `uuagc-cabal`. This package builds on the latest `haskell-updates` branch commit though:

On commit: 3620f98a2a10312d1839f78a38b2b1382184b9ff
On x86_64-linux

```
nix-repl> :b haskell.lib.markUnbroken haskellPackages.uuagc-cabal

This derivation produced the following outputs:
  doc -> /nix/store/iz9bw3xw6iacgpjcdy9xgvf3f6hffxqi-uuagc-cabal-1.3.0.0-doc
  out -> /nix/store/lmy8v1jpaxyj6b6ba6x86qkyy5m4z58d-uuagc-cabal-1.3.0.0
```

I know this package was incompatible with GHC 9.2 and 9.4, but that was fixed in version 1.3.0.0. Would it be possible to unmark this package as broken?

---

Another package marked broken is `uuagc` itself, but it fails to build due to a build error in `vector`, but it had the same problem as `uuagc-cabal`, and also has it fixed in the latest version.
