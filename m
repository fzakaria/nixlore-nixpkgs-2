From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] nghttp2: add patch for CVE-2020-11080
Date: Sat, 22 Aug 2020 13:55:44 +0000
Message-ID: <95990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95990
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://nvd.nist.gov/vuln/detail/CVE-2020-11080

I clearly haven't tried a full rebuild, but I've rebuilt some key packages with this on linux & macos 10.14.

##### Justification for including patch in-tree:

`fetchpatch` has a cyclical dependency with `nghttp2` via `curl`, so it won't work without some heavy hackery.

> Why not just use `fetchurl` then?

The patches in full modify `Makefile.am` and `CMakeLists.txt`, which triggers the build process to want to re-run `automake`. `automake` itself has cyclical dependencies via `curl`, so we can't provide it here. These sections are non-vital as they're only used to build api documentation.

> Why not use `fetchpatch` to strip out the unwanted hunks?

`fetchpatch` has a cyclical dependency with `nghttp2` via `curl`, so it won't work without some heavy hackery.

> Jokes about recursion aren't funny. Are there any mitigating circumstances?

This is only for a dead-end stable branch and adding this doesn't mean we're going to be carrying this patch around forever.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/95990
base-commit: fb3ac1abd886de8487f3f1d8b12fd7b3b76edfcc
