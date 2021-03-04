From: "ralph-amissah" <ralph-amissah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] ldc: 1.24.0 -> 1.25.1 update (fixes broken) ldc and enable dub to build with alternative D compilers
Date: Thu, 04 Mar 2021 00:27:46 +0000
Message-ID: <115028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115028
X-GitHub-Login: ralph-amissah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- ldc update fixes broken ldc (D) compiler;
- second patch makes it possible to build dub (build tool for D projects) using a D compiler other than dmd (dmd is currently broken in nixpkgs unstable and has been for months)

brings ldc to its current version. The version in nixpgks unstable has been broken (by a recent update of llvm); ldc update fixes the breakage. see issue #114875 ldc 1.24.0 is broken in nixpkgs unstable and does not build; as indicated by i077 this is because of a recent update to LLVM 11.1.0.

a second indirectly related patch is submitted here as well. So far mentioned in the comment section in issue #114875 but apparently otherwise unreported, the dmd compiler is and has been broken in nixpkgs unstable for months. The prior dub D package manager default.nix is builds using dmd which is broken, so dub is broken. This means any D project wishing to make use of dub that could be built with any D compiler will fail for want of (broken) dmd which may not be the D compiler you wish to use on your project anyway. This patch first looks for dmd but allows dub to be built using an alternative D compiler such as ldc (ldmd2) if made available (in shell.nix for example). Without it current D projects (for the past month+) relying on dub in nixpkgs unstable fail.

###### Things done

- update ldc to current 1.25.1(version and checksum) which fixes the issue of its breakage and brings it up to date

- enable dub to build with alternative D compilers:

This too is a fairly straightforward patch, cycling through compilers that should be able to build dub looking first for dmd (in a way similar to rund). Apart from the fact that, some tests had to be disabled as they prevented dub from building on nix. This patch provides a working dub with ldc (and presumably dmd once dmd is fixed)

The only justification for pairing these patches up, is that dub will not now build with ldc until ldc is updated ... and this fixes both ldc and dub for the time being (dmd being broken) ensuring dub also will work

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/115028
base-commit: 025b8019144c4a5059cf39e7f7479081f5aa8c07
