From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] python310Packages.paddleocr: init
Date: Tue, 15 Aug 2023 08:52:12 +0000
Message-ID: <249297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This pull request builds off #243583 in an attempt to get [PaddleOCR](https://github.com/PaddlePaddle/PaddleOCR) packaged. My understanding is that PaddleOCR can be used for multiple purposes:

1. It provides tooling for data scientists to *create OCR models*.
2. It provides an SDK for *running pre-created OCR models*.

My efforts have gone towards getting the *2nd* feature to work, and I haven't tested any of the functionality for the 1st. As it stands, this 2nd feature is working (on the CPU without CUDA):
```console
$ # Assuming you're in this nixpkgs fork:
$ NIXPKGS_ALLOW_INSECURE=1 nix-shell -I nixpkgs=. -p wget -p 'python310.withPackages (p: [p.paddleocr])'
$ wget https://media.makeameme.org/created/one-does-not-732d600cca.jpg
$ python
Python 3.10.12 (main, Jun  6 2023, 22:43:10) [GCC 12.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from paddleocr import PaddleOCR
>>> ocr = PaddleOCR(use_angle_cls=True, lang='en', show_log=False)
>>> ocr.ocr('./one-does-not-732d600cca.jpg', cls=True)
[[[[[80.0, 23.0], [518.0, 23.0], [518.0, 61.0], [80.0, 61.0]], ('ONEDOESNOTSIMPY', 0.953844428062439)], [[[78.0, 404.0], [518.0, 404.0], [518.0, 435.0], [78.0, 435.0]], ('MAKES OCR PRECISION 9O%', 0.9581981897354126)], [[[458.0, 441.0], [583.0, 443.0], [583.0, 458.0], [458.0, 456.0]], ('makeameme.org', 0.9980811476707458)]]]
```
## Remaining work

- [x] Collect feedback from nixpkgs community and improve the quality of this PR.
- [ ] Use `buildPythonApplication` instead of `buildPythonPackage` for `paddleocr` to ship executables.
- [x] Add CUDA support to `paddlepaddle` ([wip](https://github.com/Avaq/nixpkgs/compare/avaq/paddleocr...avaq/paddle-gpu)).
- [x] Add `aarch64-darwin` support to `paddlepaddle` ([wip](https://github.com/Avaq/nixpkgs/compare/avaq/paddleocr...avaq/paddlepaddle-darwin)).
- [ ] Wait for `imgaug` to be removed from PaddleOCR (https://github.com/PaddlePaddle/PaddleOCR/issues/10455), and remove my corresponding patch.
- [ ] Enable [support for `visualdl`](https://github.com/PaddlePaddle/PaddleOCR/blob/release/2.7/doc/doc_en/logging_en.md#visualdl), which is currently broken / not included. This involves packaging `visualdl` ([wip](https://github.com/Avaq/nixpkgs/compare/avaq/paddleocr...avaq/visualdl)).

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/249297
base-commit: fd1f73aaa2a8134c1cbdd2514aa648330cc9a645
