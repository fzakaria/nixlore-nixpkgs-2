From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cpython: fix permissions on venv activation scripts
Date: Mon, 28 Jun 2021 01:17:13 +0000
Message-ID: <128471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128471
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Previously these ended up without u+w permissions which meant they could
not be regenerated, which was hugely annoying when these venvs were for
example created and recreated in a nix-shell.
```
❯ python3 -m venv venv
❯ python3 -m venv venv
Error: [Errno 13] Permission denied: '/home/hexa/git/nixos/master/venv/bin/Activate.ps1' 
❯ ls -lah venv/bin/*ctivate*
Permissions Size User Date Modified Name
.r--r--r--  2.2k hexa  7 Mai 17:13  venv/bin/activate
.r--r--r--  1.2k hexa  7 Mai 17:13  venv/bin/activate.csh
.r--r--r--  2.4k hexa  7 Mai 17:13  venv/bin/activate.fish
.r--r--r--  8.8k hexa  7 Mai 17:13  venv/bin/Activate.ps1
```
Tested on python3{6,7,8,9,10}.

Best merged together with #127171.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128471
base-commit: 13725621d4023f06801115427e36baa56fa8c0d8
