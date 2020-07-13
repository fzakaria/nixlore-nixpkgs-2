From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cpython: add separateDebugInfo, allow use of gdb libpython
Date: Mon, 13 Jul 2020 21:42:20 +0000
Message-ID: <93083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93083
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The first thing this does is enable `separateDebugInfo` for cpython. Bit surprised we didn't already have this.

It also exposes `Tools/gdb/libpython.py` in the package output. Used together with cpython's debugging symbols, this allows inspection of the python stack of cpython programs in `gdb`. This file is a little different from the rest of the python output by this package, in that it's not intended to be run by the current python being built, instead by whatever python being used by the `gdb` in question, which could be very different. Therefore I placed it placed in its own, but hopefully logical & predictable location: ~`/usr/share/gdb/`~ `/share/gdb/`. Also skipped building bytecode for it for similar reasons.

This, of course, results in a massive rebuild and I'm not sure how I'd ever make a dent in it myself. I've tested `python27` through `python39`. However I'm fairly sure we've got some custom python builds floating around, though I'm not sure how I'd _find_ them.

Tested on linux x86_64 & macos 10.14, though on macos `separateDebugInfo` does nothing leaving this slightly pointless there.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93083
base-commit: 821dba740e7240d9df3a56072700cdc6b0f2471f
