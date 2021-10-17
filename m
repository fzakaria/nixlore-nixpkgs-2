From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: FB_SIMPLE
Date: Sun, 17 Oct 2021 17:15:42 +0000
Message-ID: <142015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142015
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
linux-5.14.12 compile fails
```
GOT: Symbol: FB_SIMPLE [=n]
GOT: Type  : tristate
GOT: Defined at drivers/video/fbdev/Kconfig:2193
GOT:   Prompt: Simple framebuffer support
GOT:   Depends on: HAS_IOMEM [=y] && FB [=y] && !DRM_SIMPLEDRM [=m]
GOT:   Location:
GOT:     -> Device Drivers
GOT:       -> Graphics support
GOT:         -> Frame buffer Devices
GOT:           -> Support for frame buffer devices (FB [=y])
GOT: Selects: FB_CFB_FILLRECT [=y] && FB_CFB_COPYAREA [=y] && FB_CFB_IMAGEBLIT [=y]
GOT: 
GOT: 
GOT: 
QUESTION:   Simple framebuffer support, NAME: FB_SIMPLE, ALTS: N/m/?, ANSWER: y
repeated question:   Simple framebuffer support at /nix/store/hsqv1hp0c7vi7hdknanhk0b5rq16r7zn-generate-config.pl line 88.
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142015
base-commit: 26e524a4a405cb77fb521cc70f211a0867c222b9
