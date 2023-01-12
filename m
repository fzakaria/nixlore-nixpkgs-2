From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Thu, 12 Jan 2023 21:00:08 +0000
Message-ID: <210423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Adds two new path library functions:
- `lib.path.hasPrefix :: Path -> Path -> Bool`: Whether the second path is a prefix of the first path, or equal to it:
  ```nix
  lib.path.hasPrefix ./. ./lib
  -> true
  ```
- `lib.path.removePrefix :: Path -> Path -> String`: Remove a first prefix path from a second path, the result is a normalised subpath string, see [`lib.path.subpath.normalise`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.path.subpath.normalise):
  ```nix
  lib.path.removePrefix ./. ./lib
  -> "./lib"
  ```

This relates to other work in [the path library effort](https://github.com/NixOS/nixpkgs/issues/210426).
This PR depended on https://github.com/NixOS/nixpkgs/pull/221204, which is now merged.

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles: 

###### Things done
- [x] Wrote docs
- [x] Wrote tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/210423
base-commit: 42c8e4dd18002f20fc8a5507cdaea59ecc581072
