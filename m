From: "Shnatsel" <Shnatsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-hypervisor-firmware: fix build
Date: Sun, 30 Apr 2023 22:34:32 +0000
Message-ID: <228106.rc1181308034@nixpkgs.nixlore.dev>
In-Reply-To: <228106.rc1176586947@nixpkgs.nixlore.dev>
References: <228106@nixpkgs.nixlore.dev> <228106.rc1176586947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228106#discussion_r1181308034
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

I've investigated and it turns out that the upstream project uses _both_ naked LLD and LLD via a compiler wrapper, which effectively breaks the `-C link-arg=` rustc flag that `cargo auditable` relies on.

If I use `"-Clink-arg=-Wl,--undefined=AUDITABLE_VERSION_INFO"` like `cargo auditable` currently does I get the error you've seen:

`rust-lld: error: unknown argument '-Wl,--undefined=AUDITABLE_VERSION_INFO'`

but dropping the `-Wl,` gives errors from `cc` instead:

`cc: error: unrecognized command-line option '--undefined=AUDITABLE_VERSION_INFO'`

So there's no way to pass `-C link-arg=` and have it work in that project.
