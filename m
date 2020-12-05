From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Firefox wrapper preserve addon settings
Date: Sat, 05 Dec 2020 15:00:35 +0000
Message-ID: <105985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105985
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
In the current firefox wrapper every addon update discards the addon settings, like mentioned here https://github.com/NixOS/nixpkgs/issues/105783#issuecomment-739212366.

###### Things done
This change makes the extid static and user defined. However now it has to be made sure that every addon gets assigned an unique name by  the user. I do not know how to do that in the nix language so if someone knows how please comment how ^^.

I would like to do something like this:
![1607180523_grim](https://user-images.githubusercontent.com/22085373/101246386-4ebf5380-3713-11eb-9fd6-ac7965ab9486.png)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/105985
base-commit: 118b6d89760a445c3466b11cad24c5c2eeea2609
