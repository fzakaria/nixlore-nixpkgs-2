From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] aws-client-vpn: init at 1.0.0
Date: Sat, 26 Jun 2021 23:33:47 +0000
Message-ID: <128262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Closes #128022

**Note**: This is not yet working. I'm pretty new to contributing to nixpkgs, and this is my first attempt at packaging a binary, so I'd appreciate any advice on the approach. Below is a description of the issues I've worked around so far.

1. 12a3c2d Start with bare-bones derivation from this wiki [example](https://nixos.wiki/wiki/Packaging/Binaries) using `autoPatchelfHook`. The results in a broken binary that immediately fails at runtime with `Process terminated. Couldn't find a valid ICU package installed on the system.`
2. 592643a Switch to manually patching executables and libraries with `patchelf`, add missing `icu` and `gtk3` libraries to rpath. Now we get a popup saying `There was a problem. Please report the issue` (with grayed-out "Agree" button).
3. 1139919 Use `wrapProgram` from `wrapGAppsHook` to add redirect from `/opt/awsvpnclient` to `$out/awsvpnclient`. Now the error popup is gone and we get a normal-looking license agreement popup. But after accepting the application exits with the following printed to the terminal:
    ```
    (AWS VPN Client:61868): Gtk-CRITICAL **: 16:23:53.708: gtk_tree_model_iter_nth_child: assertion 'n >= 0' failed

    (AWS VPN Client:61868): Gtk-CRITICAL **: 16:23:53.708: gtk_list_store_get_path: assertion 'iter->stamp == priv->stamp' failed
    fish: Job 1, 'AWS\ VPN\ Client' terminated by signal SIGSEGV (Address boundary error)
    ```
4. [Ran with gdb](https://github.com/NixOS/nixpkgs/pull/128262#issuecomment-869204135) to find the following context on the segfault
    ```
    Thread 1 ".AWS VPN Client" received signal SIGSEGV, Segmentation fault.
    0x00007fff4d6742d6 in findElementWithHash (pH=0x8e4fe0, pKey=0x7fff4d7ae95f "charindex", pHash=0x0)
        at ../core/sqlite3.c:32947
    32947	../core/sqlite3.c: No such file or directory.
    ```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128262
base-commit: e00186bc0f4453298bd3ab6e0fba3113e55951a3
