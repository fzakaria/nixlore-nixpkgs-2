From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/sd-image: explicit reference to the gawk package
Date: Sat, 12 Dec 2020 15:46:00 +0000
Message-ID: <106751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106751
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `awk` command is not installed in the standard env. So this command fails if the `awk` command is not installed by some external module.

This is the error you'll get if you try to boot an sd-image built with the `sd-image` module (without the base profile):
```
Jan 01 00:00:01 pi1 stage-2-init: ++ awk -F: '{print $2}'
Jan 01 00:00:01 pi1 stage-2-init: ++ lsblk -npo MAJ:MIN /dev/disk/by-label/NIXOS_SD
Jan 01 00:00:01 pi1 stage-2-init: /nix/store/q8layiggpgj0cgf7yvjh9xxbdyyyi054-local-cmds: line 8: awk: command not found
```
###### Things done

Built NixOS with this change and verified that the post-boot script successfully ran. I verified this by checking that the `/nix-path-registration` file has been deleted by the post-boot script to mark a successful completion (it wasn't deleted before this change).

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

cc: @Mic92 @samueldr @SuperSandro2000

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106751
base-commit: da89a252ca1e8b8f2003582c9e0577d41f3a226a
