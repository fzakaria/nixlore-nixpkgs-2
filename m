From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/anbox: use mainline drivers when available
Date: Thu, 07 Jan 2021 14:58:15 +0000
Message-ID: <102341.rc553379690@nixpkgs.nixlore.dev>
In-Reply-To: <102341.rc553223903@nixpkgs.nixlore.dev>
References: <102341@nixpkgs.nixlore.dev> <102341.rc553223903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102341#discussion_r553379690
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -454,6 +454,12 @@ let
>        BLK_DEV_THROTTLING        = yes;
>        CFQ_GROUP_IOSCHED         = whenOlder "5.0" yes; # Removed in 5.0-RC1
>        CGROUP_PIDS               = whenAtLeast "4.3" yes;
> +
> +      ASHMEM =                 { optional = true; tristate = whenAtLeast "5.0" "y";};
> +      ANDROID =                { optional = true; tristate = whenAtLeast "5.0" "y";};
> +      ANDROID_BINDER_IPC =     { optional = true; tristate = whenAtLeast "5.0" "y";};
> +      ANDROID_BINDERFS =       { optional = true; tristate = whenAtLeast "5.0" "y";};

@Mic92 Zen kernel has patches that enable building as module.
https://github.com/zen-kernel/zen-kernel/commit/a628884e152edd7dd987eb989ddc107a2e8af713
https://github.com/zen-kernel/zen-kernel/commit/eda591e5a88289287362cadefda66f68c580800f
