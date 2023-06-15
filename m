From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] gcc: use standard builder instead of custom builder.sh
Date: Thu, 15 Jun 2023 03:07:39 +0000
Message-ID: <237856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237856
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Please review the commits in this PR separately, ignoring whitespace**.

If you read them that way, most of them are trivial.  You can skip the first six commits, which are from this PR (merged to `master` but has not yet reached `staging`):

- https://github.com/NixOS/nixpkgs/pull/238154

##### Description of changes

This PR causes our gcc expressions (all 10 of them) to use the standard builder instead of their own custom `builder.sh`.

This PR deliberately does the minimum amount possible to achieve that, because it is likely to merge-conflict with almost any other PR which touches any version of GCC.  Most of the commits in this PR are simple, repeatable operations (like search and replace) to try to make it easier to rebase them past any conflicts.

Most of the benefits of this PR will be realized in future PRs (see the last few commits of https://github.com/NixOS/nixpkgs/pull/238069)


##### Future Benefits

- Right now changing even a single bit in `gcc/builder.sh` causes a mass rebuild of every package on every platform.  This is crazy.
  - I would like to do a significant amount of work on our cross-compilation scheme, and almost none of that work should trigger mass rebuilds or have to go through `staging`.
- Overriding build phases is painful with `builder.sh`; see the [gymnastics with "extra fixup phases"](https://github.com/NixOS/nixpkgs/blob/d403dd77cedc41b31bfe99564c08fdcfddcc05aa/pkgs/development/compilers/gcc/common/libgcc.nix#L17-L19) I had to add to `libgcc.nix`.  Those will go away.
- We're currently passing a ton of variables into the builder environment, many of which could be accessed directly by Nix conditionals.

And, ultimately the big long-term benefit:

- Stop maintaining 10 copies of everything, and risking subtle hard-to-notice bugs if one copy gets out of sync with the others.  Our `gcc` expression should look like our [`boost`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/boost/generic.nix) and [`nix`](https://github.com/NixOS/nixpkgs/blob/a056d3567cfa95b732d13a34347ae8babc3deb94/pkgs/tools/package-management/nix/common.nix#L164-L187) expressions, using `lib.versions` when it is necessary to set minimum versions for things like patch applicability or configure flags.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux `gcc48,gcc49,gcc6,gcc7,gcc8,gcc9,gcc10,gcc11,gcc12,gcc13`
  - [ ] aarch64-linux (cross from `x86_64-linux`): in progress
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes (or backporting 23.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237856
base-commit: ae6388356f777e8d1e8baa609e17f2b1aba51617
