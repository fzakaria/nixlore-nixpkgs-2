From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] `lib.lists.foldl'`: Make stricter, tests and docs
Date: Thu, 21 Sep 2023 17:38:28 +0000
Message-ID: <256544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256544
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Makes `lib.lists.foldl'` always evaluate its accumulator argument before starting the iteration.

Before:
```
nix-repl> builtins.foldl' (acc: el: el) (throw "evaluated") [ 1 ]         
1
```

After:
```
nix-repl> foldl' (acc: el: el) (throw "evaluated") [ 1 ]          
error: evaluated
```

This is technically a backwards-incompatible change, which is why it needs to be done in Nixpkgs and not Nix itself, see https://github.com/NixOS/nix/pull/7158.

In practice, the chance of this actually causing issues for anybody are slim. In fact, Haskell [accidentally did the same](https://gitlab.haskell.org/ghc/ghc/-/issues/12173) in 2015, and nobody seems to have a problem with it, despite there being many more users.

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done
- [x] Wrote an entry in the backwards-incompatible changes section in the release notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/256544
base-commit: 647a8a5b57c49253a56af4a282e98f0c8efaa20d
