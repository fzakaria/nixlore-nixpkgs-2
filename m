From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] minimal-bootstrap.gcc46-cxx: sort libtool archive members,minimal-bootstrap.python: set SOURCE_DATE_EPOCH,minimal-bootstrap.bash: fix the pipe size
Date: Sun, 13 Dec 2026 04:53:45 +0000
Message-ID: <601679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601679
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes three minimal-bootstrap derivations reproducible.  `nix build --rebuild` of every derivation of `minimal-bootstrap.test` on x86_64-linux found differences only in these.

- `gcc46-cxx`: libtool 2.2.7a archives the members of `libstdc++.a` in the order `find` lists them.  The list is now sorted, as in libtool 2.4.
- `python`: the build information embeds `__DATE__` and `__TIME__`.  `SOURCE_DATE_EPOCH` is now set to 315532800, the value stdenv uses.
- `bash`: the bash 2.05b build shell returns from a pipeline when its last command exits, so `psize.sh` can read the result before `psize.aux` writes it and falls back to 512.  `PIPESIZE` is now 65536, what the probe prints when it succeeds.

Each fixed derivation rebuilds bit-identically, and all 81 changed derivations of `minimal-bootstrap.test` build and rebuild identically (runs 49045187479, 49012559248 and 49045187567, <https://github.com/yzhou216/runner-sandbox/tree/minimal-bootstrap/2026-12-12-reproducibility-fixes>).  The stdenv of x86_64-linux and i686-linux rebuilds; no other platform's does.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/601679
base-commit: c2a0a98733d76a03cd26691f4d1545d21c4e1ed4
