From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] make-derivation.nix: allow equality-test of meta-check-failing derivations
Date: Sat, 28 Jan 2023 07:30:22 +0000
Message-ID: <213096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213096
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This allows checking the equality of derivations whose meta-checks fail.

A `throw` still occurs if you try to instantiate or build a meta-check-failing derivation, or a derivation which uses such a derivation as an `inputDrv`.

This PR is a more general fix for the issue that #212832 solves; both of them result in the following no longer incorrectly failing:
```
nix-instantiate -A pkgsCross.x86_64-freebsd.__splicedPackages.docutils.__spliced.buildHost
```
#212832 also cleans up some really hard-to-read expressions in `interpreters/python`, so this is not a replacement for it.  However this PR will prevent similar problems from arising in the future.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] powerpc64le-linux
  - [ ] aarch64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/213096
base-commit: 05244906b26be69d75bc1cec9490ca0a36aaa87e
