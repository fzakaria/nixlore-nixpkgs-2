From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] libspnav: remove nonstandard patches, fix segfaults
Date: Fri, 02 Apr 2021 14:58:31 +0000
Message-ID: <118327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118327
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The existing spacenav packages include patches to support running spacenavd as a user service.  Upstream does not support this configuration, and recommends to run spacenavd as a system service instead.  The patches also seem to cause segfaults at least in FreeCAD: #115150.

This PR removes the nonstandard patches and runs spacenavd as a system service instead.  I have tested this configuration with a SpaceMouse Compact.  It works out of the box with FreeCAD, Blender, and OpenSCAD.

`spnavcfg` only works if you run it as root because it edits the configuration file located in `/etc/spnavrc`.  We might want to generate this configuration file via the nixos module instead, but (a) I'm not sure if this is a good idea (the tool allows you adjust the sensitivity, etc., which is hard to get right without interactive feedback), and (b) this should be done in a separate PR.

@Sohalt I'm not opposed to patch spacenavd to run as a user service.  But these patches require more testing.  In particular they should not cause FreeCAD to segfault.  It should also be tested that you can still run FreeCAD on non-NixOS systems (with spnav support).  And `spnavcfg` probably also needs to be patched as well.

Fixes #115150.
See also #94234 (which is now almost obsolete except for patches to support wireless devices, which I can't test).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118327
base-commit: d832cb56dd1a89d429d2d8eb5a17b93ef7b4b909
