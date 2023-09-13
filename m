From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] `lib.fileset.union`, `lib.fileset.unions`: init
Date: Wed, 13 Sep 2023 21:42:29 +0000
Message-ID: <255025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255025
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is another split off from the [file set combinators PR](https://github.com/NixOS/nixpkgs/pull/222981), based on top of the already-merged [`lib.fileset.toSource`](https://github.com/NixOS/nixpkgs/pull/245623) and fileset infrastructure.

This adds two new functions, allowing the creation of [unions](https://en.wikipedia.org/wiki/Union_(set_theory)) of file sets:

```nix
lib.fileset.toSource {
  root = ./.;
  # Includes ./Makefile and recursively all files in ./src
  fileset = lib.fileset.union
    ./Makefile
    ./src;
}

lib.fileset.toSource {
  # Needed to be able to include a file from the parent directory
  root = ./..;
  # unions takes a list instead, only the given paths are included, nothing else
  fileset = lib.fileset.unions [
    ./Makefile
    ./src
    # Also include a file from the parent directory
    ../LICENSE
  ];
}
```

Comparatively, doing this correctly using the existing `lib.sources` functions is notoriously difficult.

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done
- [x] Implementation
  - [x] Tested
  - [x] Commented
  - [x] Benchmarked
- [x] Added user documentation
- [x] Updated other relevant documentation

---
GitHub: https://github.com/NixOS/nixpkgs/pull/255025
base-commit: 7f4576050458ca26a6b936b66fc572d8b8028c92
