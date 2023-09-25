From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] `lib.fileset`: Representation for empty file sets without a base path
Date: Mon, 25 Sep 2023 22:34:45 +0000
Message-ID: <257351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257351
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Changes the internal fileset structure to also be able to represent empty file sets without any base path. This can then be used as the return value of `unions []`.

Once the `lib.fileset.intersect` combinator from the [full WIP combinators](https://github.com/NixOS/nixpkgs/pull/222981) is added, this will also be suitable as a return value for e.g. `intersect /foo /bar`.

Notably the new empty singleton value is not exposed in the interface, because I don't know of any use case for it. It could be added later if a use case emerges.

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done
- [x] Added tests
- [x] Benchmarked (minor change, not significant)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/257351
base-commit: 042d50a96cf55880914d007946a8c8182c9a6a48
