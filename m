From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust crate builder ignores `cargo:rustc` directives from build.rs
Date: Thu, 01 Jul 2021 03:58:00 +0000
Message-ID: <119382.c871895020@nixpkgs.nixlore.dev>
In-Reply-To: <119382@nixpkgs.nixlore.dev>
References: <119382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119382#issuecomment-871895020
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the issue is that we only respect `cargo:rustc-link-lib` in https://github.com/NixOS/nixpkgs/blob/c7e7f90108ff7bb7924e6f70136dd72c0f916954/pkgs/build-support/rust/build-rust-crate/lib.sh#L48, not https://github.com/NixOS/nixpkgs/blob/c7e7f90108ff7bb7924e6f70136dd72c0f916954/pkgs/build-support/rust/build-rust-crate/lib.sh#L9-L30

This makes sense in a way, linking external stuff is usually saved for the end with static linking. The wrinkle is that Rust has traditionally added these to intermediate static libs, defying expectations. Now Rust also has "static linking without bundling", the latest iteration of which is defined in https://github.com/rust-lang/rfcs/pull/2951/files. It is unclear to me what `cargo:rustc-link-lib` is supposed to do in that case.
