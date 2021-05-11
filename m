From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_nixos/httpd:_provide_a_stable_path_stable_path_to_t?= =?utf-8?q?he_configuration_f=E2=80=A6?=
Date: Tue, 11 May 2021 23:57:35 +0000
Message-ID: <122658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122658
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…ile for reloads

###### Motivation for this change
Any little change you make to your `httpd` configuration will result in an immediate `restart` of the web server which is very disruptive for users. On a regular distro you would instead `reload` for minor configuration changes, instead of `restart`.

If you were to add `systemd.services.httpd.reloadIfChanged = true;` to your `configuration.nix` you might expect that minor configuration changes would result in a `reload`... but they do not. `httpd` requires a stable path to its configuration file in order for `reloads` to work.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122658
base-commit: aa4b1ad30f02b423cf5e360d5ec5357bf22aa898
