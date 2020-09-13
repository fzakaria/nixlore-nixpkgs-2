From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.pamqp: revert bump to fix pythonPackages.rabbitpy, bump pythonPackages.rabbitpy
Date: Sun, 13 Sep 2020 23:41:44 +0000
Message-ID: <97941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97941
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
ZHF: #97479

In attempting to fix `pythonPackages.rabbitpy` for ZHF I realized it wouldn't be possible with the recent bump of `pythonPackages.pamqp`, because no version of `rabbitpy` yet exists that supports `pamqp` 3.x. Seeing as there's only one other package (`pythonPackages.aioamqp`) depending on `pamqp`, and it seems fine with the old 2.3.0, I wondered if the best thing to do would be just to revert the bump for this release?

At the same time I bumped `rabbitpy` itself as I realized it was due.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97941
base-commit: 687ae42f20391cbddc94518d6feafebddddbe694
