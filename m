From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] koreader: init at 2022.05.1 (built from source)
Date: Wed, 22 Jun 2022 11:13:20 +0000
Message-ID: <178557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178557
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Reviewers:** it will be easier to read this PR if you look at each commit individually, rather than smashed together the way the "Files Changed" tab shows them.

The first three commits are trivial; they are included because without them CI will fail.  The fourth commit renames the existing `koreader` expression to `koreader-bin` without any changes to it.  The fifth commit marks the `sourceProvenance` of `koreader-bin`.

The sixth commit is where all the interesting stuff is.

Two utility functions, `mapAttrsToConcatStringSep` and `buildLuaRock`, near the top of the file are likely to be useful outside of this particular package.  They have comments suggesting they might be moved elsewhere.  I prefer to do that in separate PRs following this one.

Ancestral WIP-draft was https://github.com/NixOS/nixpkgs/pull/178320

###### Description of changes

This expression (`koreader/src.nix`) builds koreader from source.

The previous koreader expression has been renamed `koreader-bin` as suggested by @AndersonTorres, and has been moved to koreader/bin.nix.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178557
base-commit: 904d7aa7ed9112f9240f2b602cc0e392837b1482
