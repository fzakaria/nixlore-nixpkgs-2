From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to use cargo-binutils ?
Date: Sat, 08 May 2021 09:32:57 +0000
Message-ID: <122166.c835244648@nixpkgs.nixlore.dev>
In-Reply-To: <122166@nixpkgs.nixlore.dev>
References: <122166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122166#issuecomment-835244648
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your quick answer!
```
❯ cargo version
cargo 1.49.0
```
Here is how my shell.nix looks like
```
{ pkgs ? import <nixpkgs> { } }:

with pkgs;

let
  # define packages to install with special handling for OSX
  shellBasePackages = [
    cargo-binutils
    openocd
    rustc
    cargo
    rustfmt
    clippy
    minicom
    gcc-arm-embedded
  ];

  shellBuildInputs = shellBasePackages ++ lib.optional stdenv.isLinux inotify-tools
    ++ lib.optionals stdenv.isDarwin
    (with darwin.apple_sdk.frameworks; [ CoreFoundation CoreServices ]);

  # define shell startup command
  shellHooks = ''
  '';

in

mkShell
{
  buildInputs = shellBuildInputs;
  shellHook = shellHooks;
  RUST_SRC_PATH = "${pkgs.rust.packages.stable.rustPlatform.rustLibSrc}";
}
```
