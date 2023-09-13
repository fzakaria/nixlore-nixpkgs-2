From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Replace `sha256` with `hash` in documentation and `all-packages.nix`
Date: Wed, 13 Sep 2023 14:49:52 +0000
Message-ID: <254967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254967
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- Add a new `sha256-to-SRI.py` maintainer script, which is both useable as a library, or as an executable which attempts to replace `sha256` attributes with `hash` ones.

- Replace deprecated uses of `sha256` with `hash` in the documentation: both nixpkgs', NixOS', and comments under `lib/`.

  Remaining occurences of `sha256` under `doc/` are in the context of functions which do not yet accept `hash` parameters:
  - BEAM, Dart, and Coq language frameworks;
  - Docker image builder.

- Replace uses of `sha256` with `hash` in `all-packages.nix`


## Things done

- [x] Ran `mypy` on the new maintainer script
- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/254967
base-commit: c3772a501fe1b4c1e0aed7da11a56676f261a262
