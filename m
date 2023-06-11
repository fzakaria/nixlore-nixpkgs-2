From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] volk: add -DVOLK_CPU_FEATURES=OFF if isPower64
Date: Sun, 11 Jun 2023 23:56:38 +0000
Message-ID: <237267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237267
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Three of the volk tests segfault on powerpc64le without `-DVOLK_CPU_FEATURES=OFF`.  Let's add `-DVOLK_CPU_FEATURES=OFF` so the tests pass.
```
volk> 136/139 Test #135: qa_volk_8u_conv_k7_r2puppet_8u .......................   Passed    0.03 sec
volk> 137/139 Test  #97: qa_volk_32fc_s32fc_multiply_32fc .....................***Failed    0.16 sec
volk> RUN_VOLK_TESTS: volk_32fc_s32fc_multiply_32fc(131071,1)
volk> /build/source/build/lib/volk_32fc_s32fc_multiply_32fc_test.sh: line 6:  1388 Segmentation fault      (core dumped) volk_test_all volk_32fc_s32fc_multiply_32fc
volk> 138/139 Test #107: qa_volk_32fc_x2_s32fc_multiply_conjugate_add_32fc ....***Failed    0.15 sec
volk> RUN_VOLK_TESTS: volk_32fc_x2_s32fc_multiply_conjugate_add_32fc(131071,1)
volk> Volk warning: no arch found, returning generic impl
volk> /build/source/build/lib/volk_32fc_x2_s32fc_multiply_conjugate_add_32fc_test.sh: line 6:  1407 Segmentation fault      (core dumped) volk_test_all volk_32fc_x2_s32fc_multiply_conjugate_add_32fc
volk> 139/139 Test  #98: qa_volk_32fc_s32fc_rotatorpuppet_32fc ................***Failed    0.17 sec
volk> RUN_VOLK_TESTS: volk_32fc_s32fc_rotatorpuppet_32fc(131071,1)
volk> /build/source/build/lib/volk_32fc_s32fc_rotatorpuppet_32fc_test.sh: line 6:  1390 Segmentation fault      (core dumped) volk_test_all volk_32fc_s32fc_rotatorpuppet_32fc
volk> 98% tests passed, 3 tests failed out of 139
volk> Total Test time (real) =   0.37 sec
volk> The following tests FAILED:
volk>          97 - qa_volk_32fc_s32fc_multiply_32fc (Failed)
volk>          98 - qa_volk_32fc_s32fc_rotatorpuppet_32fc (Failed)
volk>         107 - qa_volk_32fc_x2_s32fc_multiply_conjugate_add_32fc (Failed)
volk> Errors while running CTest
volk> make: *** [Makefile:71: test] Error 8
error: build of '/nix/store/0z75gmgmgvdddzl6m0qblbnxrzaddjhy-volk-3.0.0.drv' on 'ssh://root@sterling' failed: builder for '/nix/store/0z75gmgmgvdddzl6m0qblbnxrzaddjhy-volk-3.0.0.drv' failed with exit code 2
error: builder for '/nix/store/0z75gmgmgvdddzl6m0qblbnxrzaddjhy-volk-3.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > 98% tests passed, 3 tests failed out of 139
       >
       > Total Test time (real) =   0.37 sec
       >
       > The following tests FAILED:
       >          97 - qa_volk_32fc_s32fc_multiply_32fc (Failed)
       >          98 - qa_volk_32fc_s32fc_rotatorpuppet_32fc (Failed)
       >         107 - qa_volk_32fc_x2_s32fc_multiply_conjugate_add_32fc (Failed)
       > Errors while running CTest
       > make: *** [Makefile:71: test] Error 8
       For full logs, run 'nix log /nix/store/0z75gmgmgvdddzl6m0qblbnxrzaddjhy-volk-3.0.0.drv'.
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [23.11 Release Notes (or backporting 23.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237267
base-commit: f5c28a079c597bf8e35cdbe579ad22819067e897
