From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glcontext: init at 2.3.3 and add as moderngl dep
Date: Sat, 01 May 2021 21:42:04 +0000
Message-ID: <121439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121439
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
glcontext is a new dependency for existing and recently updated pythonPackage `moderngl` which is broken without this dep.
Tests fail during `nix-build` because they try to open display.

ZHF: #122042 and @NixOS/nixos-release-managers

because this fixes failing build of moderngl: https://hydra.nixos.org/build/142072318
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121439
base-commit: 620342dea4a85eab7281c54fba1f1e989d549fac
