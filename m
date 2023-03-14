From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lib.strings: Prevent paths as inputs in some functions
Date: Tue, 14 Mar 2023 19:18:54 +0000
Message-ID: <221204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221204
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Some functions in `lib.strings` could lead to unexpected results when path data types are passed. This is confusing with `lib.path` now existing and [being extended](https://github.com/NixOS/nixpkgs/issues/210426).

```
# Always returns false
nix-repl> lib.strings.hasPrefix ./lib ./lib
false

# No point, since absolute paths are always normalised, normalizePath is explicitly only useful for strings
nix-repl> lib.strings.normalizePath ./lib
"/nix/store/6d499zmgypxx73c7gdm3b36mkxy21iis-lib"
```

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

---
GitHub: https://github.com/NixOS/nixpkgs/pull/221204
base-commit: 442b794230989a9dedfcdfbe6a0b1d4e1c13dea7
