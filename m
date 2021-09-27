From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [21.05 staging] astroid: 2.5.1 -> 2.5.3
Date: Mon, 27 Sep 2021 16:26:59 +0000
Message-ID: <139643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139643
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The build for astroid (with python 3.9) was broken.

Was looking at hydra and this seemed like low-hanging fruit. I tried building:

- python37Packages.pylint (+ astroid)
- python38Packages.pylint (+ astroid)
- python39Packages.pylint (+ astroid)
- some random leaf packages that mentioned astroid or pylint from python39Packages.

I didn't see any issues.

Should fix quite some hydra builds for release-21.05.

See commit message for some more info.

I chose to not bump this more than 2 patch revisions to reduce any breakage as much as possible. Someone that's actually using this package could bump it higher if needed.

Changelogs:

- https://github.com/PyCQA/astroid/releases/tag/astroid-2.5.2
- https://github.com/PyCQA/astroid/releases/tag/astroid-2.5.3

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/139643
base-commit: 655637cf45704ce95b643cea642ecd8d85e9b53e
