From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgsCross.x86_64-netbsd.buildPackages.gcc: fix build
Date: Sun, 13 Dec 2026 12:57:46 +0000
Message-ID: <601843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601843
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213125746.6FbsckgcJFhnMOhA8O1sMSEzQdtJ0aDXY1VJWdaCUEA@z>

Building monolithic `gcc` as a cross-compiler for NetBSD currently fails `libatomic`'s configure check "whether the C compiler works" with:
```
ld.bfd: /build/build/./gcc/crtbegin.o: relocation R_X86_64_32 against
hidden symbol `__TMC_END__' can not be used when making a PIE object
ld.bfd: failed to set dynamic section sizes: bad value
```
Bisection shows that this regression was introduced with ccc56d1a79ff2a0f528cecf5e36eb76beaacc8c0, which enabled PIE by default. Note: The build failure for `pkgsCross.x86_64-netbsd.buildPackages.gcc` is only visible at this commit when applying both 000869995e5e80069aa5e8ebb3400d92b4ee902f and 3eb8f134a0e6beac80b4bba80e793b3957011593 to fix the build of dependencies.

This does not come up with regular `pkgsCross.x86_64-netbsd.stdenv`, because d67ee71d40f72d126ca97250f1f853bbefd8edab switched that to use gcc-ng. However, monolithic gcc is still required to build `pkgsCross.x86_64-netbsd.clangStdenv`.

Even though gcc-ng also enables PIE by default, the build succeeds here. My understanding is, that this is because of at least one of:
1. `libgcc` is built separately from `gcc`, and only the latter enables the PIE by default flag. This in turn leads `libgcc`'s makefile to define `CRTSTUFF_FLAGS` without `-no-pie`.
2. The separately built libraries, such as `libatomic`, depend on `libc`'s `crtbegin.o`, not the one created by GCC during the monolithic build.

Inspecting both versions of `crtbegin.o` with `objdump -r` tells me that the monolithic GCC variant uses the above mentioned `R_X86_64_32` relocation type, while both `libc`'s and gcc-ng's use `R_X86_64_PC32`. As mentioned earlier this comes from adding `NO_PIE_CFLAGS` in `CRTSTUFF_FLAGS` in `libgcc`'s makefile. This was introcued in GCC with https://gcc.gnu.org/cgit/gcc/commit/?id=428b381275bc95032274440f02d7719225de2c17, but the commit message does not give a reason for it. However, the initial patch send to GCC's mailing list at https://gcc.gnu.org/legacy-ml/gcc-patches/2013-11/msg01515.html mentions the following:

> We can't compile the compiler or the crt stuff with -fPIE it will
> brake the PCH and the crtbegin and crtend files.

Apparently this lead to build failures for NetBSD eventually, which were reported in https://gcc.gnu.org/bugzilla/show_bug.cgi?id=87221. NetBSD then temporarily carried a patch to add `-fPIC` to `CRTSTUFF_FLAGS`, before this was "fixed" in GCC with https://gcc.gnu.org/cgit/gcc/commit/?id=a0f503a0f4335a7ff8958d2e15df03d62c1dcd92. Unfortunately, that fix does not seem to work for us.

There are probably other angles to tackle this from, one could:
- try to use `libc`'s crtbegin/crtend use over GCC's when building monolithic GCC.
- see whether `clangStdenv` could be built with gcc-ng for NetBSD (personally not interested in that, because I'm looking at NetBSD due to its no-AI-policy, and gcc-ng has a lot of LLM-written code...).
- investigate why the NetBSD specific startfile spec (using `crtbeginS.o` for PIE) does not take effect in our case.

Note: The patch doesn't apply cleanly for versions <16, although it is very likely to work just fine as well. I didn't bother to try fixing older versions, yet - this could be done once actually needed.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] x86_64-linux (cross from aarch64)
  - [x] x86_64-linux (musl; cross from aarch64)
  - [x] aarch64-linux
  - [x] aarch64-linux (musl)
  - [x] aarch64-darwin
  - [x] x86_64-netbsd (cross from linux)
  - [ ] ~~x86_64-freebsd (cross from linux)~~ (fails python filelock's tests somewhere in the chain)
  - [ ] ~~x86_64-openbsd (cross from linux)~~ (fails python filelock's tests somewhere in the chain)

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601843
base-commit: 0287a8620d0c1c9f89b2037e18b43e8fd0a23849
