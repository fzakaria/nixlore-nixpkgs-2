From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] samba: fix cross-compilation
Date: Tue, 16 Feb 2021 05:07:16 +0000
Message-ID: <113263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113263
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Allows samba to be cross-compiled. Based on buildroot's samba package: https://git.busybox.net/buildroot/tree/package/samba4/samba4.mk, this samba bug report: https://bugzilla.samba.org/show_bug.cgi?id=14164 and related mailing list discussion: https://lists.samba.org/archive/samba-technical/2019-October/134438.html.

Samba builds its own bundled copy of heimdal, and needs native versions of `asn1_compile` and `compile_et` at build time. The build system is supposed to build these tools for the build architecture, but this functionality is broken, as described in the linked bug report. Instead we add a patch from buildroot that allows us to provide these tools from our heimdal package. The samba maintainers noted in the bug report that using external `asn1_compile` and `compile_et` could be problematic because the internal and external heimdal versions might be different, but buildroot seems to have been doing it without issue. It is possible to fully use an external copy of heimdal, but this appears to be poorly supported and tends to create subtle bugs.

cc @aneeshusa

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113263
base-commit: 2db14a9cb5a9477b80db549b302b15cbebc77b3d
