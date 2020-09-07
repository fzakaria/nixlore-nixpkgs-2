From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/bitwarden_rs: add environmentFile option
Date: Mon, 07 Sep 2020 15:59:26 +0000
Message-ID: <97371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97371
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Bitwarden_rs is configured using a systemd environment file, which is locally generated in the module. To pass secrets to the service, one could either use the `config` option or set `services.systemd.bitwarden_rs.environment`.
Both of these approaches would lead to having secrets in the world-readable Nix store.

As [discussed on IRC](https://logs.nix.samueldr.com/nixos-dev/2020-09-07#3952913), there are a few ways to work around this issue. The ideal solution (as outlined by @ju1m) would probably be to allow the merging of single values and lists of the same type to a single list of definitions (for some of the options available in unit files, such as `EnvironmentFile` and `ExecStartPre`).

But even without the improved option merging, exposing an option `environmentFile`, very much like the one in the `alertmanager` module, would make passing secrets easier. The alternative would be to expect users to set `systemd.services.bitwarden_rs.serviceConfig.EnvironmentFile` themselves.

###### Things done
Added the option `environmentFile` to allow passing secrets to the service
without adding them to the Nix store, while keeping the current
configuration via the existing environment file intact.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/97371
base-commit: 7bd175ca3bdba9459cbceb0f1ab2359624de6e4b
