From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] redis: make masterAuth option optional
Date: Fri, 15 Jan 2021 00:40:51 +0000
Message-ID: <109417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109417
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

After 9786adf23b05218ddbb4623f803c5380c1751ecc the nixos.tests.gitlab fails to instantiate:
```
[pbb@regolith:~/proj/nixpkgs]$ nix-build nixos/tests/gitlab.nix
error: A definition for option `services.redis.masterAuth' is not of type `string'. Definition values:
- In `/home/pbb/proj/nixpkgs/nixos/modules/services/databases/redis.nix': null
(use '--show-trace' to show detailed location information)
```
Since the masterAuth option has a default value of `null`, its type should probably allow for `null` as a value.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109417
base-commit: 5525440dd68cc21d123b0c13fe511966080d24bb
