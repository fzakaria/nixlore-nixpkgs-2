From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] fetchpatch: add `relative`
Date: Tue, 22 Mar 2022 20:56:18 +0000
Message-ID: <165327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165327
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows restricting patches to a specific subdirectory, à la `git diff --relative=subdir`.

This cannot be done (cleanly) currently because the `includes` logic happens *after* `stripLen` is applied, so we can't match on `subdir/*`. This change adds a `preIncludes` argument to make this possible, as well as a `relative` meta-argument that takes the name of a subdirectory and sets `preIncludes`, `stripLen` and `extraPrefix` accordingly.

(I turned `meta.broken` into assertions as it seems cleaner (https://github.com/NixOS/nixpkgs/pull/43538#pullrequestreview-137262799).)

As a proof of concept, I changed every instance of `fetchpatch { stripLen > 0; includes = [ ... ]; }` in nixpkgs (checked by adding a `builtins.trace` and evaluating everything) to use `relative` instead. This changes some hashes because (besides the conversion to SRI) previously people would use `stripLen` to transform `a/subdir/file` into `subdir/file`, while with `relative` you get `a/file` instead.

There might be more applications in the haskell-updates branch, and in fact the whole motivation for this was https://github.com/NixOS/nixpkgs/pull/165014#issuecomment-1075030620.

### Example

```nix
fetchpatch {
  url = "https://github.com/lambdabot/lambdabot/pull/204.patch";
  relative = "lambdabot-core";
  sha256 = "...";
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/165327
base-commit: c65d0615019209f72feb2d81b77a0d0c5a3f0f1a
