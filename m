From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add Redox OS as a target
Date: Tue, 21 Jul 2020 01:18:44 +0000
Message-ID: <93568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93568
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# lib/systems: Add Redox platform definitions

###### Motivation for this change

[Redox](https://redox-os.org) is a Unix-like Operating System written in Rust, aiming to bring the innovations of Rust to a modern microkernel and full set of applications.

Per [RFC0046](https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md), I hope for Redox to be a tier 5 platform, unsupported and somewhat functional. I'm developing a [redoxpkgs](https://github.com/aaronjanse/redoxpkgs) overlay (inspired by @ehmry's [genodepkgs](https://git.sr.ht/~ehmry/genodepkgs/)) to patch packages to work for Redox. With this overlay, I can compile functioning packages such as `binutils` and the Rust cross-compiler. In turn, packages such as `hexyl` can be compiled without further modification beyond adding Redox to the package's `meta.plaforms`.

I marked this PR as a draft because it contains some changes (see below) that may need to be removed. More specifically, I made a few conditional changes that I couldn't figure out how to do via an overlay.

Note that `relibc` is downloaded precompiled from a filehosting service. It's precompiled because I've [tried to compile relibc from source](https://gist.github.com/aaronjanse/18dcfeebe895f86622cee294a4d73f42) but it crashes during runtime on Redox. It's from a filehosting service because https://static.redox-os.org continually replaces its contents with new versions, breaking the Nix fetch hash. I've contacted Redox maintainers about this; it sounds like https://static.redox-os.org will have pinned versions in the future. I understand if using a third party filehosting service is a blocking security issue.

###### Things done

Things I'd like to keep in this PR:
- updated `lib/system` to add `x86_64-redox`
- added derivation `relibc`, the POSIX C standard library for Redox.
- enabled the static overlay for Redox

Things I'm comfortable removing from this PR if necessary:
- slightly modified `gcc6` and `rustc` to support Redox (see note above)
- slightly modified `all-packages.nix` to choose versions of toolchain packages based on `isRedox`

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

I think @NixOS/exotic-platform-maintainers would find this PR interesting, so I'll ping them here

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93568
base-commit: 1be9aa3a830cb131025217e7fe7e122ad03a2f36
