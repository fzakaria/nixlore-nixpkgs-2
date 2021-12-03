From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc 1.55.0 intermittently crashes with SIGABRT while compiling the bitfield crate on macOs Monterey
Date: Fri, 03 Dec 2021 20:18:20 +0000
Message-ID: <144704.c985801391@nixpkgs.nixlore.dev>
In-Reply-To: <144704@nixpkgs.nixlore.dev>
References: <144704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144704#issuecomment-985801391
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting from https://github.com/rust-lang/cargo/issues/10022#issuecomment-985514227 by @georgik:

> The problem is that Rust/Cargo was compiled without option `--set rust.jemalloc` for macOS x86_64
> To fix the problem add the option to the build script like here https://github.com/rust-lang/rust/blob/acbe4443cc4c9695c0b74a7b64b60333c990a400/src/ci/github-actions/ci.yml#L456

I am unsure why this would cause random SIGABRTs, but if the official x86_64-apple-darwin (and aarch64-apple-darwin) distribution of rust/cargo is using `rust.jemalloc` then nixpkgs probably should too.
