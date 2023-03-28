From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-hypervisor-firmware: init at 0.4.2
Date: Tue, 28 Mar 2023 12:16:15 +0000
Message-ID: <223168.rc1150508293@nixpkgs.nixlore.dev>
In-Reply-To: <223168.rc1148664254@nixpkgs.nixlore.dev>
References: <223168@nixpkgs.nixlore.dev> <223168.rc1148664254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223168#discussion_r1150508293
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix b/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    lld
> +  ];
> +
> +  RUSTFLAGS = "-C linker=lld -C linker-flavor=ld.lld";
> +
> +  doCheck = false;

Reason is here: https://github.com/NixOS/nixpkgs/blob/03d63fa0acaf9aa864634158bf9fe605c0bbf17d/pkgs/test/rust-sysroot/default.nix#L20

Should I still add an extra comment here? What is it going to say?
