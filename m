From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell.compiler.ghc984Binary: enable strictDeps
Date: Sun, 13 Dec 2026 20:32:21 +0000
Message-ID: <602007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602007
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables strictDeps for haskell.compiler.ghc984Binary and adds bashNonInteractive to its buildInputs, because patchShebangs rewrites the shebangs of installed scripts using only host inputs (buildInputs).  This rebuilds the GHC compilers bootstrapped from it and every Haskell package.  Built on x86_64-linux, aarch64-linux and aarch64-darwin; the outputs have the same files, references and shebangs as before.  Related: #205690.

Build evidence: tree 478c8314389e plus the diffs of this series, each output compared with the cached build of 478c8314389e (files, references, shebangs), in runner-sandbox run 49025101777 <https://github.com/yzhou216/runner-sandbox/actions/runs/49025101777>.  This branch is on haskell-updates bfa122a07a44, where pkgs/development/compilers/ghc/9.8.4-binary.nix is unchanged since 478c8314389e.

- x86_64-linux: haskell.compiler.ghc9103, haskell.compiler.ghc984Binary.
- aarch64-linux: haskell.compiler.ghc984Binary; not built: haskell.compiler.ghc9103.
- aarch64-darwin: haskell.compiler.ghc984Binary; not built: haskell.compiler.ghc9103.
- Verdicts: 4 same, 0 intended, 0 ok (rows are attr and system pairs).
- haskell.compiler.ghc9103, bootstrapped from ghc984Binary, was built on x86_64-linux.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602007
base-commit: bfa122a07a44ea726db7442334d3d1e62633bfde
