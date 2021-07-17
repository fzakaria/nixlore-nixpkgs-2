From: "AumyF" <AumyF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nushell: use --features=extra by default
Date: Sat, 17 Jul 2021 16:25:54 +0000
Message-ID: <130465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130465
X-GitHub-Login: AumyF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

Nushell installed via Nix cannot use some commands provided by `nushell-plugin-extra-*` such as `inc`.

The workflow to  publish Nushell uses `--features=extra` when building
example: https://github.com/nushell/nushell/runs/3059569309?check_suite_focus=true#step:5:6
```shell
❯ nix run nixpkgs.nushell
u@ho:/$ nu
Welcome to Nushell 0.33.0 (type 'help' for more info)
/> inc
error: Command not found
  ┌─ shell:1:1
  │
1 │ inc
  │ ^^^ command inc not found
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions (Ubuntu 20.04 on WSL2)
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130465
base-commit: 1c586291425a2e2c5683db88a829dbc419f23e45
