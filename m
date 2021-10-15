From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zephyr-sdk: init at 0.13.1
Date: Fri, 15 Oct 2021 01:24:15 +0000
Message-ID: <141694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141694
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
West, the Zephyr build tool, is already packaged. However, you also need the SDKs in order to use it. You are supposed to download these binaries and install them but there are hundreds of non-patched dynamic ELFs. This installs the full SDK with support for a variety of architectures, which is the largest but the easiest

###### Things done
I created the new package, created a [shell](https://gist.github.com/artemist/445b000689f463fa427d9710af4d7528) then tested that Zephyr was able to build and and upload to 2 development boards using J-Link: an ARM Cortex-M baed STM32F4 Discovery and a RISC-V based Sparkfun RED-V Thing

I did not test execution of all binary files as there are hundreds. However, it appears to be functional

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141694
base-commit: 0878b4691772e3045de6f58f42143bd9f61b7330
