From: "takagiy" <takagiy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add package wmderland
Date: Tue, 27 Oct 2020 13:26:41 +0000
Message-ID: <101852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101852
X-GitHub-Login: takagiy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This request is going to add [wmderland](https://github.com/aesophor/wmderland), the X11 tiling window manager to nixpkgs and also some configuration of window managers for wmderland to nixos.

list of packages which will be available:
* `wmderland`: An X11 tiling window manager
* `wmderlandc`: An ipc-client to communicate with wmderland

list of configurations which will be available (in nixos):
* `services.xserver.windowManager.wmderland.enable`
        If `true`, wmderland is made available.
* `services.xserver.windowManager.wmderland.extraSessionCommands`
        Shell commands executed just before wmderland is started.
* `services.xserver.windowManager.wmderland.extraPackages`
        Extra packages to be installed system wide. (defaulted to `[ rofi dunst light hsetroot feh rxvt-unicode ]`)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```console
$ nix path-info -S /run/current-system/sw/bin/wmderland
/nix/store/i956jcaqzlkwf4nfffxriw4gqlvvkzan-wmderland-2020-07-17	   43616424
$ nix path-info -S /run/current-system/sw/bin/wmderlandc
/nix/store/a9223wa17zsiakfmccyliwy1v8pb2rrb-wmderlandc-2020-07-17	   37202000
```
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101852
base-commit: 536fe36e23ab0fc8b7f35c24603422eee9fc17a2
