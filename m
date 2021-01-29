From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glibc: Add an environment variable for specifying an NSS search path
Date: Fri, 29 Jan 2021 19:35:41 +0000
Message-ID: <111194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111194
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this, you can set `$NIX_GLIBC_NSS_PATH` to a colon-separated list of directories in which glibc will look for NSS modules. In environments where nscd cannot be used, this allows dealing with non-standard NSS modules in a less sledgehammer-y way than setting `$LD_LIBRARY_PATH` (which affects everything, and in particular could cause ABI incompatibilities).

The default value is

  `/nix/run/glibc-nss-path/${out-hash}:/nix/run/glibc-nss-path`

where `out-hash` is the hash part of `glibc.out` (e.g. `/nix/run/glibc-nss-path/0cjq75a1cgwd7ccxsp9warzjax1kr7ag`). Thus,
`glibc` will look for an NSS module named `libnss_mymachines.so.2` at

  `/nix/run/glibc-nss-path/0cjq75a1cgwd7ccxsp9warzjax1kr7ag/libnss_mymachines.so.2`

and

  `/nix/run/glibc-nss-path/libnss_mymachines.so.2`

These are tried *after* the default search locations (i.e. `$LD_LIBRARY_PATH` and `glibc.out/lib`) so they don't override any current behaviour.

The use of `/nix/run` rather than `/run` is because the user may have write access to `/nix` but not to `/run`. On NixOS, it's intended than `/nix/run` is a symlink / bind-mount to `/run`.

###### Motivation for this change

This does for NSS modules what `/run/opengl-driver` does for our OpenGL support. In particular it's intended for non-NixOS, non-nscd environments that require non-standard NSS modules.

Maybe instead of `NIX_GLIBC_NSS_PATH` we could use a generic environment variable as suggested in https://gist.github.com/Infinisil/3366e7dfc9a01f6eeb25b5cb475cc585 (and then look for `out-hash/nss` and `nss` relative to the directories in that variable).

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
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111194
base-commit: 9123d48a1505638fa5421ce0c158336b1080f626
