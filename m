From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] i3-balance-workspace: init at 1.8.3
Date: Sun, 27 Dec 2020 17:52:40 +0000
Message-ID: <107740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107740
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This creates a package for [i3-balance-workspace], a program which re-balances windows and workspaces in the i3 window manager.

[i3-balance-workspace]: https://pypi.org/project/i3-balance-workspace/


###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).


###### How to test

You need to use an i3-compatible window manager.

Resize the windows un-evenly, then run:
```sh
nix-build -A i3-workspace-manager
./result/bin/i3_balance_workspace --scope workspace
```

The windows should be resized evenly.

I'm using this with a keybinding; it's working fine for me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107740
base-commit: 317215b8860da01fa74f30edad715e3d0a5ed56f
