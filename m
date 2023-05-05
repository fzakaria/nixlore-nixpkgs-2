From: "Shnatsel" <Shnatsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-hypervisor-firmware: fix build
Date: Fri, 05 May 2023 12:12:54 +0000
Message-ID: <228106.rc1186019882@nixpkgs.nixlore.dev>
In-Reply-To: <228106.rc1176586947@nixpkgs.nixlore.dev>
References: <228106@nixpkgs.nixlore.dev> <228106.rc1176586947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228106#discussion_r1186019882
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

To clarify, this is an issue with the configuration of the `rust-hypervisor-firmware` project that breaks the `-C link-arg=` argument, not a bug in `cargo auditable`. There is nothing that can be done on the `cargo auditable` side to solve this. The issue should instead be filed on `rust-hypervisor-firmware` project.
