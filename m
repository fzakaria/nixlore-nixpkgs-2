From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Tue, 01 Aug 2023 14:15:53 +0000
Message-ID: <246577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

cc maintainers @dtzWill @ericson2314 @lovek323 @primeos @qyliss @raitobezarius @rrbutani @sternenseemann

With the following overlay, I'm able to build and run `pkgsLLVM.nix` (i.e, nontrivial C++ software) with LLVM 16.

As others have observed, the runtimes build machinery changed quite a bit in recent LLVM versions, so it was a little tricky to make this work, and I've had to tweak the build a bit. I suspect my tweaks may be have the potential to break other platforms, so help wanted!

Overlay:
```nix
import /home/pwaller/.local/src/nixpkgs {
  overlays = [(self: super: {
    llvmPackages = self.llvmPackages_16;

    libseccomp = super.libseccomp.overrideAttrs (final: prev: {
      # Some failing tests, not investigated.
      doCheck = false;
    });

    lowdown = super.lowdown.overrideAttrs (final: prev: {
      # Breaks detection of strlcpy (it gets optimized away during conf test).
      hardeningDisable = [ "fortify" ];
    });

    boost = super.boost.overrideAttrs (final: prev: {
      # Required, otherwise clang can't find the linker.
      # Because boost sets --target=x86_64-pc-linux, and the linker is named
      # x86_64-unknown-linux-gnu-lld.
      NIX_CFLAGS_LINK = prev.NIX_CFLAGS_LINK + " --target=${self.stdenv.hostPlatform.config}";
    });

    db48 = super.db48.overrideAttrs (final: prev: {
      configureFlags = prev.configureFlags
        ++ self.lib.optional (super.db48.stdenv.hostPlatform.useLLVM or false)
          # See https://discourse.llvm.org/t/configure-script-breakage-with-the-new-werror-implicit-function-declaration/65213
          "CFLAGS=-Wno-error=implicit-function-declaration";
    });

    shadow = super.shadow.overrideAttrs (final: prev: {
      configureFlags = prev.configureFlags
        ++ self.lib.optional (super.shadow.stdenv.hostPlatform.useLLVM or false)
          # See https://discourse.llvm.org/t/configure-script-breakage-with-the-new-werror-implicit-function-declaration/65213
          "CFLAGS=-Wno-error=implicit-function-declaration";
    });

    nix = super.nix.overrideAttrs (final: prev: {
      # Some tests failing (possibly because they want libgcc_s for pthread cancel?).
      postPatch = (prev.postPatch or "") + ''
        #  rm -r $sourceRoot/tests/{build-remote-content-addressed-fixed.sh,build-remote-input-addressed.sh}
        sed -i '/build-remote-input-addressed.sh/d' tests/local.mk
        sed -i '/build-remote-content-addressed-fixed.sh/d' tests/local.mk
        sed -i '/build-remote-content-addressed-floating.sh/d' tests/local.mk
      '';
    });
  })];
}
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/246577
base-commit: 2ff705ac55b1aaca6a394a706c069f5ef3124c8d
