From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] stdenv: add pure Linux stdenv support for powerpc64le and sparc64
Date: Wed, 13 Oct 2021 23:24:42 +0000
Message-ID: <141448.rc728516570@nixpkgs.nixlore.dev>
In-Reply-To: <141448.patch.50a957ad4e09@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev> <141448.patch.50a957ad4e09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448#discussion_r728516570
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
> @@ -147,7 +147,8 @@ stdenv.mkDerivation rec {
>      homepage    = "https://musl.libc.org/";
>      changelog   = "https://git.musl-libc.org/cgit/musl/tree/WHATSNEW?h=v${version}";
>      license     = licenses.mit;
> -    platforms   = platforms.linux;
> +    # See https://wiki.musl-libc.org/supported-platforms.html
> +    platforms   = with platforms; x86 ++ arm ++ aarch64 ++ mips ++ powerpc ++ or1k ++ s390 ++ riscv;

This will add non-linux platforms. Probably best to just enumerate "x86_64-linux" "aarch64-linux" etc.
