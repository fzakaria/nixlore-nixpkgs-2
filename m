From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] linux_xanmod, linux_xanmod_latest: cleanup extra config
Date: Sun, 17 Sep 2023 13:46:11 +0000
Message-ID: <255683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255683
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

In light of the discussion in https://github.com/NixOS/nixpkgs/pull/249861, I took another look at xanmod kernel options and tried to match them up with the upstream options/what upstream claims to modify.

# Xanmod claims on the website checklist

- [ ] Core and Process Scheduling, Load Balancing, Caching, Virtual
  Memory Manager and CPUFreq Governor optimized for heavy workloads.
  - We took over `HZ_500`; that can't be all the "Core and Process
    Scheduling" optimisation, right?
- No idea what "load balancing" even means here
  - No difference in `VM_*` config
  - CPUFreq seems pretty much default? Our drivers are modules rather
    than yes but I don't think that's significant
- [x] Full multi-core block layer runqueue requests for high I/O
  throughput.
  - On by default?
- [x] AMD's P-state CPPC driver for Zen2/3/4 processors
  - Enabled by default
- [ ] Intel's SMT task migration scheduler rework
  - Not configurable?
- [x] Futex waitv and legacy WAITMULTIPLE implementation for
  Wine / Proton Fsync support.
  - Included in regular futex
- [ ] Cloudflare's TCP collapse processing for high throughput and low
  latency
  - Not configurable?
- [x] Google's Multigenerational LRU framework
  - Enabled by default
- [x] Google's BBRv3 TCP congestion control
  - Enabled via config
- [x] Netfilter nftables RFC3489 full-cone NAT support
  - Default
- [x] Netfilter FLOWOFFLOAD target to speed up processing of packets
  - Default
- [x] WineSync driver for fast kernel-backed Wine
  - Already enabled in our xanmod kernel
- [ ] PCIe ACS Override for bypassing IOMMU groups support
  - Not configurable?
- [ ] Graysky's additional GCC and Clang CPU options
  - Don't care? We've got our own and compiler optimisations in the
    kernel have always been questionable at best
- [ ] Clear Linux patchset
  - Not configurable?
- [x] Android Binder IPC driver as module for Waydroid.
  - Default

As you can see, many of these options aren't entirely cleared up yet. It'd be great if @xanmod themself could chime in. Especially about the "Core and Process Scheduling, Load Balancing, Caching, Virtual Memory Manager and CPUFreq Governor" optimisations as I believe they're core to the xanmod formula and rather hard to extract.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/255683
base-commit: 5b21c00c7742b164dd8876dd0edb6c0f76301495
