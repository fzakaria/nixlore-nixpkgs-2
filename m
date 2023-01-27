From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracut: init at 059
Date: Fri, 27 Jan 2023 10:48:29 +0000
Message-ID: <210075.rc1088820681@nixpkgs.nixlore.dev>
In-Reply-To: <210075.rc1088543271@nixpkgs.nixlore.dev>
References: <210075@nixpkgs.nixlore.dev> <210075.rc1088543271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210075#discussion_r1088820681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dracut/default.nix b/pkgs/os-specific/linux/dracut/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +, findutils
> +, glibc
> +, gnugrep
> +, gnused
> +, gnutar
> +, gzip
> +, kbd
> +, lvm2

This could be done in combination with a nixos module where we know if we are booting from lvm2 or not. But generally we usually include all optional dependencies to reduce variations in dependencies.

NixOS does not support anything other than systemd, so unless you are using dracut to generate some other initramfs, it is always required.
