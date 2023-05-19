From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: enable Rust (rust-for-linux) in kernel builds (pkgs.linuxKernel.manualConfig)
Date: Fri, 19 May 2023 17:15:00 +0000
Message-ID: <232861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232861
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Problem

I want to compile <https://github.com/Rust-for-Linux/linux> in Nix so that the kernel keeps `CONFIG_RUST=y` and does not silently drop it during the build. The generated `./scripts/target.json` file must also be kept to enable (out-of-tree) module builds. This requires changes in `pkgs.linuxKernel.manualConfig`.

I use the following Nix code to build the kernel. It uses the nixpkgs changes that are also part of this PR.

Nix code:
```nix
{ lib
, pkgs
, rustc
, rust-bindgen
}:

let
  src =
    let
      rev = "bc22545f38d74473cfef3e9fd65432733435b79f";
    in
    builtins.fetchTarball {
      url = "https://github.com/Rust-for-Linux/linux/archive/${rev}.tar.gz";
      sha256 = "sha256:18mxvk1l97448m9s55zc60nlgwb5dnzl1akpz12xyvigc5kz3q7r";
    };
  # Function that builds a kernel from the provided Linux source with the
  # given config.
  buildKernel = pkgs.linuxKernel.manualConfig {
    inherit (pkgs) stdenv lib;

    inherit src;
    # This is a valid config file with activated Rust support. It works
    # with regular builds (outside of Nix)
    configfile = ./kernel.config;

    # Required so that the kernel activates Rust support. 
    # Uses my local Nix fork at the moment
    # -> https://github.com/NixOS/nixpkgs/pull/232861/files
    extra-build-dependencies = [ rustc rust-bindgen ];

    version = "6.3";
    # Probably that's a weird nixpkgs upstream thingy. Linux 6.3 wants
    # "6.3.0" instead of "6.3".
    modDirVersion = "6.3.0";

    allowImportFromDerivation = true;

    extraMakeFlags = [
      # Helps to detect the output of the rust_is_available.sh script.
      "V=12"
    ];
  };
in
buildKernel
```
***Edit:*** If `CONFIG_RUST=y` is kept properly, `./scripts/target.json` should also be kept because of

https://github.com/NixOS/nixpkgs/blob/4645ea3569ab7cc4fdc617503f7e54655512a54c/pkgs/os-specific/linux/kernel/manual-config.nix#L363-L364

For example, "rustc" and "rust-bindgen" are required to be present in very specific versions for Linux's early Rust support. Hence, it is handy to optionally pass such deps.

When I build an out-of-tree Rust module like this
```nix
{ gitignoreSource
, lib
  # The Linux kernel Nix package for which this module is compiled.
, kernel
, stdenv
, rust-bindgen
, rustc
}:

stdenv.mkDerivation rec {
  pname = "qemu-debugcon-driver";
  version = "0.1";

  src = gitignoreSource ../src;

  setSourceRoot = ''
    export sourceRoot=$(pwd)/source
  '';

  nativeBuildInputs = kernel.moduleBuildDependencies
    ++
    # Rust-specific module build depenendencies not specified out-of-the-box in Nix.
    [ rust-bindgen rustc ]
  ;

  makeFlags = kernel.makeFlags ++ [
    "-C"
    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
    "M=$(sourceRoot)"
  ];

  buildFlags = [ "modules" ];
  installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
  installTargets = [ "modules_install" ];

  meta = with lib; {
    description = "A QEMU Debugcon Driver for Linux";
    platforms = platforms.linux;
  };
}
```
It always fails with `target file "./scripts/target.json" does not exist`.

This file is only generated if `CONFIG_RUST=y` and `RUSTC=$(which rustc) BINDGEN=$(which bindgen) scripts/rust_is_available.sh -v` succeeds. ~~I think that with my changes, the kernel build correctly recognizes Rust and that `scripts/rust_is_available.sh` succeeds. However, I'm not sure if `./scripts/target.json` is really generated and if it's kept for the out-of-tree build or is discarded. I suppose that the Nix build environment is already capable of keeping these kind of files.~~ Please look at the discussion as we figured new things out along the way.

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/232861
base-commit: 773fa128c1feb45021cc2f06eea5e36e955b4057
