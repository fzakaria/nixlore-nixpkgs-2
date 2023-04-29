From: "Shnatsel" <Shnatsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-hypervisor-firmware: fix build
Date: Sat, 29 Apr 2023 21:50:32 +0000
Message-ID: <228106.rc1181132678@nixpkgs.nixlore.dev>
In-Reply-To: <228106.rc1176586947@nixpkgs.nixlore.dev>
References: <228106@nixpkgs.nixlore.dev> <228106.rc1176586947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228106#discussion_r1181132678
X-GitHub-Login: Shnatsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix b/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
> @@ -41,6 +41,9 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "sha256-edi6/Md6KebKM3wHArZe1htUCg0/BqMVZKA4xEH25GI=";
>  
> +  # lld: error: unknown argument '-Wl,--undefined=AUDITABLE_VERSION_INFO'
> +  auditable = false;

Okay, this is a firmware file and I don't think there's anything that can extract the info from those yet, so it's reasonable to disable audit info here and for `*-unknown-none` platforms, at least for now.

That said, if you want to investigate...

The argument  coming from [this line](https://github.com/rust-secure-code/cargo-auditable/blob/47121426a859ef14a91ba9be0bce19d4d0019faf/cargo-auditable/src/rustc_wrapper.rs#L56) in `cargo auditable`. It does indeed expect the linker to be `clang` or similar. `rustc` uses the host's C compiler as a linker wrapper on Unix.

Could you try changing that line to `command.arg("-Clink-arg=--undefined=AUDITABLE_VERSION_INFO");` (without the `-Wl`) and see if that fixes it?

Alternatively you can point me to the upstream project and I'll investigate if that builds with `cargo auditable`.
