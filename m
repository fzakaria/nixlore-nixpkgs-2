From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust `wasm32-unknown-unknown` backend
Date: Fri, 12 Jun 2020 13:46:31 +0000
Message-ID: <89426.c643278990@nixpkgs.nixlore.dev>
In-Reply-To: <89426@nixpkgs.nixlore.dev>
References: <89426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89426#issuecomment-643278990
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: #70238

It looks like LLVM and the Rust compiler itself are already built with wasm support, it's just that we don't have a Rust libstd build in place.

I was playing around with this a little bit, and have this so far: https://github.com/NixOS/nixpkgs/compare/master...stephank:feat-rust-wasm

That adds a `rustPlatform.libstd` function which takes a target string (crude) and creates a derivation for building libstd by itself. I also added a `rustPackages.libstd-wasm32` with the idea that CI could pick this up.

Idea was (with some more work) to have a selection of prebuilt libstd targets available that could be added to the Rust platform somehow, plus the user could always add more libstd targets by building from source.

But experimenting with what I have so far, it's already raising some issues:

 - I'm reusing the rustc build infra, but duplicating some code from `rustc.nix`. Not sure if we can do better at code sharing, or build libstd directly with `buildRustPackage`. (Another downside of using rustc build infra is that it's also rebuilding the bootstrap tool every time.)

 - I don't know how to add additional libstd builds to the rustc sysroot. Skimming the code, rustc appears to be doing realpath relative lookup? That'd mean something like `buildEnv` can't work.

 - What works is adding `RUSTFLAGS="-L /nix/store/[...]-libstd-1.43.0/lib/rustlib/wasm32-unknown-unknown/lib`. But we can't just add that to *every* build (using a rustc wrapper script for example), because that causes errors for non-wasm builds.

 - In addition, Rust seems to override the linker for a lot of targets: https://github.com/rust-lang/rust/blob/1.43.0/src/librustc_target/spec/wasm32_base.rs#L115
   We could fix this by adding a `rust-lld` symlink to LLVM's `lld` in the rustc `postInstall` maybe? (Workaround is `RUSTFLAGS="-C linker=/nix/store/[...]-lld-9.0.1/bin/lld"`)

 - I have a wasm project that mixes C and Rust, which has in the past required matching Rust and Clang builds using the same LLVM base. This is because, apparently, LLVM adds additional linking sections to wasm intermediate files, but this extra data is unstable and changes between versions.

   I thought with Nix actually building from the same LLVM base, this'd work, but it appears that's not the case or I'm doing something wrong. (Symptom is that the symbols from my C libraries are simply ignored, and the wasm file ends up with a bunch of imports it can't resolve when loaded.)
