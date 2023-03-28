From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-hypervisor-firmware: init at 0.4.2
Date: Tue, 28 Mar 2023 20:40:39 +0000
Message-ID: <223168.rc1151129976@nixpkgs.nixlore.dev>
In-Reply-To: <223168.rc1151065572@nixpkgs.nixlore.dev>
References: <223168@nixpkgs.nixlore.dev> <223168.rc1151065572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223168#discussion_r1151129976
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix b/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-hKk5pcop8rb5Q+IVchcl+XhMc3DCBBPn5P+AkAb9XxI=";
> +  };
> +
> +  cargoSha256 = "sha256-edi6/Md6KebKM3wHArZe1htUCg0/BqMVZKA4xEH25GI=";
> +
> +  RUSTC_BOOTSTRAP = 1;

Without it, r-efi lacks `abi_efiapi`.

Looking forward towards Rust 1.68, I am considering to bump this package to unstable because it might build on aarch64 then.
