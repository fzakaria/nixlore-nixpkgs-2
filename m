From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtualgl: 2.6.2 -> 2.6.5
Date: Thu, 26 Nov 2020 10:37:55 +0000
Message-ID: <105013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105013
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update and fix virtualgl. Also added instructions to [wiki](https://nixos.wiki/index.php?title=OpenGL)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Edit: copy of instructions since struggling with wiki update...

## OpenGL
OpenGL must break purity due to the need for hardware-specific linkage. Intel, AMD, and Nvidia will have different libraries for example. On NixOS, these libraries are mounted at `/run/opengl-driver/lib` and `/run/opengl-driver-32/lib`.

When a program is installed in your environment, these libraries should be found automatically. However, this is not the case in a `nix-shell`. To fix, add this line to your shell.nix:
  LD_LIBRARY_PATH="/run/opengl-driver/lib:/run/opengl-driver-32/lib";

## VirtualGL
X11 forwarding does not work for OpenGL applications. Instead, we can use VirtualGL. You'll need to install VirtualGL on both client and server (nixpkgs.virtualgl). Then, from client
```
  > vglconnect <server>
  $ export LD_LIBRARY_PATH=/run/opengl-driver/lib/
  $ vglrun -c proxy  glxgears
```
For nvidia hardware, an additional workaround is needed to [avoid 1 fps framerate](https://wiki.archlinux.org/index.php/VirtualGL#Problem:_All_applications_run_with_1_frame_per_second). First, run `nvidia-settings` and save a `xorg.conf`file in `/tmp`.
```
  environment.etc = {
    # needed for virtualgl to fix 1 fps problem, see:
    # https://wiki.archlinux.org/index.php/VirtualGL
    "X11/xorg.conf.d/20-nvidia.conf".text = ''
      <text from xorg.conf here>
      Section "Screen"
        [...]
        Option         "HardDPMS" "false"
      EndSection
    ''';
  }
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105013
base-commit: e95cc8519b0c778f40ad9722d8d7a4c543c81686
