From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rustPlatform.bindgenHook: init
Date: Sun, 13 Feb 2022 21:31:14 +0000
Message-ID: <159899.rc805417921@nixpkgs.nixlore.dev>
In-Reply-To: <159899.rc805417494@nixpkgs.nixlore.dev>
References: <159899@nixpkgs.nixlore.dev> <159899.rc805417494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159899#discussion_r805417921
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -368,6 +368,15 @@ rustPlatform.buildRustPackage rec {
> [...]
> +## Compiling packages that use the `bindgen` crate {#compiling-with-rust-bindgen}
> +
> +`bindgen` is a crate that is used to generate ffi binding to C/C++ libraries. It can be used by upstream build systems either as an executable (available as `rust-bindgen`) or directly as a crate in `build.rs`.
> +In the latter case, the build will fail while bindgen is looking for libclang.so:
> +```
> +thread 'main' panicked at 'Unable to find libclang: ...
> +```
> +To allow bindgen to find libclang and all the libraries in `buildInputs`, add `rustBindgenHook` to `nativeBuildInputs`.

It's only for hooks under rustPlatform. But it wouldn't make sense to add this one to rustPlatform, as it does not depend on rust...
