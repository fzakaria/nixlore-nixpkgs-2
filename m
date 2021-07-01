From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust crate builder ignores `cargo:rustc` directives from build.rs
Date: Thu, 01 Jul 2021 04:55:54 +0000
Message-ID: <119382.c871917669@nixpkgs.nixlore.dev>
In-Reply-To: <119382@nixpkgs.nixlore.dev>
References: <119382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119382#issuecomment-871917669
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm upon further snooping the `-l ...` *was* getting to the final compilation somehow.

The issue for me was in that in a cross build, https://github.com/NixOS/nixpkgs/commit/ae3b4655a4a7d8692dab3ba46a40b7daabcb1208/pkgs/build-support/rust/build-rust-crate/build-crate.nix#diff-a75e274915d57315cddb877950f327f74574eb3967d2ad7170bdf535d5001686R70 prevents the use of `lld`. The matters because per https://lld.llvm.org/NewLLD.html LLD doesn't care about `-l` order so much, in order to make cyclic linking easier.

I am surprised I got a smaller binary and not missing symbol errors, but unquestionably getting rid of the linker override to just use `lld` per the default caused everything to be picked up.
