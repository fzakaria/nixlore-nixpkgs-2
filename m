From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] CloudCompare, pdal, libe57format, MeshLabXML
Date: Thu, 25 Jun 2020 22:20:32 +0000
Message-ID: <91523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91523
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This adds various 3D point cloud processing tools, including [CloudCompare](http://cloudcompare.org), one of the main point cloud GUI softwares.

Required for that:

* Making available both `LASzip 2` and `LASzip 3`, see https://github.com/libLAS/libLAS/issues/144, CC @michelk
* Adding the [pdal](https://pdal.io) library

Also:

* MeshLabXML, cc @FRidh or @jonringer for some Python packaging style review

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I've tested tested running CloudCompare on Ubuntu with [nixGL](https://github.com/guibou/nixGL), built on a NixOS builder. @chpatrick has run it on NixOS desktop.

MeshLabXML is only packaged, and not significantly tested (but that is fine).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91523
base-commit: 2101f7361c661648785c738c3b0813213f8e0f16
