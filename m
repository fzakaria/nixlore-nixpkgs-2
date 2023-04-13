From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cudaPackages: append $ORIGIN to runpaths
Date: Thu, 13 Apr 2023 00:45:29 +0000
Message-ID: <225955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225955
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Before this change:
```console
❯ nix-build ... -A cudaPackages.cuda_nvrtc
...
❯ patchelf --print-rpath result/lib/libnvrtc.so
/run/opengl-driver/lib:
```
After this change:
```console
❯ patchelf --print-rpath result/lib/libnvrtc.so
/run/opengl-driver/lib:$ORIGIN
```
Addresses https://github.com/NixOS/nixpkgs/issues/225240 (for now).

NOTE: This may have unintended consequences when symlinking or copying cuda libraries to other locations! Let's try merging this and see if we receive error reports

CC @NixOS/cuda-maintainers

CC https://github.com/NixOS/nixpkgs/pull/224848 for testing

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
```bash
❯ XXXX=225955 ; ($HOME/Sources/nixpkgs-review/bin/nixpkgs-review pr "$XXXX" --extra-nixpkgs-config '{ cudaCapabilities = [ "8.6" ]; }' --post-result --eval local --no-shell |& tee $XXXX.log) && ~/Sources/nixpkgs/nixpkgs_review_failure_helper.sh $XXXX.log
...
21221 packages updated:
...
```
Whoopsie

---
GitHub: https://github.com/NixOS/nixpkgs/pull/225955
base-commit: 4bd4edb0f65f4adefc8bb4f951780944881eade0
