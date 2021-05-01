From: "heavyrain266" <heavyrain266@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "river: refactor"
Date: Sat, 01 May 2021 16:22:14 +0000
Message-ID: <121405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121405
X-GitHub-Login: heavyrain266
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#121357

Why revert?
- Originally packages in header are sorted by phases for easier dependency management (by libs etc.)
- Run hooks in prebuild gives me segfault locally (tested on NixOS and kiss linux with nix)
- No needed for super long description about design goals copied straight from project's readmie
- Derivation was built twice because of `zig build` in preBuild phase
- Looks like previous commiter doesn't know anything about zig and it's build system

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121405
base-commit: 17af7a98d2e7dfdfdae5292b8dbd7bab28eeaf8d
