From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] `lib.lists.{findFirstIndex,commonPrefix}`: init
Date: Fri, 14 Jul 2023 17:33:04 +0000
Message-ID: <243520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243520
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Adds two new functions:
- `lib.lists.findFirstIndex :: (a -> bool) -> Any -> [a] -> (Int | Any)`: Find the first index in the list matching the specified predicate or return a default if no such element exists.
  ```nix
  lib.lists.findFirstIndex (x: x > 3) null [ 0 6 4 ]
  -> 1
  ```
- `lib.lists.commonPrefix :: [ a ] -> [ a ] -> [ a ]`: The common prefix of two lists:
  ```nix
  lib.lists.commonPrefix [ 1 2 3 4 ] [ 1 2 4 8 ]
  -> [ 1 2 ]
  ```

This is distantly part of the [path library effort](https://github.com/NixOS/nixpkgs/issues/210426), in order to be able to work with lists of path components. Relates to https://github.com/NixOS/nixpkgs/pull/243511

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

###### Things done
- [x] Docs
- [x] Tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/243520
base-commit: 5715a24aed375e171945073cfe5b205644056fca
