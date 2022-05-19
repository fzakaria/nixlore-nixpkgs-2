From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] lib/types.nix: listOf.check needs to check the elements
Date: Thu, 19 May 2022 03:21:34 +0000
Message-ID: <173568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173568
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Prior to this commit, the `check` method in the `listOf` type in `lib/types.nix` would accept *any* list, even if the list was not in fact a "list of" the specified type.  This meant that for checking purposes, `listOf bool` and `listOf int` were the same thing.

This commit fixes that problem.

If the behavior above was in fact deliberate (which I would find surprising), please explain the reasoning to me and I will amend this commit to instead insert a comment explaining why this is the case.

This PR also makes a minor adjustment to the type declaration for `meta.license`.  Previously this field could be a list of `license`s or a list of `str`, but not a heterogeneous list with some `license`s and some `str`s.  Since many packages are in fact using heterogeneous mixed lists of `license`-and-`str`, and the old `types.nix` wasn't checking the old type declaration, I have [updated the declaration](https://github.com/NixOS/nixpkgs/pull/173568/files#diff-8d6de52a69f8de7972d373a09d7a0747f88017b71242cd7bc241d61dd431101dR228) to agree with the current usage.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/173568
base-commit: 4aca02bc589d39c428df0714d6ca3019d41deceb
