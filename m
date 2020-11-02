From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Unbreak qt5.full, add qt3d, qtgamepad, qtremoteobjects
Date: Mon, 02 Nov 2020 15:30:01 +0000
Message-ID: <102490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102490
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`qtwebkit` was already marked broken for qt 5.15 and the last commit I found is more than a year old so it is unlikely to be fixed. It broke `qt5.full` by being a part of it so I removed it.

For some qt modules, the default output is `bin` while the shared objects are still in `out`. I added `out` to the used outputs of the `qt5.full` environment so all shared objects are included. Maybe the default output of the qt modules should always be out instead?

Added more qt modules: qt3d, qtgamepad, qtremoteobjects

I tested the changes by building `qt5{12,14,15}.full` and running an application that depends on the added qt modules.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/102490
base-commit: 75d69a0a27ee9262805e6a7a605f00e654b75a28
