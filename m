From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Sun, 27 Dec 2020 10:54:50 +0000
Message-ID: <89793.rc549097628@nixpkgs.nixlore.dev>
In-Reply-To: <89793.rc549039487@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev> <89793.rc549039487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#discussion_r549097628
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19272,7 +19271,9 @@ in
>  
>    sysklogd = callPackage ../os-specific/linux/sysklogd { };
>  
> -  syslinux = callPackage ../os-specific/linux/syslinux { };
> +  syslinux = callPackage ../os-specific/linux/syslinux {
> +    stdenv = gcc9Stdenv; # Fails with "undefined reference to `strlen'" on gcc10

Thanks!
