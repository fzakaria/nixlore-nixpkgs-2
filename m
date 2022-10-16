From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mesa: add vulkanLayers option and default it to device-select, overlay
Date: Sun, 16 Oct 2022 18:59:27 +0000
Message-ID: <196310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196310
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #196086

###### Description of changes

Enables building the optional device-select and overlay vulkan layers, and fixes the paths so they work.

There's currently one more optional layer `intel-nullhw` but it seems much less useful.

Arch actually [does turn on intel-nullhw](https://github.com/archlinux/svntogit-packages/blob/a66847a882888b0c2e1f55085224ba8ac2fb3474/trunk/PKGBUILD#L56) by default so maybe we should include it too, haven't tracked down why they have it on.

Commands to test the layers:
```
# Should launch vkcube with overlay on
VK_INSTANCE_LAYERS=VK_LAYER_MESA_overlay VK_LAYER_MESA_OVERLAY_CONFIG=help vkcube

# Should show only one GPU in vulkaninfo using the device select layer
`MESA_VK_DEVICE_SELECT_FORCE_DEFAULT_DEVICE=1` vulkaninfo --summary

# Compare against
vulkaninfo --summary
```
Here's the overlay in action:

![image](https://user-images.githubusercontent.com/782440/196050159-792098f6-ce98-4590-b173-7cd2e4a6bb74.png)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc @PedroHLC

---
GitHub: https://github.com/NixOS/nixpkgs/pull/196310
base-commit: 8480f402367edca9587d3d513420c265f6e7f6c3
