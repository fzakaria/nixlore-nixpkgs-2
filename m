From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Fri, 19 Aug 2022 20:51:20 +0000
Message-ID: <187507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

With the new option, `programs.steam.gamescopeSession` one can add a session file to load a Steam Big Picture session directly from a display manager using GameScope as the window manager.

> Note:
> A SteamOS session was deliberately not used since there is no way to exit the session from the UI, making for bad UX if user wants to switch to another session.

There is also a new `programs.gamescope` module to configure gamescope appropriately. For example, I have an Optimus laptop where the Nvidia GPU is wired directly to the HDMI port, meaning I cannot launch gamescope directly with this GPU unless I am using an external monitor. If I wanna play on my laptop screen using the stronger GPU I have to configure gamescope like so:
```nix
{
  programs.gamescope = {
    enable = true;    
    args = ["--rt" "--prefer-vk-device 8086:9bc4"];
    env = {
      __NV_PRIME_RENDER_OFFLOAD = "1";
      __VK_LAYER_NV_optimus = "NVIDIA_only";
      __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    };
  };
}
```
where `8086:9bc4` is the hardware id for the Intel GPU, so that gamescope itself renders to the laptop screen, but the offload variables are set so that any programs launched (i.e. Steam) will use the Nvidia one.

There is also a `programs.gamescope.capSysNice` option to allow gamescope to renice itself. To use this with Steam the bubblewrap binary has to have the setuid bit, so included is an override when this is enabled to do just that in the Steam derivation.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/187507
base-commit: 64a2fcb824b6451a56c3cbced5c180689b8e55f9
