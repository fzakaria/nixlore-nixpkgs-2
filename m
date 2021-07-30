From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] octoprint: 1.5.3 -> 1.6.1
Date: Fri, 30 Jul 2021 20:13:42 +0000
Message-ID: <132164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132164
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Updates OctoPrint to the latest version.

OctoPrints pins a lot of its dependencies to older versions, causing it to often fail to build when packages are updated in nixpkgs. Recently, the Pallets Projects (Flask, Werkzeug, Click, etc.) all released new major versions, which are not officially supported by OctoPrint. Most of the version restrictions appear to exist not for any specific reason, but just to avoid any potential breakages that might occur when upgrading to an new major version. A few other dependencies are pinned to keep support for Python 2, which is not relevant to us.

In this PR, I chose to be fairly aggressive about removing the version pinning and have not run into any problems as a result. All the unit tests pass, and I've printed with it without issue.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc @abbradar @gebner @WhittlesJr @lovesegfault

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132164
base-commit: 1c145df9ae6f06d96e1e3127011ec3513b09dd3e
