From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.crate: mark broken
Date: Mon, 12 Jul 2021 14:11:18 +0000
Message-ID: <130017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130017
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

csvkit was broken because "crate" python package does not (yet) support SQLAlchemy >= 1.4 that nixpkgs ships since 9974c90a1597a7b2b009e798374615899d57db7d.

Mark "crate" broken for now, and disable tests in agate-sql, as "crate" is only used for tests.

Use a complex, opinionated mechanism to force a re-evaluation of this strategy when "crate" gets updated.

and voilà: csvkit works again.

From a quick analysis, this crate package is only used in agate-sql. Hence the long time to fix.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

I was really light on testing the impact on other packages, but given that the build is broken, marking the package as broken should not have such an incredible impact.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130017
base-commit: eb93bf6eed08d06bc4eb08b534e544b1f9b4e966
