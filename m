From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: Fix some things for cross builds
Date: Sun, 19 Dec 2021 22:40:35 +0000
Message-ID: <138321.c997474475@nixpkgs.nixlore.dev>
In-Reply-To: <138321@nixpkgs.nixlore.dev>
References: <138321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138321#issuecomment-997474475
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just dug into the rustc source a bit and I think I figured out the problem. The ["linker flavor"](https://doc.rust-lang.org/rustc/codegen-options/index.html#linker-flavor) has to match the specified linker. It [defaults to GCC](https://github.com/rust-lang/rust/blob/41c3017c82bbc16842cc3bc1afa904e6910e293c/compiler/rustc_target/src/spec/mod.rs#L1435), but the `thumbv6m-none-eabi` target overrides the [linker flavor to LLD](https://github.com/rust-lang/rust/blob/b09dad3eddfc46c55e45f6c1a00bab09401684b4/compiler/rustc_target/src/spec/thumb_base.rs#L36), and explicitly sets the linker to `rust-lld`. Apparently, the flavor is supposed to be inferred from the linker, but this doesn't seem to be happening correctly.

If we want to force the linker to `cc`, I think we also need to sure that `linker-flavor` is `gcc`. This might work for you embedded case as well. Ideally, rustc would find the correct linker without our help, but it find the build platform linker instead.
