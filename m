From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] Make named fenics lib
Date: Sun, 07 Feb 2021 04:40:38 +0000
Message-ID: <112262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Before, the dolfin (and supporting) packages were defined in a `let`-binding, for the `pythonPackages.fenics` package.  There are some other packages that use the library that dolfin provides (`dolfin.h` and others). For example, there are several packages for octave that rely on the dolfin/fenics package being available for use.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I should say that right now `python37Packages.dolfin` and `python39Packages.dolfin` don't build for different reasons. `python37` doesn't build because of `ffc`. `python39` doesn't build because of `dijitso`. However, `python38` builds perfectly fine.

Hey, @jonringer and @FRidh, this is a fairly substantial change. I want to run this by both of you before it gets merged. I hope you also have some insight as to why only python37 and python39 fail, but python38 works perfectly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112262
base-commit: 9dda6a505531346e963ca9ae849a098619b17d15
