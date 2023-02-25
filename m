From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Sat, 25 Feb 2023 14:54:05 +0000
Message-ID: <218265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT of 2023-04-01: linking the old libstdc++ [was a mistake](https://github.com/NixOS/nixpkgs/pull/223664#issuecomment-1492790282); we should link the newest possible libstdc++, even if we use an older compiler; libstdc++ if backwards-compatible in the sense that if a process loads a newer libstdc++ first, and then loads a library built against an older libstdc++, everything should work just fine

---

This PR is a rather dirty hot-fix needed to resume [caching cuda-enabled packages](https://app.cachix.org/cache/cuda-maintainers). I hope we can just merge this and remove the scum later

This PR specifically does not address the issue of downstream packages (like torch) consuming several major versions of gcc and libstdc++ (one from `stdenv`, and one from `cudatoolkit.cc`)

###### Desiredata
- [x] NVCC uses a compatible backend by default

    E.g. cuda11 uses `gcc11` and links to `gcc11.cc.lib`, even if `stdenv` is at `gcc12`. This means successful buildPhase-s
- [ ] No runtime linkage errors

    E.g. no ```libstdc++.so.6: version `GLIBCXX_3.4.30' not found``` after a successful build. This means successful checkPhase-s
- [ ] In default configuration, a downstream package's runtime closure only includes one toolchain

    E.g. we don't link cached packages against multiple versions of `libstdc++.so` at once, and maybe there's a warning if we accidentally try to. This means smaller closures and fewer conflicts

###### Description of changes

This is a hot-fix to un-break cuda-enabled packages (like tensorflow, jaxlib, faiss, opencv, ...) after the gcc11->gcc12 bump. We should probably build the whole downstream packages with a compatible stdenv (such as gcc11Stdenv for cudaPackages_11), but just pointing nvcc at the right compiler seems to do the trick

We already used this hack for non-redist cudatoolkit. Now we use it more consistently.

This commit also re-links cuda packages against libstdc++ from the same "compatible" gcc, rather than the current stdenv. We didn't test if this is necessary -> need to revise in further PRs

NOTE: long-term we should make it possible to override -ccbin and use e.g. clang
NOTE: the `NVCC_PREPEND_FLAGS` line pollutes build logs with warnings when e.g. cmake appends another `-ccbin`

###### Things done

- Built on platform(s)
  - [x] x86_64-linux:
    - [x]  `python3Packages.jaxlib`,
    - [x]  `opencv4`,
    - [x] `python3Packages.opencv4`
    - [x]  `faiss`,
    - [x] `python3Packages.torch`
    - [ ] `python3Packages.torchvision`: still fails
- [ ] Tested, as applicable: ...
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Related
- https://github.com/NixOS/nixpkgs/issues/217878
- https://github.com/NixOS/nixpkgs/pull/218035

###### Notify maintainers

@NixOS/cuda-maintainers @ConnorBaker @mcwitt

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218265
base-commit: 48269da3158b02e6314ec6756333301311d9b759
