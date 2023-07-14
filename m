From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] `lib.lists.{hasPrefix,removePrefix}`: init
Date: Fri, 14 Jul 2023 16:22:01 +0000
Message-ID: <243511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243511
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Adds two new functions:
- `lib.lists.hasPrefix :: [ a ] -> [ a ] -> bool`: Whether the first list is a prefix of the second list:
  ```nix
  lib.lists.hasPrefix [ 1 2 ] [ 1 2 3 4 ]
  -> true
  ```
- `lib.lists.removePrefix :: [ a ] -> [ a ] -> [ a ]`: Remove the first list as a prefix from the second list, erroring if it's not a prefix:
  ```nix
  lib.lists.removePrefix [ 1 2 ] [ 1 2 3 4 ]
  -> [ 3 4 ]
  lib.lists.removePrefix [ 1 2 ] [ 3 4 ]
  -> <error>
  ```
This is distantly part of the [path library effort](https://github.com/NixOS/nixpkgs/issues/210426), in order to be able to work with lists of path components.

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

###### Things done
- [x] Docs
- [x] Tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/243511
base-commit: af59b3fb98ba6c3868522a3bc1c13388c09163ab
