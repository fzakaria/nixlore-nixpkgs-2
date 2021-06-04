From: "Mewp" <Mewp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/bind: add support for dynamic zone updates
Date: Fri, 04 Jun 2021 20:57:57 +0000
Message-ID: <125733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125733
X-GitHub-Login: Mewp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Previously, if one created a zone with `{ file = pkgs.writeText ... }`, then set `allow-update { ... }` in extraConfig,
bind would be unhappy with the fact that the zones were in a read-only directory.

A broader motivation for this is that dynamic dns updates are useful for
ACME dns challenges, and it seems it's impossible to make a nixos configuration
that allows bind to receive zone updates from an ACME client.
At least not without supplying the initial zone file from outside nix.

###### Things done
This change copies the updateable zones to a writable location before
starting bind, so it can write zone changelogs along them.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](./CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125733
base-commit: 25964547fbddc1f8867735838e88202777fd7799
