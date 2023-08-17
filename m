From: "peacememories" <peacememories@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trying to cross-compile with buildRustPackage from macOS fails.
Date: Thu, 17 Aug 2023 18:21:25 +0000
Message-ID: <249679.c1682757652@nixpkgs.nixlore.dev>
In-Reply-To: <249679@nixpkgs.nixlore.dev>
References: <249679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249679#issuecomment-1682757652
X-GitHub-Login: peacememories
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update - I tried `fenix` and `naersk` for cross compiling and I've gotten further, but now I'm stuck again. The project I am building depends on libsqlite3, and therefore fails with `/nix/store/l358blr4dfgb3arympc0a88n531f6pj4-x86_64-unknown-linux-musl-binutils-2.40/bin/x86_64-unknown-linux-musl-ld: cannot find -lsqlite3: No such file or directory`.
I tried adding `buildInputs = [pkgs.pkgsCross.musl64.sqlite];` to the naersk definition, but this does not seem to help.

Full default.nix
```nix
{pkgs ? import <nixpkgs> {}}: let
  fenix = builtins.getFlake "github:nix-community/fenix/monthly";
  naersk = builtins.getFlake "github:nix-community/naersk";
  target = "x86_64-unknown-linux-musl";
  toolchain = with fenix.packages.${builtins.currentSystem};
    combine [
      minimal.cargo
      minimal.rustc
      targets.${target}.latest.rust-std
    ];
in
  (naersk.lib.${builtins.currentSystem}.override {
    cargo = toolchain;
    rustc = toolchain;
  })
  .buildPackage {
    src = ./.;
    buildInputs = [
      pkgs.pkgsCross.musl64.sqlite
    ];
    CARGO_BUILD_TARGET = target;
    CARGO_TARGET_X86_64_UNKNOWN_LINUX_MUSL_LINKER = let
      inherit (pkgs.pkgsCross.musl64.stdenv) cc;
    in "${cc}/bin/${cc.targetPrefix}cc";
  }
```
Of course I'd love to get `buildRustPackage` working fully, but in the meantime getting the naersk workflow running would be very helpful.
