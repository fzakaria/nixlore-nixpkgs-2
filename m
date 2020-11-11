From: "mcncm" <mcncm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pythonPackages.qutip: init at 4.5.2
Date: Wed, 11 Nov 2020 07:39:22 +0000
Message-ID: <103412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103412
X-GitHub-Login: mcncm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Does not use OpenMP by default
* May be overly conservative in disabling python versions older than 3.5
* Note that build time is a bit long, in part due to tests. It might be
  preferable to disable these in the future.

###### Motivation for this change

This is a fairly popular quantum simulation package that it would be nice to have easy access to.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- ~~[ ] Tested execution of all binary files (usually in `./result/bin/`)~~ (N/A)
- [x] Built the package with `nix-shell -p 'python$X.withPackages (ps: [ ps.qutip ])'`, for `X`={`36`,`37`,`38`}, and imported the module in a repl of the respective Python version.
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103412
base-commit: c945b47a25d4fa0c0ac342291b2142eb9807a746
