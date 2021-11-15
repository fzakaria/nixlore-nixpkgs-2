From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] stdenv: add pure Linux stdenv support for powerpc64le and sparc64
Date: Mon, 15 Nov 2021 10:39:36 +0000
Message-ID: <141448.rc749199102@nixpkgs.nixlore.dev>
In-Reply-To: <141448.patch.50a957ad4e09@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev> <141448.patch.50a957ad4e09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448#discussion_r749199102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
> @@ -147,7 +147,16 @@ stdenv.mkDerivation rec {
> [...]
> +      "i386-linux" "x86_64-linux"
> +      "armv5tel-linux" "armv6l-linux" "armv7l-linux" "armv7a-linux" "aarch64-linux"
> +      "mipsel-linux"
> +      "powerpc64-linux" "powerpc64le-linux"
> +      "or1k-linux"
> +      "s390x-linux"
> +      "riscv64-linux"
> +    ];

This is basically platforms.linux? Or which platform is not supported? I can't tell. It would be way cleaner to substract the one or two not working platforms from platforms.linux or just write them into meta.broken.
