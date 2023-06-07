From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.glualint: init at 1.24.3
Date: Wed, 07 Jun 2023 14:18:44 +0000
Message-ID: <233112.c1580917895@nixpkgs.nixlore.dev>
In-Reply-To: <233112@nixpkgs.nixlore.dev>
References: <233112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233112#issuecomment-1580917895
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:

```
nix-repl> :b (haskellPackages.extend (final: previous: {uuagc-cabal = haskell.lib.markUnbroken previous.uuagc-cabal; vector = haskell.lib.dontCheck previous.vector; aeson = haskell.lib.dontCheck previous.aeson;})).glualint

This derivation produced the following outputs:
  doc -> /nix/store/5f7q9cw1ih6fim96gy6ljwdz1d24fabl-glualint-1.24.6-doc
  out -> /nix/store/1vd5yw7vks0zzhq7hcxbi6i6bfxr3f4f-glualint-1.24.6
```

Glualint builds if I simply mark `uuagc-cabal` as unbroken, and disable tests for `vector` and `aeson`. Assuming `vector` and `aeson` get their own love somewhere, I think it's safe to say `glualint` will build when the broken flag for `uuagc-cabal` is removed :+1:
