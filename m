From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/anbox: use mainline drivers when available
Date: Sun, 10 Jan 2021 11:02:42 +0000
Message-ID: <102341.rc554550133@nixpkgs.nixlore.dev>
In-Reply-To: <102341.rc553223903@nixpkgs.nixlore.dev>
References: <102341@nixpkgs.nixlore.dev> <102341.rc553223903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102341#discussion_r554550133
X-GitHub-Login: Mic92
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

I asked the zen-kernel maintainers about upstreaming this. I think we should adopt the patch for now - Many people won't need those modules by default.
