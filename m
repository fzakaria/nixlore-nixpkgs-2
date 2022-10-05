From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Wed, 05 Oct 2022 18:33:31 +0000
Message-ID: <194634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Note**
> Further work is being tracked in #213033

----

###### Description of changes

The commit messages in this PR have more details but at a high level this PR contains a few different kinds of changes:
  - introduces `llvmPackages_15`
  - switching to using `clang` from this package set to bootstrap `libcxx`, sidestepping some of the issues we've seen with older LLVM package sets
  - switches to `ninja` where possible
  - re-enables Polly by default
  - enables the LLVM tests on macOS (`x86_64` and `aarch64`)
  - miscellaneous fixes (`lldb`, manpages) and updates (LLVM license, dropping some flags we don't need anymore)
  - mostly mechanical changes to make it easier to override the monorepo source used in the package set (the last two commits)

------

TODOs:
  - [x] rebase onto updated `staging` from upstream
  - [x] bump to LLVM 15.0.3
  - [x] bump to LLVM 15.0.4
  - [x] bump to LLVM 15.0.5
  - [x] bump to LLVM 15.0.6
  - [x] bump to LLVM 15.0.7
  - [x] move back to targeting `master`
  - [x] rebasing [this patch](https://github.com/NixOS/nixpkgs/pull/194634#discussion_r1066091023)
  - [x] getting the full set of cross/use-as-a-compiler configurations to at least make it through _evaluation_
    + I've been using [this script](https://gist.github.com/rrbutani/32db35ba9fe0f2183aab3d8f8410ce89)
    + as of this writing, all the configurations but use in `pkgsLLVM` on darwin evals; I think that's good enough for this PR
  - [ ] `follow up PR` bump `llvmPackages_latest` (targeting `staging`); 9088010e23bda5fb156901d8f577cbfad1e6530c was dropped from this PR
  - [x] backport `llvmPackages_15`
  - [x] [fix the license](https://github.com/NixOS/nixpkgs/pull/194634#discussion_r1073157093)
    + [x] `follow up PR` copy to `llvmPackages_{9,10,11,12,13,14}`
  - [x] [drop `-DCMAKE_CXX_FLAGS` from `clang`](https://github.com/NixOS/nixpkgs/pull/194634#discussion_r1085220705)
  - [x] fix the libcxxabi build on non-x86 (https://github.com/NixOS/nixpkgs/pull/194634#discussion_r990300128)
  - [x] fix the LLDB manpages package (https://github.com/NixOS/nixpkgs/pull/194634#discussion_r990583868)
  - [x] fix the compiler-rt build on macOS (https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1272116014)
     + [ ] `follow up PR` now that we're targeting `staging`, try dropping this patch (postponed)
  - [x] fix the LLDB build on `x86_64-darwin` (https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1272129132)
     + [x] backport to `llvmPackages_{13,14}` (#195013)
  - [x] fix the skipped LIT tests (https://github.com/NixOS/nixpkgs/pull/194634#discussion_r990397994)
  - [x] update `lit`
  - [ ] `follow up PR` spin off the monorepo source changes into a separate PR against `llvmPackages_{13,14,15}` (https://github.com/NixOS/nixpkgs/pull/194634#discussion_r990569370)
  - [x] enable LLVM tests on darwin
      * [x] `x86_64-darwin`: 3 failing LLVM tests
      * [ ] `follow up PR/issue` what's with `aarch64-darwin` linking against host `CoreFoundation`?
      * [ ] `follow up PR/issue` should we be patching LLVM to use the pinned macOS SDK version?
      * [ ] `follow up PR/issue` why does the JIT test fail on `roundevenf` only on x86_64? are we expected to have this symbol? (this test doesn't fail on `aarch64-darwin`; perhaps this is a manifestation of the host frameworks, i.e. maybe `roundevenf` is available in newer SDKs?)
  - [x] enable polly by default again and test (see [this comment](https://github.com/NixOS/nixpkgs/pull/194634#discussion_r1064089830))
    + [ ] `follow up PR` test/fix `enablePolly` in `llvmPackages_{12,13,14}`
  - [ ] update this PR with the changes from:
    + [x] #190908
    + [x] #181764
    + [x] #186575
       * [x] verify still needed; add a regression passthru test?
           - appears to be still needed
           - [ ] `follow up PR` can add a regression test that links against a symbol in `libclang-rt` and test against `clangNoLibc` (with lsan/asan/ubsan/fuzzer variants tested too)
    + [x] #193636
       * [x] verify still needed
       * update: wasn't able to reproduce; the test case in #151879 works fine on Linux and macOS and the extra header search dirs don't seem to be present
       * [ ] `follow up PR` add a regression passthru test?
    + [x] #185766
       * [x] verify still needed; add a regression passthru test?
           - appears to be no longer needed; `libc++abi.so` didn't seem to be linked against older `libc++abi` on non-darwin anyways (where the default stdenv wasn't LLVM based) and now we unconditionally use the clang from the same package set which has `libcxx` set to `null` and thus [doesn't try to link in any `libc++abi`](https://github.com/Itaros/nixpkgs/blob/b060076e21257cd46b5bf8e83e1c3efa61187a76/pkgs/build-support/cc-wrapper/default.nix#L374-L378)
           - [ ] `follow up PR` can still add a regression test (gated on `enabledShared` in `libcxxabi`) that looks at the output of `llvm-readelf --needed-libs lib++abi.{dylib/so}` and scans it for `libc++abi` deps that *aren't* the `libc++abi` being scanned
    + [x] #196909
    + [x] #191372 ?
    + [x] #190936
      * [ ] TODO: test
    + [x] #82131
      * [ ] TODO: test
    + [x] #199844
      * [ ] `follow up PR` could do with a regression test or two
    + [x] #197674
      * [ ] TODO: test
    + [x] #184408
    + [x] #205355
    + [x] #193004
    + [x] #201268? need to double check but like #185766 I don't think this is needed
    + [x] #201485? don't think this is needed either, need to verify
    + [x] #211401
    + [x] #211230
    + [x] #211161
    + [x] #206742
      * https://github.com/NixOS/nixpkgs/commit/33afbf39f6f2a6b37e99f070ba7d17a28c416d02#diff-8ebeb076fd6d6845a2a4af53beeeed54b5e15b0e28d79a32cb15db0fa394b645
    + [x] #211687
      * https://github.com/NixOS/nixpkgs/commit/f5e63a0e9e4b1846964dcaa61a5325b7b70a3a39#diff-3e0243503064c4638bf30720e8c271b4589a7bf114b4e92ebbee2f708040b2e4

  - [ ] inflight PRs (if these are merged before this PR we should duplicate their changes onto `llvmPackages_15`; if this PR is merged first we should update these PRs to change `llvmPackages_15`) — not an exhaustive list:
    + [ ] #207863
    + [ ] #173498
    + [ ] #163314
    + [ ] #207325
    + [ ] #155489
    + [ ] #144302 (also not in `_14` yet)
    + [ ] #163878
    + [ ] #181108
    + [ ] #211728
      * https://github.com/NixOS/nixpkgs/pull/125132/commits/8f80568885d1b37cccbede85143c00711b19390c

Checks:
  - [x] `llvmPackages_15.*`
  - [x] passthru tests
  - [x] test cross / use as a cross compiler with [this script](https://gist.github.com/rrbutani/32db35ba9fe0f2183aab3d8f8410ce89)
     + only focusing on this passing _eval_ successfully for now
         * i.e.:
           - `nix path-info  --file ./test.nix --derivation`
           - `nix path-info  --file ./test.nix --derivation --arg systems '[ "aarch64-darwin" "x86_64-darwin" ]' --arg testStdenvPackages '[]'`
     + and checking that the following don't regress:
        * [ ] `pkgsCross.x86_64-freebsd.boost` (with `llvmPackages = llvmPackages_15`)
          - i.e. `nix build --expr '(import ./. { system = "x86_64-linux"; overlays = [(f: p: { llvmPackages = f.llvmPackages_15; })]; }).pkgsCross.x86_64-freebsd.boost'`
          - this is currently broken in `libcxx`
  - [x] rdeps with `nixpkgs-review`
     + not applicable since we're not bumping `llvmPackages_latest`

---

Closes #191132.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] i686-linux
  - [x] aarch64-linux
  - [ ] armv7l-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/194634
base-commit: 91706d179862f3311fa5d27474ffb477a6070f44
