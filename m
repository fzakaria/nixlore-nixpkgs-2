From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking Issue for `llvmPackages_15` changes
Date: Fri, 27 Jan 2023 22:22:44 +0000
Message-ID: <213033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213033
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue tracks the work left over from #194634.

### Fixes/missed patches for LLVM 15
  - [x] missing attrs: #213497 (thanks @Et7f3!)
  - [x] should be applied to LLVM 15: #207863
  - [x] need to apply #193636 after all; see [here](https://github.com/NixOS/nixpkgs/issues/191152#issuecomment-1429029003)
     + #217825
  - [x] #214524 (#216273)
  - [x] fix the license change: #217906
  - [x] #218657
  - [x] apply #212498: #218676
  - [x] #217042
  - [x] drop the `compiler-rt` sigtool codesigning patch: #218800

##### In-flight
 - [ ] #220520
 - [ ] #220595
 - [ ] #207325
 - [ ] #196006

### Unifying `llvmPackages_git` with `llvmPackages_15`
  - [x] #211225
  - [x] #217824
  - [x]  `compiler-rt` fixes: #217844
  - [x] use ninja: #218620
  - [x] #218657
  - [x] #218671
  - [x] #218799
  - [x] enable polly: #218806
  - [x] #218865
  - [x] `libcxx` stdenv change: #220527
  - [x] #218640
  - [x] enable `llvm` tests on darwin: #222220
  - [x] disable iOS simulator targets in `compiler-rt`: #223256
  - [x] misc `libcxx` changes: #223255
  - [x] #222901
  - [x] apply #205355: #222902
  - [x] openmp apply #197674: #222903
  - [x] apply #207863
  - [x] bump to LLVM 15: #222894

Tracking the current state of `llvmPackages_git` (i.e. all the PRs listed above applied) here: [`rrbutani/tracking/llvm-git-parity`](https://github.com/NixOS/nixpkgs/compare/master...rrbutani:nixpkgs:tracking/llvm-git-parity?expand=1)

### LLVM Package Set Updates
  - [ ] bump `llvmPackages_latest` (#213202)
  - [x] backport `llvmPackages_15` (#213092, #213093)

----

### Tests and additional coverage:
  - [ ] libcxx tests
    + [ ] `x86_64-darwin` (@Et7f3)
    + [ ] other platforms
  - [ ] [cc-wrapper tests for sanitizers](https://github.com/NixOS/nixpkgs/blob/86a387351acf96b7137f5f385d978bf3681c7239/pkgs/test/cc-wrapper/default.nix#L4-L8)
  - [ ] extra cc-wrapper tests for PGO, perhaps?
  - [ ] [stdenv tests](https://github.com/NixOS/nixpkgs/blob/3a2e5671843bd21ec71a8a29262a96b03bde2239/pkgs/top-level/release.nix#L218-L220) on other platforms
  - [ ] fix these: [1](https://github.com/NixOS/nixpkgs/blob/3a2e5671843bd21ec71a8a29262a96b03bde2239/pkgs/top-level/release.nix#L79-L86), [2](https://github.com/NixOS/nixpkgs/blob/3a2e5671843bd21ec71a8a29262a96b03bde2239/pkgs/top-level/release.nix#L114-L131), [3](https://github.com/NixOS/nixpkgs/blob/3a2e5671843bd21ec71a8a29262a96b03bde2239/pkgs/top-level/release.nix#L149) (either remove or decide that these *should* gate channel advancement)

### Issues/bugs:
  - [ ] fix use as a cross-compiler targeting FreeBSD (`libcxx` currently fails to build)
  - [ ] fix `pkgsStatic.llvmPackages_15`
  - [ ] follow up on the `armv7l` build (didn't finish building before #194634 was merged)
  - [ ] the [three failing `x86_64-darwin` LLVM tests](https://github.com/NixOS/nixpkgs/pull/194634/commits/eafb8fbd3215f0fe6b1d4a0360a9c4f761677179)
    + [ ] [one](https://github.com/NixOS/nixpkgs/pull/194634/commits/eafb8fbd3215f0fe6b1d4a0360a9c4f761677179#diff-e92a428f0a6f1217859727cec3f31212bd0bb5dbac461b87c30f52ebc513a8d6R157-R169): `roundevenf` isn't present on `x86_64-darwin`; unclear if this is expected or not
    + [ ] [two](https://github.com/NixOS/nixpkgs/pull/194634/commits/eafb8fbd3215f0fe6b1d4a0360a9c4f761677179#diff-e92a428f0a6f1217859727cec3f31212bd0bb5dbac461b87c30f52ebc513a8d6R171-R200): `sw_vers` on `aarch64-darwin` links against frameworks (`CoreFoundation`) outside the sandbox
    + [ ] [three](https://github.com/NixOS/nixpkgs/pull/194634/commits/eafb8fbd3215f0fe6b1d4a0360a9c4f761677179#diff-e92a428f0a6f1217859727cec3f31212bd0bb5dbac461b87c30f52ebc513a8d6R202-R204): crash in a `dsymutil` test

### Future Work/Wishlist

(not tracked by this issue; will point to issues here as we begin working on these things)

  - common LLVM function across the package sets
  - LLVM 16
  - updating `llvmPackages_git` to tip-of-tree
  - bumping `llvmPackages` to newer LLVM
  - MLIR
  - BOLT
  - auto updater
  - splitting `useLLVM`
  - expanding test coverage (i.e. enabling `doCheck` on more packages/platforms)
  - adding regression tests for the stdenv(s)
  - building LTO/PGO/bolt optimized binaries in the `llvmPackages` sets
  - reducing closure size of LLVM by splitting out the `.a` files in `lib` outputs? (but in a way that doesn't break users of LLVM static libs..)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213033
