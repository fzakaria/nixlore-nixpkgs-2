From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] move linux packages out of all-packages
Date: Mon, 17 May 2021 19:31:17 +0000
Message-ID: <123401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123401
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
see https://github.com/NixOS/nixpkgs/issues/122606

###### Current State
~~This is currently somewhat broken, in that e.g. `linuxPackages` fails to eval for reasons I don't understand (somehow related to makeExtensible). But~~ I wanted to get some code out there, so people can give some feedback.

todo:
  * ~~think about `recurseIntoAttrs`, the way its currently used is probably broken~~ should be fixed, hope I did that correctly
  * improve documentation?

###### Notes on what changed
This moves the kernels and their package sets into `linuxKernel.{kernels,packages}` in `linux-kernels.nix`. It also moves a few related functions and attributes there.
The `linuxKernel.kernels` set is composed of various subsets (rpi kernels, rt kernels, etc.) which can be passed to the new function `linuxKernel.latestPackageWithModules`, to select from them.
It does strictly only contain the versioned kernels themselves. Any unversioned aliases and such are added on top (in `all-packages.nix`). This is because these are considered user facing, e.g. most users will want to "follow" a kernel like `linux_latest` (or use the new function).
I kept the versioned `linuxPackages_*` and `linux_*` aliases for backwards compat., but I think they should either be considered deprecated in favor `linuxKernel.packages.*` and/or generated from these automatically (but I don't know how to that yet; help is very much appreciated here!).
~~I also dropped the aliases for the versioned kernels, these can be obtained from `linuxKernel.kernels` now. In contrast to the package sets, I did not add aliases for them in `pkgs`, because I think they are (more) rarely used. But that could be done as well if desired.~~ <- changed my mind on that
Apart from these points I tried to be backwards compatible. Some of these backwards compat. devices can / should probably be deprecated and dropped eventually.

I took the liberty to rename the rt kernels from `-rt` to `_rt` (only in the `linuxKernel.kernels` attrset), because I think its more consistent like that, and we are breaking with old convention anyway. The aliases in `pkgs` remain unchanged, so as to not break existing configs.

~~There is a separate commit, which~~ gets rid of the hack in `hardenedLinuxPackagesFor` as well.

###### Things done

* Compared the output of `lib.attrNames linuxPackages_5_12` on this branch and master, so that all kernel modules are still present.
* Checked with `nix search .# linux_5_10` that `recurseForDerivations` is properly set, so kernel modules are found (and will be built by hydra).

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123401
base-commit: 538d1234599eebca3875618e14cd49d5c11fa92a
