From: "tviti" <tviti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] owslib: add pyyaml as a runtime dep
Date: Thu, 04 Jun 2020 01:14:32 +0000
Message-ID: <89451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89451
X-GitHub-Login: tviti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[This commit](https://github.com/geopython/OWSLib/commit/5f9751c7b1c9108b967270dfbb7a41bf7068999a) in the owslib repo added pyyaml as a dependency, so trying to build the derivation results in the following error message:
```
ERROR: Could not find a version that satisfies the requirement pyyaml (from OWSLib==0.19.2) (from versions: none)
ERROR: No matching distribution found for pyyaml (from OWSLib==0.19.2)
```
This commit adds pyyaml to the derivation as a runtime dep, so that it can build successfully.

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89451
base-commit: 4f9053c6050e958205be41a6cd3a71a279ef5fa5
