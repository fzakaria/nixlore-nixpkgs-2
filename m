From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: common-config.nix: enable FANOTIFY_ACCESS_PERMISSIONS
Date: Sat, 19 Nov 2022 04:18:07 +0000
Message-ID: <164296.rc1027031440@nixpkgs.nixlore.dev>
In-Reply-To: <164296.patch.e1642afb01af@nixpkgs.nixlore.dev>
References: <164296@nixpkgs.nixlore.dev> <164296.patch.e1642afb01af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164296#discussion_r1027031440
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -353,7 +353,9 @@ let
>      # Filesystem options - in particular, enable extended attributes and
>      # ACLs for all filesystems that support them.
>      filesystem = {
> -      FANOTIFY        = yes;
> +      FANOTIFY                    = yes;
> +      FANOTIFY_ACCESS_PERMISSIONS = yes;

Both available on 4.14 trough 6.0, second one appears to default to `no` on upstream linux defaults;

https://www.kernelconfig.io/config_fanotify_access_permissions?q=&kernelversion=4.14&arch=x86

https://www.kernelconfig.io/config_fanotify_access_permissions?q=&kernelversion=6.0&arch=x86

LGTM
