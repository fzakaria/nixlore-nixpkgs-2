From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/trilium: use boolToString for noBackup
Date: Sun, 30 May 2021 16:24:35 +0000
Message-ID: <124979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124979
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Couldn't build trilium anymore since b9e2b878c52f6081ac09f32bd8f3c90d7814c63a:
```bash
❯ nix build -Lv .#nixosConfigurations.trilium.config.system.build.toplevel
error: cannot coerce a Boolean to a string

       at /nix/store/dwpf20nm6b5zkijrpif5fyhw2iwnsa0b-source/nixos/modules/services/web-apps/trilium.nix:5:51:

            4|   cfg = config.services.trilium-server;
            5|   configIni = pkgs.writeText "trilium-config.ini" ''
             |                                                   ^
            6|     [General]
(use '--show-trace' to show detailed location information)
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124979
base-commit: 83c102f66c3ee9252cf012b9a9c85c6f953f7cf3
