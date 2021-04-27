From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] [20.09] qemu: 5.1.0 -> 5.2.0
Date: Tue, 27 Apr 2021 21:00:33 +0000
Message-ID: <120935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120935
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Hate to propose a bump of such a major package in stable, but I'm not sure what our other options are. There are many (mixed severity) vulnerabilities in both 5.1.0 and 5.2.0. The difference is, the patches for these apply cleanly to 5.2.0, and don't for 5.1.0.

As I said in https://github.com/NixOS/nixpkgs/pull/120591#issuecomment-826366317:

> I got about halfway into backporting these fixes to 20.09's 5.1.0, but stopped because I'm not happy enough about them. It's one thing making them apply cleanly and compile, but there are very few tests (which we don't actually run for qemu) and I'm not confident our wider nixos tests even exercise half of the subsystems touched.

Really, I'm certain a backport is perfectly possible for these fixes, with nobody here having the time to invest in understanding the affected subsystems of qemu to the degree required to be confident about the fix, I think this might be the best option.

This is a cherry-pick of the `qemu` changes in `master`, omitting just a few commits that I saw as "features" (e.g. iscsi support, cosmetic fixes), or those that got reverted.

Full rebuild on linux x86_64 successful plus a smattering of nixos tests - but again I'm not sure how many of these tests exercise the more exotic corners of qemu, so extensive testing would be needed.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120935
base-commit: 7dc69988c05bc3cb9eecd8e50e73f19387de0867
