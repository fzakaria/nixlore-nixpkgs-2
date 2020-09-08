From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] palemoon: Add libpulseaudio to wrapper
Date: Tue, 08 Sep 2020 11:49:02 +0000
Message-ID: <97442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97442
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #97293

###### Motivation for this change
Tl;dr, `palemoon` can't find `libpulse.so` at runtime, magically causing multiple problems down the line. `libpulseaudio` isn't "registered as an ELF dependency" (excuse my lack of technical specifics), it's dynamically loaded akin to the `ffmpeg` libs.

  Before-After screenshots from pavucontrol:
![Bildschirmfoto_2020-09-05_13-41-47](https://user-images.githubusercontent.com/23431373/92323891-9105c580-f03c-11ea-9b7a-6824e84b9172.png)
![Bildschirmfoto_2020-09-05_13-43-07](https://user-images.githubusercontent.com/23431373/92323892-9400b600-f03c-11ea-9bfa-a0b2a561240c.png)

To comply with upstream's requirements, fix the missing dependency by adding `libpulseaudio` to the wrapper.

###### Things done

Added `libpulseaudio` to the wrapper.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97442
base-commit: 835392d69dd10ae9a9b99f1eca0e73f4a9de21d7
