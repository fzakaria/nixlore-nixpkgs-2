From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Mon, 21 Dec 2020 18:46:03 +0000
Message-ID: <89793.rc546869570@nixpkgs.nixlore.dev>
In-Reply-To: <89793.rc546503153@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev> <89793.rc546503153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#discussion_r546869570
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19255,7 +19257,9 @@ in
>  
>    sysklogd = callPackage ../os-specific/linux/sysklogd { };
>  
> -  syslinux = callPackage ../os-specific/linux/syslinux { };
> +  syslinux = callPackage ../os-specific/linux/syslinux {
> +    stdenv = gcc9Stdenv;

It fails with ``undefined reference to `strlen'``
https://wiki.syslinux.org/wiki/index.php?title=Building
