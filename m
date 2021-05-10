From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_mangohud:_0.4.1_=E2=86=92_0.6.1?=
Date: Mon, 10 May 2021 16:08:59 +0000
Message-ID: <122465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122465
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update to the latest version: https://github.com/flightlessmango/MangoHud/releases/tag/v0.6.1. This update fixes MangoHud detection in GOverlay (See https://github.com/NixOS/nixpkgs/pull/121422).

Additional fixes in this commit:
- Add patch from upstream pull request to support specifying `vulkan_datadir` (removes the need to symlink `vulkan-headers` into MangoHud's `$out` directory. See https://github.com/flightlessmango/MangoHud/pull/522).
- Add patch to hard code runtime dependencies
- Add nix-specific workarounds to support 32bit OpenGL & Vulkan applications (See https://github.com/NixOS/nixpkgs/issues/101597)
- Add wrapper to support overlaying Vulkan applications when MangoHud isn't installed

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
  - 64bit OpenGL: `nix-shell -p mesa-demos --run 'mangohud glxgears'`
  - 32bit OpenGL: `nix-shell -p pkgsi686Linux.mesa-demos --run 'mangohud glxgears'`
  - 64bit Vulkan: `nix-shell -p vulkan-tools --run 'mangohud vkcube'`
  - 32bit Vulkan: `nix-shell -p pkgsi686Linux.vulkan-tools --run 'mangohud vkcube'` (relies on new layer loading behaviour: https://github.com/NixOS/nixpkgs/pull/122061)
  **NOTE:** I could only test this on an AMD GPU. It looks like GPU information is obtained for Nvidia GPUs by dynamically loading `libXNVCtrl.so.0`/`libnvidia-ml.so.1` from the system installed Nvidia drivers. I didn't hard code these dependencies because they rely on the specific build of Nvidia drivers that's installed.
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

@ZerataX This update includes some new patches which will make maintenance more difficult. I would be happy to also add myself as a maintainer if you want the help.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122465
base-commit: bd538554801f61fb94ece45925e485c13775f9f4
