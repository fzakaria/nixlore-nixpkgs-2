From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wlroots: 0.13.0 -> 0.14.0
Date: Wed, 23 Jun 2021 12:48:13 +0000
Message-ID: <127897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127897
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/swaywm/wlroots/releases/tag/0.14.0

###### Current status:

nixpkgs-review output
```
1 package added:
wlroots_0_13 (init at 0.13.0)

17 packages updated:
cage cagebreak dwl fuzzel labwc-unstable qt-video-wlr river-unstable waybar waybox-unstable wayfireApplications-unwrapped.wayfire (0.7.1 → 0.7.2) wayfire (0.7.1-wrapped → 0.7.2-wrapped) wbg-unstable wcm wcm wf-sh
ell wio wlroots (0.13.0 → 0.14.0)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/michael/.cache/nixpkgs-review/rev-258dafee0ce2912f5c0351fae5f24feb2fdbfc58/build.nix
18 packages built:
cage cagebreak dwl fuzzel labwc qt-video-wlr river waybar waybox wayfire wayfireApplications-unwrapped.wayfire wayfireApplications-unwrapped.wayfirePlugins.wf-shell wayfireApplications-unwrapped.wcm wbg wcm wio wlroots wlroots_0_13
```
Builds:
- [x] dwl
- [x] fuzzel
- [x] qt-video-wlr river
- [x] waybox
- [x] wbg
- [x] wlroots
- [x] cage (`https://github.com/Hjdskes/cage/pull/191`)
  - [-] wio (unmaintained, we'll have to switch to a fork)
- [x] cagebreak (https://github.com/project-repo/cagebreak/commit/d57869d43add58331386fc8e89c14bb2b74afe17)
- [-] hikari (nothing yet)
- [x] labwc (`https://github.com/johanmalm/labwc/pull/35`)
- [-] sway-unwrapped sway sway-contrib.grimshot (progress: `https://github.com/swaywm/sway/pull/6339` and `https://github.com/swaywm/sway/pull/6340`)
  - [x] waybar
- [x] wayfire wayfireApplications-unwrapped.wayfire wayfireApplications-unwrapped.wayfirePlugins.wf-shell wayfireApplications-unwrapped.wcm wcm (at least https://github.com/WayfireWM/wayfire/commit/1a65ae3115f3f8fb715a6b25ea96a5be155c4ab6, https://github.com/WayfireWM/wayfire/commit/48275e46b4705a1f9b827d94d7a61921ada2ea51, and https://github.com/WayfireWM/wayfire/commit/1f56528484350dc15196e7bde10266a1a97d4c4a should be required)

Tested:
- nixosTests.cage
- nixosTests.cagebreak
- nixosTests.sway
- Manual tests

###### TODOs

- [x] Wait for updates of reverse-dependencies (to make them build with wlroots 0.14)
  - [x] But we'll likely have to introduce `wlroots_0_13`
  - [ ] ~~Ask upstream if wlroots 0.13.1 is still planned: https://github.com/swaywm/wlroots/milestone/7~~
- [x] nixpkgs-review
- [x] Squash the commits

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127897
base-commit: c6a049a3d32293b24c0f894a840872cf67fd7c11
