From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-rebuild: add option `--use-remote-sudo-activate`
Date: Mon, 11 Jan 2021 19:45:34 +0000
Message-ID: <109046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109046
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Current option `--use-remote-sudo` doesn't work when remote `sudo` asking for password.
And it also cause all command to be prefixed by `sudo`, including commands for building, copying and querying,
which usually doesn't need root permission at all.

In this PR:
- Added an option `--use-remote-sudo-activate` for minimal usage of sudo, which only acquire root permission on activation related commands.
- Added `-t` for ssh when `sudo` is used. This is needed when `sudo` asking for password.

Tested commands `test` and `boot` with `--target-host --use-remote-sudo-activate`.

Related commits:
- [nixos-rebuild: add explicit option to enable (remote) sudo](https://github.com/NixOS/nixpkgs/commit/2c09cfc097daef5b85d21fe906441b5702bb2101) (https://github.com/NixOS/nixpkgs/pull/71849)
- [nixos-rebuild: fix the maybeSudo usage](https://github.com/NixOS/nixpkgs/commit/ab10bac1b177832b5e6b883ba95bf35f87229267)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/109046
base-commit: 9c83271a4c93fe9ef3c583e7f5945d975705eac3
