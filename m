From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/21] source combinators: extend, trace, cutAt, focusAt and more
Date: Fri, 05 Feb 2021 23:28:48 +0000
Message-ID: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

_Improve usability of `lib.sources`, specifically_

 - Extend the capabilities of `lib.sources`, primarily:
   - `extend` to construct sources from pre-existing sources in related directories
   - allow a source to point to a subpath inside the generated store path
 - Add documentation.
 - Add tests.

Refactor `cleanSourceWith` to operate on a simple internal representation, in preparation for new combinators to be added later.

I've discussed a union-like combinator [here before.](https://github.com/NixOS/nixpkgs/pull/56985#pullrequestreview-551210415)

`extend` combines naturally with the [`subDir`](https://github.com/input-output-hk/haskell.nix/blob/master/lib/clean-source-with.nix#L34-L36) feature in the `haskell.nix` library. This became `subpath`. `includeSiblings` was replaced by `cutAt` and/or `extend`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] nix-build lib/tests/release.nix, also run by ofborg ~Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112083
base-commit: 4826d60ba2724b0e9f56438ae0394424e32efc6a
