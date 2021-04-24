From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Sat, 24 Apr 2021 00:12:47 +0000
Message-ID: <120479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
There is an existing python application called `manim` in nixpkgs, but, it is first of all incorrectly named (on PyPi it is called manimlib) and it's development under *this* name is discontinued. The original `manim`-package was created and is still being developed by the author of the Youtube-math-channel 3blue1brown under the new name `manimgl`. The version I packaged here is a community-developed fork, which is supposed to be more stable and clean. It brings along 4 dependencies `mapbox-earcut`, `cloup`, `isosurfaces` and `srt`.

In order to make this package the new `manim` package in nixpkgs, i did remove the old manim(lib) package in favor of the new one.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120479
base-commit: ff74ad6db307c1045c98eb5b183e9348c68cd42a
