From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cpython: fix cross-compiling extension modules
Date: Sun, 27 Sep 2020 05:03:21 +0000
Message-ID: <98915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98915
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes cross-compiling Python native extension modules to host platforms with a different word length than the build platform as well as in a few other cases.

Currently, cross-compiling Python extension modules generally works assuming the build and host platforms have the same word size. This leads to problems like those seen here: https://github.com/NixOS/nixpkgs/issues/50925#issuecomment-648771961, where x86_64 -> aarch64 works, but x86_64 -> armv7l doesn't. Unfortunately, this PR doesn't fix `btrfs-progs` (https://github.com/NixOS/nixpkgs/issues/50925) and `talloc` (https://github.com/NixOS/nixpkgs/issues/63043), because they do not use setuptools/distutils.

This happens because the build Python's headers are used, rather than host Python's headers. The header location and other data used for compiling extension modules are available in the `_sysconfigdata__<kernel>_<platform>` module. `distutils.sysconfig` can be patched to use this data and then Python needs to be told to use `sysconfigdata` from host Python using the `_PYTHON_SYSCONFIGDATA_NAME` environment variable. I believe the patch should be upstreamable.

There was an ill-fated upstream PR to improve and document Python cross-compilation, avoiding the need to manually construct `_PYTHON_SYSCONFIGDATA_NAME`, but based on my quick review I don't think it would have worked for us as is: https://github.com/python/cpython/pull/17420

Setting `_PYTHON_HOST_PLATFORM` and `_PYTHON_SYSCONFIGDATA_NAME` appropriately also fixes some other issues, such as adding the correct platform suffix to extension module file names. This allows `cryptography` to build after a few minor fixes.

I have tested this PR by cross-compiling a number of Python packages for armv6l, including `requests` and `netifaces`, both of which failed before.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98915
base-commit: 9c846083293e31758038e2d4c82c101a6f6ec656
