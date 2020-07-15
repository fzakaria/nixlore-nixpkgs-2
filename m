From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Implement a packages option for tmpfiles
Date: Wed, 15 Jul 2020 11:22:19 +0000
Message-ID: <93073.rc454978674@nixpkgs.nixlore.dev>
In-Reply-To: <93073.rc454835762@nixpkgs.nixlore.dev>
References: <93073@nixpkgs.nixlore.dev> <93073.rc454835762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93073#discussion_r454978674
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -1030,6 +1040,36 @@ in
> [...]
> +        ln -s "${systemd}/example/tmpfiles.d/systemd.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/systemd-nologin.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/systemd-nspawn.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/systemd-tmp.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/tmp.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/var.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/x11.conf"
> +      '')

systemd also provides `etc.conf` which NixOS doesn't have currently:
```
L /etc/os-release - - - - ../usr/lib/os-release
L+ /etc/mtab - - - - ../proc/self/mounts
L! /etc/resolv.conf - - - - ../run/systemd/resolve/stub-resolv.conf
C! /etc/nsswitch.conf - - - -
C! /etc/pam.d - - - -
C! /etc/issue - - - -
```

This is why I didn't use the loop.
