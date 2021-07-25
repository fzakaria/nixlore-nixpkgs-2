From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [21.05] varnish: bump, add patches for CVE-2021-36740
Date: Sun, 25 Jul 2021 20:03:34 +0000
Message-ID: <131512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131512
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://nvd.nist.gov/vuln/detail/CVE-2021-36740

Annoyingly, updates are only available for the 6.0 (LTS) and 6.5 branches. And we have 6.0, 6.2 and 6.3. I've bumped `varnish60` to 6.0.8, but for 6.2 and 6.3 we're on our own.

Fortunately I noticed how similar the fixes for 6.2 and 6.3 were and was able to quite easily interpolate between the two a bit to put together a patch that would work for both.

~Would be nice if someone would bring us up to e.g. 6.5 so we can reasonably justify chucking 6.2 and 6.3 (maybe even 6.0).~ See #131537

~Tested `nixosTests.prometheus-exporters.varnish` as we don't have any real varnish nixos tests.~ Not re-tested yet

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/131512
base-commit: 35eedec9c2bc3bf995447a85e6d2d1b869cff862
