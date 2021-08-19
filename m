From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] restool: init at 20.12
Date: Thu, 19 Aug 2021 21:20:59 +0000
Message-ID: <134883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134883
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[restool](https://source.codeaurora.org/external/qoriq/qoriq-components/restool/tree/README.md) is a Linux application used to manage the network controller of hardware using the Freescale/NXP DPAA2 architecture. It interacts with a kernel side driver (available in mainline kernels, doesn't require a vendor fork) and allows users to e.g. create network interfaces, manage hardware switch acceleration, and more.

I've been using this derivation for a few months on my [Honeycomb](https://www.solid-run.com/arm-servers-networking-platforms/honeycomb-workstation/) ARMv8 router to initialize the 10Gbps interfaces on the device. I've tested it to work fine on AArch64 platforms, it builds on amd64 but realistically nobody is ever going to use it on an amd64 platform :-)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/134883
base-commit: 41df750aa9a9063927bf323cda1df45dabfafc77
