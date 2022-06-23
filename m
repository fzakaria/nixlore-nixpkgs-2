From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Thu, 23 Jun 2022 11:43:22 +0000
Message-ID: <178717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The new builder takes a list `paths` instead of a single path, and print their closure to a file. It would be helpful when building a container image from a list of
packages. See https://github.com/NixOS/nixpkgs/issues/177908#issuecomment-1160624616 .

I have prepared two versions of implementation, both of which tries to merge the result of `writeReferencesToFile` on each derivation:

1.  Merge into a Bash associative array with the out-path hashes as the keys, and sort the keys lexicographically with the `sort` command. Time complexity: $O(N \log N)$, I/O time complexity $O(N)$, where $N$ is the total number of references. (https://github.com/ShamrockLee/nixpkgs/blob/write-multiple-references-dict/pkgs/build-support/trivial-builders.nix#L671=)
2.  Merge using the merge-sorted-arrays algorithm given that the results of `writeReferencesToFile` are sorted. Time complexity: $O(mN)$, I/O time complexity: $O(N)$, where $m$ is the length of `paths` and $N$ is the total number of references. (https://github.com/ShamrockLee/nixpkgs/blob/write-multiple-references-merge/pkgs/build-support/trivial-builders.nix#L671=)

This PR adopts the first implementation, since the code is shorter and more understandable.

Update:
@SomeoneSerge proposed the third approach: Write the path list with `writeText`, get its list of dependencies with `writeReferencesToFile` and then remove the line containing the store path of the path list derivation. Just re-implement this PR following this approach.

Update:
Use the new `exportReferencesGraph` interface with `__structuredAttrs = true;` and parse `.attrs.json` with `jq`.

~~The test cases of `writeReference*` builders doesn't run (#204456), blocking the test case adding for this new builder.~~

Update:

The test that makes sure the equivalence between the `writeMultipleReferencesToFile [ path1 path2 ... ]` and `nix-store --query --references outPath1 outPath2 ...` is added to the NixOS test `tests.trivial-builders.references`.

Add two package tests:
* `tests.trivial-builders.writeMultipleReferencesToFile-single` ensure the equivalence between `writeMultipleReferencesToFile [ path ]` and `writeReferencesToFile path`.
* `tests.trivial-builders.writeMultipleReferencesToFile-mixed` ensures that the content of the result derivation of `writeMultipleReferencesToFile [ path1 path2 ... ]` is the unique collection of that of (`writeReferencesToFile path1`, `writeReferencesToFile path2`, ...).

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
  - Content of files produced by by `pkgs.writeMultipleReferencesToFile [ pkgs.jupyter ]` and `pkgs.writeReferencesToFile pkgs.jupyter` is the same.
  - Content of files produced by by `pkgs.writeMultipleReferencesToFile [ pkgs.gcc pkgs.jupyter ]` and `pkgs.writeReferencesToFile [ pkgs.jupyter pkgs.gcc ]` is the same.
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178717
base-commit: ca00bc5e9419b97c1a11210f08f9338e6ba7515c
