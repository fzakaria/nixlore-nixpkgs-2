From: "peacememories" <peacememories@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Trying to cross-compile with buildRustPackage from macOS fails.
Date: Thu, 17 Aug 2023 05:14:29 +0000
Message-ID: <249679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249679
X-GitHub-Login: peacememories
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to build a rust package on macOS with Apple Silicon for other platforms, the rust compiler fails to build.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a blank rust project with `cargo init`
2. Add the following `default.nix` file

    ```nix
    {pkgs ? import <nixpkgs> {}}: let
      pkgsCross = pkgs.pkgsCross.gnu64;
      buildRustPackage = pkgsCross.rustPlatform.buildRustPackage;
    in
      buildRustPackage {
        pname = "test";
        name = "test";
        src = ./.;
        cargoLock = {lockFile = ./Cargo.lock;};
      }
    ```
3. Try to run `nix-build`
4. Observe the [error log](https://gist.github.com/peacememories/41655e95b84f36461afb89a7a4e53f51)

### Expected behavior
A cross compiled binary should be created

### Additional context

Since [this section](https://github.com/NixOS/nixpkgs/blob/4fc53b59aecbc25c0e173163d60155f8fca14bfd/doc/languages-frameworks/rust.section.md#cross-compilation) mentions that the rust compiler does not actually have to be built for cross compiling, I tried a different approach:
```nix
{pkgs ? import <nixpkgs> {}}: let
  buildRustPackage = pkgs.rustPlatform.buildRustPackage;
in
  buildRustPackage {
    pname = "test";
    name = "test";
    src = ./.;
    cargoLock = {lockFile = ./Cargo.lock;};
    target = "x86_64-unknown-linux-gnu";
  }
```
Using this method the build *is* successful, but it results in a macOS binary rather than a cross compiled binary. This is because cargo is still run with `--target aarch64-apple-darwin`

### Notify maintainers

@figsoda (extracted from the blame of `buildRustPackage`, I don't know how to find the maintainer of a function)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.5`
 - channels(gabriel): `"darwin, home-manager-23.05.tar.gz"`
 - channels(root): `"nixpkgs-23.05-darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249679
