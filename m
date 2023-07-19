From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [23.05] iperf: apply patch for CVE-2023-38403
Date: Wed, 19 Jul 2023 15:39:09 +0000
Message-ID: <244368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244368
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The 3.13 and 3.14 releases include a set of user visible changes. I was not sure it those were all appropriate for a backport. Feel free to close this and to cherry-pick the upgrades instead.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review pr 244368` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built:

- bcc
- bcc.man
- bpftrace
- bpftrace.man
- iperf
- iperf.man
- linuxKernel.packages.hardkernel_4_14.oci-seccomp-bpf-hook
- linuxKernel.packages.hardkernel_4_14.oci-seccomp-bpf-hook.man
- linuxKernel.packages.linux_5_4.system76-scheduler (linuxKernel.packages.linux_4_14.system76-scheduler ,linuxKernel.packages.linux_5_4_hardened.system76-scheduler ,linuxKernel.packages.linux_6_1.system76-scheduler ,linuxKernel.packages.linux_6_1_hardened.system76-scheduler ,linuxKernel.packages.linux_6_3.system76-scheduler ,linuxKernel.packages.linux_6_3_hardened.system76-scheduler ,linuxKernel.packages.linux_6_4.system76-scheduler ,linuxKernel.packages.linux_6_4_hardened.system76-scheduler ,linuxKernel.packages.linux_hardened.system76-scheduler ,linuxKernel.packages.linux_latest_libre.system76-scheduler ,linuxKernel.packages.linux_libre.system76-scheduler ,linuxKernel.packages.linux_lqx.system76-scheduler ,linuxKernel.packages.linux_testing_bcachefs.system76-scheduler ,linuxKernel.packages.linux_xanmod.system76-scheduler ,linuxKernel.packages.linux_xanmod_latest.system76-scheduler ,linuxKernel.packages.linux_xanmod_stable.system76-scheduler ,linuxKernel.packages.linux_zen.system76-scheduler)
- picosnitch
- picosnitch.dist
- sockdump

---
GitHub: https://github.com/NixOS/nixpkgs/pull/244368
base-commit: 1e135b35ae02941114684a2705c72f967369f534
