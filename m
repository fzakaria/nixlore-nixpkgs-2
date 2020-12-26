From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Sat, 26 Dec 2020 22:50:23 +0000
Message-ID: <89793.rc549039487@nixpkgs.nixlore.dev>
In-Reply-To: <89793.patch.a6681eeec3ee@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev> <89793.patch.a6681eeec3ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#discussion_r549039487
X-GitHub-Login: ajs124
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

OpenSUSE seems to have a patch for this one: https://build.opensuse.org/package/view_file/openSUSE:Factory/syslinux/syslinux-4.04-gcc10.diff?expand=1
