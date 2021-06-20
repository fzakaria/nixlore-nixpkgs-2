From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] privacyIDEA: 3.5.2 -> 3.6
Date: Sun, 20 Jun 2021 21:45:33 +0000
Message-ID: <127599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127599
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New release: https://github.com/privacyidea/privacyidea/releases/tag/v3.6

###### Details

*<del> c022e2d (python3Packages.sqlsoup: fix build)
  This doesn't work with sqlalchemy 1.4. Yes, this project seems mostly
  dead, but it's still needed by `privacyidea`. I already reported the
  problem to upstream[1].

  [1] privacyidea/privacyidea#2790</del>

* e220c59 (privacyIDEA: 3.5.2 -> 3.6)
  ChangeLog: https://github.com/privacyidea/privacyidea/releases/tag/v3.6

  Unfortunately we have to use `sqlalchemy` at 1.3 for `sqlsoup`. As
  `sqlalchemy` is required by a lot of packages, I decided to move this
  package out of `pythonPackages` itself and instantiate a new
  `pythonPackages` inside the expression where `sqlalchemy` points to
  `sqlalchemy_1_3`.

-----

Also deployed this to my self-hosted privacyIDEA without any problems.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127599
base-commit: d599524ef172763199f6670b2669a1a434d9e4bb
