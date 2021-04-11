From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ifcopenshell: 0.6.0b0 -> 210410
Date: Sun, 11 Apr 2021 10:43:56 +0000
Message-ID: <119122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119122
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The Blender add-on [BlenderBIM](https://github.com/IfcOpenShell/IfcOpenShell/tree/HEAD/src/blenderbim) needs a recent `IfcConvert` (supporting `--section-height-from-storeys`) to generate technical drawings. But the `IfcConvert` [distributed within the add-on](https://blenderbim.org/builds/blender28-bim-210404-py37-linux.zip) is a dynamically-linked executable not adapted to Nix's environment. With this newer `IfcOpenShell` in `$PATH`, one could then manually replace the bundled `IfcConvert` by a wrapper script searching `IfcConvert` in `$PATH`:
```
echo -e '#!/bin/sh\nexec IfcConvert "$@"' | install -m 750 /dev/stdin ~/.config/blender/2.92/scripts/addons/blenderbim/libs/IfcConvert
```
###### Things done
- [X] Update `ifcopenshell` to the latest release of BlenderBIM. This is remains on the [v0.6.0](https://github.com/IfcOpenShell/IfcOpenShell/tree/v0.6.0) branch.
- [X] Use `toPythonApplication` to put `ifcopenshell` in `all-packages.nix`.
- [X] Use `PYTHONUSERBASE` and the new `USERSPACE_PYTHON_PREFIX` option (instead of `site-packages.patch`) to configure the custom `site-packages` directory.
- [X] Bump dependency `boost172` to `boost17x`.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119122
base-commit: 2140791f9b2be837880a4e8cd03378f835cc94be
