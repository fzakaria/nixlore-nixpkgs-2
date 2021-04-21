From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] phpPackages.composer: 2.0.11 -> 2.0.12
Date: Wed, 21 Apr 2021 15:27:23 +0000
Message-ID: <120075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120075
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update to latest release https://github.com/composer/composer/releases/tag/2.0.12 ([changes](https://github.com/composer/composer/compare/2.0.11...2.0.12)).

Fixes an issue i got today after switching to the new [GitHub Auth Token format](https://github.blog/changelog/2021-03-04-authentication-token-format-updates/):
```
  Your github oauth token for github.com contains invalid characters: "ghp_XXXX"
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
```
8 packages updated:
adminer composer-bookstack php74Packages.composer (2.0.11 → 2.0.12) php80Packages.composer (2.0.11 → 2.0.12) php73Packages.composer (2.0.11 → 2.0.12) php-php-parallel-lint php-php-parallel-lint php-php-parallel-lint
8 packages built:
adminer bookstack php73Packages.composer php73Packages.php-parallel-lint php74Packages.composer php74Packages.php-parallel-lint php80Packages.composer php80Packages.php-parallel-lint
```
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
/nix/store/ccb2qa8avzfddad71c03h5mr3q3hh03c-php-composer-2.0.11	  280441344
/nix/store/b9v2rdwpchnwra1d5wlasnvyvfbd6kca-php-composer-2.0.12	  280444768
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120075
base-commit: 93184413f2180ce79d53df91df4d43c2e8f931aa
