From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Introduce `types.anything`
Date: Fri, 04 Sep 2020 13:33:10 +0000
Message-ID: <97119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97119
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This introduces the new type `types.anything`, which implements a safe and reasonable merge strategy if you don't care about the type. Specifically:
- It recursively merges attribute sets together
  - Except if it's string-coercible (aka, packages and co.), then only one definition is allowed
- It doesn't concatenate list values together (since list concatenation doesn't always make sense)
- If it's an atomic value (not a set or a list), all definitions must be equal
- It applies `mkIf`'s and co. for all values

This is in contrast with the often-used `types.attrs` and `types.unspecified`, which can be problematic because they don't adhere to above points. If both this PR and https://github.com/NixOS/nixpkgs/pull/97114 are merged, I can start deprecating those in favor of this one.

Note that the doc entry for this new type is intentionally kept small, because its behavior is very natural and doesn't need a special explanation.

Ping @rycee @roberth @Profpatsch

###### Things done

- [x] Wrote a doc entry for the new type
- [x] Wrote tests for the new type

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97119
base-commit: 4d111fdf397fc01d88ebfa3374e7977f85195f3c
