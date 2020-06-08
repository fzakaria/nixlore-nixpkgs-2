From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/corerad: add settings option to supersede configFile
Date: Mon, 08 Jun 2020 02:53:06 +0000
Message-ID: <89781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89781
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Compliance with https://github.com/NixOS/rfcs/pull/42 since @marsam added go-toml which made outputting TOML config trivial. I borrowed the pattern here from the Prometheus module:

https://github.com/NixOS/nixpkgs/blob/0e040d16e8af51f721623fe583236f14d972ef67/nixos/modules/services/monitoring/prometheus/default.nix#L20-L24

We also add a new test for HTTP metrics output and set up a monitoring interface which can't easily be tested, but does verify that the various config modes work.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

/cc @aanderse @jonringer @Infinisil who discussed adding a settings option with me in my original PR: https://github.com/NixOS/nixpkgs/pull/77252

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89781
base-commit: 5f2d0c6a985173124303343bbab8cd6f77f93ac7
