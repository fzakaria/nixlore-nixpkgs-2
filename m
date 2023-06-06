From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] opensycl: init at 0.9.4
Date: Tue, 06 Jun 2023 12:42:21 +0000
Message-ID: <236274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236274
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

SYCL is a standard for writing C++ code that can be executed on both CPUs and GPUs from a single source file (somewhat like CUDA/HIP).
From their Readme: "Open SYCL is a modern SYCL implementation targeting CPUs and GPUs from all major vendors that supports many use cases and approaches for implementing SYCL". https://github.com/OpenSYCL/OpenSYCL
As far as I could tell there is not yet any support for SYCL in nixpkgs.

I tested the resulting compiler on OpenSYCLs own `tests` folder and found no issues, so it appears to be working fine. In a simple "manual" test, I got it to compile for both my CPU and my RX 480 and both binaries ran fine (with the exception of crashing my wayland session in case of the GPU, but I guess this is less an issue with the OpenSYCL compiler and more with the GPU drivers, but I'm no expert on this).

As for the derivation itself, I did not include a checkPhase, because it looks like the included tests are a separate cmake project and can't just simply be run by calling ctest.
Also, I set the maintainers field with an empty list. While I did create this derivation, this was quite a simple endeavour and I don't know if I could be of any help if any actual problems arise. Additionally, I am not sure how long I would be interested in SYCL for my personal use. (and I thought it might be strange to just add myself to the maintainers list.)

On a final note, OpenSYCL also claims to support both Intel and NVidia GPUs through oneAPI and CUDA, but since I lack such hardware, I only added CPU and AMD support.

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes (or backporting 23.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/236274
base-commit: 0c31721447ef3f80dbc23d53123308d2c77e37cf
