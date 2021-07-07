From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] micromamba: init at 0.14.1
Date: Wed, 07 Jul 2021 22:04:21 +0000
Message-ID: <129583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129583
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Conda is a hot mess.
Not only is it slow (which prompted the creation of [mamba / micromamba](https://github.com/mamba-org/mamba)) but also it is difficult to build and package, which has led to its [nix package being perennially out of date](https://github.com/NixOS/nixpkgs/issues/119832), as the package is build from the distribution and not from sources.

This has also caused complexity and oddities in how it's used.
For example it requires a separate manual installation step by calling `conda-install`, which installs conda to ~/.conda by default. It requires a special FHS shell `conda-shell` that sets up some necessary environment variables.

Compared to Conda, Micromamba is:
- Simple to build (as evidenced by this PR)
- Much faster to resolve packages (like an order of magnitude faster)
- Installs like any other nix package, no separate manual installation step needed
- Does not require any special FHS to operate (though environments created by conda/mamba still require FHS to be _consumed_)
- Smaller (15MB only. miniconda-installer is 68MB)

After this gets merged I'll add a section about it in https://nixos.wiki/wiki/Python

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129583
base-commit: c9e5c08eae4c0783c3ee04bf6eae20a9e9120315
