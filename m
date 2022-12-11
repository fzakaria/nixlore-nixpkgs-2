From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] doc/lib-functions: remove warnings, add `versions`, `cli`
Date: Sun, 11 Dec 2022 16:12:31 +0000
Message-ID: <205643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205643
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the nixpkgs manual currently triggers a bunch of deprecation warnings, because every attribute in `lib` is evaluated to see if it's an attrset to generate locations for.

Instead, share the lib subsets to include in the documentation between `lib-function-docs` and `lib-function-locations` so they can coordinate.

I also wanted to add `modules` (the [upcoming](https://github.com/NixOS/nixpkgs/pull/204840) `lib.modules.typeCheck{,ing}` might especially be worth documenting) but there are several obstacles:
- that file contains many functions that are too internal to be exposed in the docs. Maybe they should actually be made local, or split into a different file if we don't want to break the API?
- `nixdoc` generates documentation for non-toplevel local functions like [`collectStructuredModules`](https://github.com/NixOS/nixpkgs/blob/99fed31f9da9265b6b608955610e4b72247e0dad/lib/modules.nix#L362-L387) (which then fail the build because they try to include location information that wasn't generated).

Fixes https://github.com/NixOS/nixpkgs/issues/116472

---
GitHub: https://github.com/NixOS/nixpkgs/pull/205643
base-commit: ff08a6db69ec9ed3baac80559c4070a492dea128
