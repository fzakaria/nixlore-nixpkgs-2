From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/systems/parse.nix: mkSkeletonFromList: improve readability
Date: Sun, 10 Jul 2022 10:29:33 +0000
Message-ID: <180964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180964
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Motivation

The main purpose of this PR is to make the basis for `mkSkeletonFromList`'s decision between `cpu-kernel-libcabi` vs `cpu-vendor-os` clear, without changing its behavior.  The existing code obscures this decision behind a sequence of prioritized matches (i.e. `if-then`) which jump around between different coordinates.

Two side benefits of this PR:

1. It makes the root cause of #165836 obvious: we are missing a case for `cpu-vendor-libcabi`.  This is why nixpkgs stumbles over `*-none-*`.

2. It illuminates some very weird corner cases in the existing logic, like `*-${vendor}-ghcjs` overriding the `vendor` field, and `mingw32` being transformed into `windows` in some cases.

### Instructions for verifying no behavior change
```
curl -L https://raw.githubusercontent.com/amjoseph-nixpkgs/nixpkgs/a9595374806477c40eab88acbc06ca7d641364ea/lib/systems/test.nix > lib/systems/test.nix
nix eval --raw -f lib/systems/test.nix | egrep -ve '-apple-(mingw32|eabi|elf|ghcjs)' > after
git switch --detach origin/master
nix eval --raw -f lib/systems/test.nix | egrep -ve '-apple-(mingw32|eabi|elf|ghcjs)' > before
diff -u before after
```
The diff should produce no output.  You should verify that the `*-apple-*` tuples removed by the `egrep -v` filters are nonsensical (changing the behavior in these nonsensical cases allowed simplification -- see below for details).  Here is how [`lib/systems/test.nix`](https://github.com/amjoseph-nixpkgs/nixpkgs/blob/a9595374806477c40eab88acbc06ca7d641364ea/lib/systems/test.nix) was created:

1. Copy-and-paste of the old (unsimplified) version of `mkSkeletonFromList`
2. Comment it out
3. Form a list consisting of one or more attrsets for each possible coordinate value which could participate in triggering each of the `if` clauses in the original code
4. Append "default values" for each of the three coordinates.
5. Run `mkSkeletonFromList` on the `cartesianProductOfSets` of the attrsets.

Note that if `vendor` is missing from the return value of `mkSkeletonFromList`, [`lib/systems/test.nix` will set `vendor="unknown"`](https://github.com/amjoseph-nixpkgs/nixpkgs/blob/1682f2b5a896e4a26edd9844dddc184d897ab4d4/lib/systems/test.nix#L84)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/180964
base-commit: 4f34f4a8633e1f63c1c18c370d63589527f4afd5
