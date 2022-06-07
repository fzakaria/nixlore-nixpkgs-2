From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfs3g: 2021.8.22 -> 2022.5.17
Date: Tue, 07 Jun 2022 16:41:49 +0000
Message-ID: <174736.rc891475495@nixpkgs.nixlore.dev>
In-Reply-To: <174736.patch.58d2ebb2831f@nixpkgs.nixlore.dev>
References: <174736@nixpkgs.nixlore.dev> <174736.patch.58d2ebb2831f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174736#discussion_r891475495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ntfs-3g/autoconf-sbin-helpers.patch b/pkgs/tools/filesystems/ntfs-3g/autoconf-sbin-helpers.patch
> @@ -0,0 +1,98 @@
> [...]
> ++AC_ARG_WITH(
> ++	[modprobe-helper],
> ++	[AS_HELP_STRING([--with-modprobe-helper=BIN],[use the specified binary as modprobe helper @<:@default=/sbin/modprobe@:>@])],
> ++	[modprobe_helper="$withval"],
> ++	[modprobe_helper="/sbin/modprobe"]
> ++)
> ++AC_DEFINE_UNQUOTED([MODPROBE_HELPER], ["$modprobe_helper"], [Binary used as modprobe helper.])
> ++

Not sure if maintaining this patch is worth it if we also could have just replaced the paths directly. Lets see how that goes and if it causes to much maintenance work in the future we can always drop it again.
