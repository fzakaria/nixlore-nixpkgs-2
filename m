From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] treewide: mostly noop: refer to `src.name` or similar in `sourceRoot` where appropriate
Date: Tue, 25 Jul 2023 14:02:20 +0000
Message-ID: <245388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245388
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This replaces all the uses of `sourceRoot = "source";`, `sourceRoot = "source/subdir";`, and similar in package derivations that use the default `unpackPhase` with `sourceRoot = src.name`, `sourceRoot = "${src.name}/subdir";` and similar.

It also fixes `sourceRoot` and `setSourceRoot` description in the docs to match the implementation, and deprecates the old usage in release notes.

The primary motivation for this change is to make #49862 (or its reverse) trivial to implement.

###### Things done

It's a mostly noop change except for the changes to documentation (which cause `nixos-install-tools` to be rebuilt).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/245388
base-commit: 7e28249263123b2adf7cefdd9cf4e4b45010f091
