From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libretro.mame2016: fix build with Make 4.3
Date: Wed, 28 Oct 2020 16:19:44 +0000
Message-ID: <101949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101949
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Builds currently fail with `ar` trying to operate on what are clearly two paths concatenated together.  It stems from [a backward-incompatible change in Make](https://lwn.net/Articles/810071/):

> Previously appending using '+=' to an empty variable would result in a value starting with a space.  Now the initial space is only added if the variable already contains some value.  Similarly, appending an empty string does not add a trailing space.

This issue was first reported on https://github.com/mamedev/mame/issues/6248, and affects libretro's 2016 snapshot as well.  A fix that is reported to work with previous versions of Make was upstreamed to [GENie, the build system](https://github.com/bkaradzic/GENie/pull/493), [MAME](https://github.com/mamedev/mame/pull/6262), and now to [libretro-mame2016](https://github.com/libretro/mame2016-libretro/pull/47) (pending), from which the patch comes.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

If this gets backported to 20.09, `libretro` can then be unmarked as broken, as far as I can tell.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101949
base-commit: 2b06415ca1854e1f8993a7a4e760ef88e1c98a7b
