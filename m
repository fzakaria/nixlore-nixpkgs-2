From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python310Packages.cnvkit: Change to use pytest and build on current master
Date: Wed, 10 May 2023 17:31:27 +0000
Message-ID: <231118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231118
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

python310Packages.cnvkit: Change to use pytest
python310Packages.pomegranate: 0.14.8 -> 1.0.0 (Major breaking change)
~~python310Packages.pysam: 0.20.0 -> 0.21.0 (Bumped version and changed the test suite to use `pytestCheckHook`. Also enabled previously disabled tests.)~~ (Separated out into its own commit)
python310Packages.apricot-select: init (New dependency of pomegranate)

`cnvkit` needs to be updated to use `pomegranate`'s new functionality since the new version is a breaking change. See https://github.com/etal/cnvkit/issues/815 for the first report of the same.

`pomegranate` has some tests disabled. The test suite did not pass on Fedora either for me, so I assume this is a test suite issue.

`apricot-select` is a new dependency of `pomegranate` after the bump to 1.0.0.

Some packages do not build on python 3.11 due to their dependencies not building (specifically the current versions of `numba` and `tensorboard`)

nixpkgs-review output:
```
1 package added:
python310Packages.apricot-select (init at 0.6.1)

9 packages updated:
deepTools python3.10-cnvkit python3.10-htseq python310Packages.pomegranate (0.14.8 → 1.0.0) python310Packages.pysam (0.20.0 → 0.21.0) python3.11-htseq python311Packages.pysam (0.20.0 → 0.21.0) tebreak truvari

2 packages removed:
python3.11-cnvkit (†0.9.10) python3.11-pomegranate (†0.14.8)

20 packages built:
deeptools deeptools.dist python310Packages.apricot-select python310Packages.apricot-select.dist python310Packages.cnvkit python310Packages.cnvkit.dist python310Packages.htseq python310Packages.htseq.dist python310Packages.pomegranate python310Packages.pomegranate.dist python310Packages.pysam python310Packages.pysam.dist python311Packages.htseq python311Packages.htseq.dist python311Packages.pysam python311Packages.pysam.dist tebreak tebreak.dist truvari truvari.dist
```
###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/231118
base-commit: 3b5bb2461c5be841ed13a384a3c5405288b12653
