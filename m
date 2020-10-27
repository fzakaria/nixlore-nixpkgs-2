From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresqlPackages.periods: 1.1 -> 1.2
Date: Tue, 27 Oct 2020 21:13:16 +0000
Message-ID: <101878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101878
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/xocolatl/periods/commits

periods 1.2 is required to `pg_upgrade` from PostgreSQL 12 to 13. periods must be upgraded in each database before `pg_upgrade` can succeed (otherwise you see [this error](https://gist.github.com/ivan/5dcc35ef895c93671e5ff7d9d112318c) - ref https://github.com/xocolatl/periods/commit/58e30e5b25d337c0fe4bf8eec193f989c3e42852)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I tested an upgrade of periods from 1.1 to 1.2 in PostgreSQL 12 and I tested that PostgreSQL 13 can load periods 1.2.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101878
base-commit: f08a5cc832809dd28ac95be1cf94db19c8f53ba6
