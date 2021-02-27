From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] php: various fixes
Date: Sat, 27 Feb 2021 21:09:35 +0000
Message-ID: <114592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114592
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
 - Changes some `pname`'s, shouldn't break anything, just making things more descriptive by including the php version number as well in the pname to make it easy to identify which version of php said package or extension is built for.
 - Adds a missing comment to all-packages list and reduce the version hardcoding in all-packages list
 - Rename the extra init file and include version in it as well, then symlink it instead of copying it.
 - Declare php versions in all tests to make it possible to override the php version used in the tests
 - Declare the tests separately for each PHP version
 - Include the tests for the right PHP version in the `php.tests` attribute to run the tests for each version of php
 - Fix usage of `php80` with apache httpd because it simply didn't work due to naming and method naming change

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114592
base-commit: cd43a539477b1b7a5af4edb70b500184beaf240b
