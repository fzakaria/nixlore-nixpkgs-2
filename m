From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] ghcjs: init at 8.10.7
Date: Wed, 08 Sep 2021 05:18:55 +0000
Message-ID: <137066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137066
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds the ghcjs back to nixpkgs
fixes #133271

And contains a few other commits to make this work.

On darwin the llvm_13 (required by emscripten) fails, and therefore this change could not be tested.
```
In file included from /tmp/nix-build-lld-13.0.0-rc2.drv-0/source/lld/MachO/Driver.cpp:22:
/tmp/nix-build-lld-13.0.0-rc2.drv-0/source/lld/MachO/UnwindInfoSection.h:15:10: fatal error: 'mach-o/compact_unwind_encoding.h' file not found
#include "mach-o/compact_unwind_encoding.h"
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [MachO/CMakeFiles/lldMachO2.dir/build.make:160: MachO/CMakeFiles/lldMachO2.dir/Driver.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:897: MachO/CMakeFiles/lldMachO2.dir/all] Error 2
make: *** [Makefile:149: all] Error 2
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/137066
base-commit: 61e19342f3b89b0654b72f579342b96a86b8e361
