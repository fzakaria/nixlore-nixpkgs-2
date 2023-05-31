From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/33] lib/tests/triples.nix: add test suite and fix our parser so it passes
Date: Wed, 31 May 2023 16:53:48 +0000
Message-ID: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As promised; sorry it took so long.  Probably best reviewed one commit at a time.

Closes NixOS/nixpkgs#165836

Closes NixOS/nixpkgs#230160

###### Description of changes

This PR adds `lib/tests/triples.nix`, which exhaustively tests that our platform triple parse-then-unparse roundtrip agrees with `gnu-config` for all inputs that it accepts (it may -- and does -- reject triples which `gnu-config` accepts).

This PR also includes the commits needed in order to get the test suite to *pass*.

There are only two major exceptions in nixpkgs to agreement with `gnu-config` -- these are triples which we accept but `gnu-config` rejects:

1. `vc4-elf` (for `vc4-{gcc,binutils}`, reverse engineered fork for broadcom's gpu)
2. ~`javascript-unknown-ghcjs` (for `ghc`)~ fixed upstream 6c78704d542cebfb56d17474fe9f8395e9defb94

There is one minor exception: we canonicalize `""-linux` to `unknown-linux` rather than `pc-linux` as `gnu-config` does in some cases.


###### Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

CC: @sternenseemann @alyssais @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/pull/235230
base-commit: b9dbec027921b9b8fbf993a4b905af809763058c
