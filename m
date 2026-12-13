From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] libcamera, taglib, netpbm, freeglut and 1 more: fix shebangs and enable strictDeps
Date: Sun, 13 Dec 2026 20:17:09 +0000
Message-ID: <601995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601995
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds bashNonInteractive to buildInputs of libcamera (bin/libcamerify) and netpbm (bin/ppmquant and the other shell scripts), and perl to buildInputs of gd (bin/bdftogd), because patchShebangs rewrites the shebangs of installed scripts using only host inputs (buildInputs).  Patches bin/taglib-config with `patchShebangs --build`, because it runs on the build platform.  Enables strictDeps for freeglut, which only gains the attribute.  Built on x86_64-linux, aarch64-linux and aarch64-darwin.  Related: #205690.

Packages: libcamera, taglib, netpbm, freeglut, gd.

Build evidence: tree 478c8314389e plus the diffs of this series, each output compared with the cached build of 478c8314389e (files, references, shebangs), in runner-sandbox runs 49025101777 <https://github.com/yzhou216/runner-sandbox/actions/runs/49025101777> and 49093899275 <https://github.com/yzhou216/runner-sandbox/actions/runs/49093899275>.  This branch is on staging 2f96f4c08df8.  Since 478c8314389e, staging changed taglib 2.2.1 to 2.3.2; the series hunks apply without conflict.

- x86_64-linux: ario, freeglut, gd, graphviz, graphviz-nox, img2pdf, libcamera, libglut, netpbm, php, pipewire, taglib.
- aarch64-linux: ario, freeglut, gd, graphviz, graphviz-nox, img2pdf, libcamera, libglut, netpbm, php, pipewire, taglib.
- aarch64-darwin: ario, freeglut, gd, graphviz, graphviz-nox, img2pdf, netpbm, php, taglib; not available: libcamera, pipewire, libglut.
- Verdicts: 22 same, 11 intended, 0 ok (rows are attr and system pairs).
- gd: bin/bdftogd shebang now points at the store perl instead of /usr/bin/perl.
- libcamera: bin/libcamerify shebang now points at the store bash.
- netpbm: 19 shell scripts in bin now point at the store bash.
- taglib: bin/taglib-config shebang now points at the store bash (patchShebangs --build).
- graphviz and graphviz-nox were rebuilt on the gd change in run 49093899275 and are the same.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/601995
base-commit: 2f96f4c08df8b39f8d10b88752c500576f8496cc
