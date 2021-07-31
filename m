From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pympress: 1.5.1 -> 1.6.3
Date: Sat, 31 Jul 2021 20:34:06 +0000
Message-ID: <132248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132248
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also makes the application ready to work on Darwin (but still not working until #113777 is fixed).

Version 1.5.1 did not build on Darwin because `libcanberra-gtk3` is broken, and `python-vlc` is required but only works on Linux.

Version 1.6.x fixed the `python-vlc` requirement to make it optional, so now both `libcanberra-gtk3` and `python-vlc` inputs can be made optional, and enabled by default on Linux. This means that on Darwin there is no support for media, but it is still better than not having the application at all.

Unfortunately, until watchdog 2.x is fixed, the Darwin build will be still broken. (But I did check that it works by downgrading to watchdog 1.x)

The `setup.py` file now parses the setuptools version, so it needs to be patched to fix an error with the 'post0' suffix in the version.

Also, `setuptools` is needed in `propagatedBuildInputs` to fix the `ModuleNotFoundError: No module named 'pkg_resources'` error.

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS **(but by downgrading watchdog to 1.x, current watchdog dependency will not build)**.
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132248
base-commit: c464dc811babfe316ed4ab7bbc12351122e69dd7
