From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ecl, lisp-modules: support strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 20:11:03 +0000
Message-ID: <601991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601991
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables strictDeps and structuredAttrs for ecl and patches bin/ecl-config with `patchShebangs --build`, because that script runs on the build platform.  Fixes the lisp-modules builders under structuredAttrs, which does not export attributes as environment variables: the build phases now pass `systems` to builder.lisp explicitly, and the setup hook reads propagatedBuildInputs with `concatTo` instead of as a scalar.  Built on x86_64-linux, aarch64-linux and aarch64-darwin; the outputs have the same files, references and shebangs as before.  Related: #205690.

Build evidence: tree 478c8314389e plus the diffs of this series, each output compared with the cached build of 478c8314389e (files, references, shebangs), in runner-sandbox run 49025101777 <https://github.com/yzhou216/runner-sandbox/actions/runs/49025101777>.  This branch is on staging 2f96f4c08df8.

- x86_64-linux: ecl, ecl.pkgs.alexandria, maxima-ecl, sbcl, sbclPackages.alexandria, sbclPackages.cffi, sbclPackages.cl-ppcre.
- aarch64-linux: ecl, ecl.pkgs.alexandria, maxima-ecl, sbcl, sbclPackages.alexandria, sbclPackages.cffi, sbclPackages.cl-ppcre.
- aarch64-darwin: ecl, ecl.pkgs.alexandria, maxima-ecl, sbcl, sbclPackages.alexandria, sbclPackages.cffi, sbclPackages.cl-ppcre.
- Verdicts: 21 same, 0 intended, 0 ok (rows are attr and system pairs).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/601991
base-commit: 2f96f4c08df8b39f8d10b88752c500576f8496cc
