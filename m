From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/hddtemp: add support for HDD/SSD temperature montoring
Date: Sun, 31 Jan 2021 02:56:38 +0000
Message-ID: <111383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111383
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Basic module for temperature monitoring + some minor `hddtemp` cleanups while at it.

The module does a few things:
1. enables you to add drive database entries
2. resolves drive symlinks which is needed if you want to pass a drive `by-path` as hddtemp chokes on colons
3. because we run this from a wrapper script, we can pass wildcards for the drives which is otherwise not possible directly using `ExecStart`.
3. limits the permissions somewhat

Ideally we lock this down properly with `DynamicUser = true;` but the problem is permissions needed to fetch SMART data which doesn't seem doable with the existing capabilities.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111383
base-commit: 9ff91f967cb6ad74bb621f5dfa07ce42a83c29dc
