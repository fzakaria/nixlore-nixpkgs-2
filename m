From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fuse: use macfuse-stubs instead on Darwin
Date: Tue, 23 Mar 2021 14:49:59 +0000
Message-ID: <117360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117360
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Replaces the Linux-only `fuse` package with `macfuse-stubs` on Darwin. This should further increase the number of FUSE packages available on Darwin, although more fixes would probably be needed on a per-package basis.

`macfuse-stubs` should mostly work as a drop-in replacement for `fuse`. However, it isn't yet compatible with libfuse 3.x, so packages that depends on `fuse3` would still be unsupported on Darwin.

It should be noted that [macFUSE](https://osxfuse.github.io/) would need to be installed outside of Nix in order to run FUSE packages. macFUSE isn't packaged in Nix because it includes a kernel extension, which isn't supported by Nix outside of NixOS. I don't know how best to warn users of this, but I added brief explanation in the `longDescription` of `macfuse-stubs`.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117360
base-commit: b9d92a1329baefe5f6cb2caadf3b8b40a124e7a0
