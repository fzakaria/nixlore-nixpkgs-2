From: "MiscStuff839" <MiscStuff839@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cargo doesnt identify rust-toolchain.toml
Date: Wed, 29 Jun 2022 13:56:56 +0000
Message-ID: <179575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179575
X-GitHub-Login: MiscStuff839
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. clone <repo no longer exists>
2. run `nix-build default.nix`

### Build log
```
this derivation will be built:
  /nix/store/mn12nnx901q76ddk38rpryzb9cpmjhcn-ros-0.1.0.drv
building '/nix/store/mn12nnx901q76ddk38rpryzb9cpmjhcn-ros-0.1.0.drv'...
unpacking sources
unpacking source archive /nix/store/znpmyxzm8n92mbqjhpc8b4qq18lp0rqw-ROS
source root is ROS
patching sources
configuring
no configure script, doing nothing
building
Building kernel
    Updating crates.io index
 Downloading crates ...
  Downloaded bootloader v0.9.22
error: "/nix/store/slmsxfx879zlkdcr1vmm0nlacj9dhwqv-rustc-1.61.0/lib/rustlib/src/rust/Cargo.lock" does not exist, unable to build with the standard library, try:
        rustup component add rust-src
Error: Kernel build failed.
Stderr: 
error: builder for '/nix/store/mn12nnx901q76ddk38rpryzb9cpmjhcn-ros-0.1.0.drv' failed with exit code 1
```
### Additional context
My rust-toolchain.toml
```
[toolchain]
channel="nightly"
components = ["rust-src", "llvm-tools-preview", "cargo"]
targets = ["x86_64-ros"]
```
x86_64-ros.json
```
{
    "llvm-target": "x86_64-unknown-none",
    "data-layout": "e-m:e-i64:64-f80:128-n8:16:32:64-S128",
    "arch": "x86_64",
    "target-endian": "little",
    "target-pointer-width": "64",
    "target-c-int-width": "32",
    "os": "none",
    "executables": true,
    "linker-flavor": "ld.lld",
    "linker": "rust-lld",
    "panic-strategy": "abort",
    "disable-redzone": true,
    "features": "-mmx,-sse,+soft-float"
}
```
The problem is that cargo is not identifying rust-toolchain.toml.

### Notify maintainers
@retrry

### Metadata
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/ym48rw2727g45akp4bd6bgng9wwil5y5-nix-info
copying path '/nix/store/ym48rw2727g45akp4bd6bgng9wwil5y5-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-39-generic, Ubuntu, 22.04 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(perseus): `"nixpkgs"`
 - nixpkgs: `/home/perseus/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179575
