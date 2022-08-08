From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix gdb static compile staging
Date: Mon, 08 Aug 2022 20:04:54 +0000
Message-ID: <185708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185708
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This sits on top of https://github.com/NixOS/nixpkgs/pull/185598 (but doesn't strictly speaking need to, only to avoid merge conflicts). The change from this is the commit [gdb: Remove unused "--disable-shared" "--enable-static"](https://github.com/NixOS/nixpkgs/commit/546a99e6793490e5938f0f1819e903cbd78ed127):

    gdb: Remove unused "--disable-shared" "--enable-static"

    It is unused as without the previous commit (--disable-inprocess-agent)
    GDB should have failed to compile, and for pkgsStatic the
    `--enable-static` should be automatically added.

    These flags were added in f8741c38cd546e3ff18ce9d708de14ff2aae68ab by John Ericson in 2017

            binutils, gdb: Do not expose libbfd or libopcodes, and be multitarget

            There are separate derivations for these libraries and we don't want
            conflict. Multitarget is generally more useful, and will eventually
            speed up cross builds, so why not?!

            [...]
            @@ -58,10 +59,16 @@ stdenv.mkDerivation rec {
               configurePlatforms = [ "build" "host" ] ++ stdenv.lib.optional (targetPlatform != hostPlatform) "target";

               configureFlags = with stdenv.lib; [
            -    "--with-gmp=${gmp.dev}" "--with-mpfr=${mpfr.dev}" "--with-system-readline"
            -    "--with-system-zlib" "--with-expat" "--with-libexpat-prefix=${expat.dev}"
            -  ] ++ stdenv.lib.optional (!pythonSupport) "--without-python"
            -    ++ stdenv.lib.optional multitarget "--enable-targets=all";
            +    "--enable-targets=all" "--enable-64-bit-bfd"
            +    "--disable-install-libbfd"
            +    "--disable-shared" "--enable-static"
            +    "--with-system-zlib"
            +    "--with-system-readline"
            +
            +    "--with-gmp=${gmp.dev}"
            +    "--with-mpfr=${mpfr.dev}"
            +    "--with-expat" "--with-libexpat-prefix=${expat.dev}"
            +  ] ++ stdenv.lib.optional (!pythonSupport) "--without-python";

               postInstall =
                 '' # Remove Info files already provided by Binutils and other packages.
            [...]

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/185708
base-commit: 67f5b5a85dbb2e134af310e4cf2e9296132f15d5
