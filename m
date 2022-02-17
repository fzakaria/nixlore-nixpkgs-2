From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/types: Introduce types.unconditional
Date: Thu, 17 Feb 2022 17:41:29 +0000
Message-ID: <160491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160491
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Introduce `types.unconditional <elemType>` as a type, which when used as e.g. `attrsOf (unconditional str)` can replace `lazyAttrsOf str`. This type ensures that conditional `mkIf` definitions can't influence whether the option is defined or not, and therefore make the attribute set values be evaluated lazily. This notably also works with `listOf (unconditional str)`, making the list elements evaluated lazily, which was not possible before.

Split off from https://github.com/NixOS/nixpkgs/pull/132448

###### Things done

- [x] Write and run tests
- [x] Write docs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/160491
base-commit: ea517b2af5dccac285b6633425f45f18bf53976a
