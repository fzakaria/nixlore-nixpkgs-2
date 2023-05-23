From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable Rust (rust-for-linux) in kernel builds (pkgs.linuxKernel.manualConfig)
Date: Tue, 23 May 2023 09:56:24 +0000
Message-ID: <232861.c1558949615@nixpkgs.nixlore.dev>
In-Reply-To: <232861@nixpkgs.nixlore.dev>
References: <232861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232861#issuecomment-1558949615
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment, I'm still fighting the problem that `manualConfig` always silently discards `CONFIG_RUST=y`, but only with the version from nixpkgs/master. On nixpkgs/22.11, I think, this doesn't happen.

Input config:
```shell
$ bat nix/my-input.config | grep -i rust | sort
CONFIG_HAVE_RUST=y
# CONFIG_RUST_BUILD_ASSERT_ALLOW is not set
CONFIG_RUSTC_VERSION_TEXT="rustc 1.66.0 (69f9c33d7 2022-12-12)"
CONFIG_RUST_DEBUG_ASSERTIONS=y
CONFIG_RUST_IS_AVAILABLE=y
CONFIG_RUST_OVERFLOW_CHECKS=y
CONFIG_RUST=y
# end of Rust hacking
# Rust hacking
```
Output config
```shell
$ bat ./result/.config | grep -i rust | sort
CONFIG_HAVE_RUST=y
# end of Rust hacking
# Rust hacking
```
If I add `make LLVM=1 rustavailable` (which calls `scripts/rust_is_available.sh`) to the `postPatch` step of `manualConfig`, I also see that "Rust is available!". Hm..   I do not understand why `CONFIG_RUST_IS_AVAILABLE=y` is always dropped. If I have a very similar environment in the shell, i.e., no Nix derivation, it works fine.

Here's my latest setup and kernel config: <https://github.com/phip1611/qemu-debugcon-linux-driver/pull/2/files>

To build the Linux kernel with Rust support locally in a shell, I've `cd`ed into the  repo, linked the `nix` dir from my project to `nix`, and use the following nix shell:
```nix
let
  sources = import ./nix/sources.nix;
  rust-bindgen = (import sources.bindgen-nixpkgs { }).rust-bindgen;
  pkgs = import sources.nixpkgs { };
in
pkgs.mkShell {
  nativeBuildInputs = (with pkgs; [
    binutils
    bc
    bison
    elfutils
    flex
    gcc
    gnumake
    ncurses
    openssl
    pahole
    python3
    zlib
    rustup
    which
  ])
  ++ [ rust-bindgen ]
  ;
}
```
and execute `$ nix-shell --pure --run "make bzImage -j 8"`. This works and the Rust support is kept.
