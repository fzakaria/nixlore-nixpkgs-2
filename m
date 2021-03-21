From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building rust lib with wasm-pack is not reproducible
Date: Sun, 21 Mar 2021 21:37:14 +0000
Message-ID: <112535.c803664109@nixpkgs.nixlore.dev>
In-Reply-To: <112535@nixpkgs.nixlore.dev>
References: <112535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112535#issuecomment-803664109
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I found a workaround for this, but maybe there's a better solution. From what I understand, Rust builds with nix aren't reproducible at all, unless you're using an overlay that specifically re-packages Rust and Cargo and handles the toolchain management. There's two options here: the [mozilla overlay](https://github.com/mozilla/nixpkgs-mozilla) and the [oxalica overlay](https://github.com/oxalica/rust-overlay). The latter is specifically geared to be 100% reproducible, while the former actually pulls package hashes on-demand as I understand it, meaning you need a network connection to build.

So for my setup, I went with the latter. This is my minimal `shell.nix` that works perfectly for building a crate with wasm-pack:
```nix
# Use nixpkgs with oxalica rust-bin overlay
let
  rust_overlay = import (builtins.fetchTarball
    "https://github.com/oxalica/rust-overlay/archive/master.tar.gz");
  nixpkgs = import <nixpkgs> { overlays = [ rust_overlay ]; };
  rust_channel = nixpkgs.rust-bin.fromRustupToolchainFile ./rust-toolchain;
in
# Avoid typing `nixpkgs.` before each package name
with nixpkgs;

# Define the shell
pkgs.mkShell {
  nativeBuildInputs = [
    rust_channel # Full rust from overlay, includes cargo
    nodePackages.npm # For all node packages
    wasm-pack # Compiling to WASM and packing with web-stuff
  ];
}
```
So this is great, but I wonder if maybe something like this overlay should be the default way to install rust tooling.
