From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dart: Add update script; update versions
Date: Sun, 29 Nov 2020 01:47:39 +0000
Message-ID: <105311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105311
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Automate Dart updates with an `updateScript`. This produces `sources.json` which is parsed at eval time.
- Dart updates also require updating top-level dart attributes with specific version names, which isn't consistent with other packages using multiple release channels/branches, and was missed for the last update. Remove these and pass the channel name to the derivation.
- Rename the channel-specific dart attributes using `kebab-case` to be consistent with other packages. Aliases have been added to map the old `snake_case` names.
- Remove `dart_old` as nothing in nixpkgs relies on it.
- Update Dart versions:
  - stable: 2.7.2 -> 2.10.4
  - beta: init at 2.12.0-29.10.beta
  - dev: 2.9.0-4.0.dev -> 2.12.0-79.0.dev

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105311
base-commit: 36ff5e89c95c0023951479c32afaf753bc2b2f82
