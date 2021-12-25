From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: remove duplicate android kernel options, and enable WineSync
Date: Sat, 25 Dec 2021 20:56:20 +0000
Message-ID: <152122.rc775169649@nixpkgs.nixlore.dev>
In-Reply-To: <152122.patch.de06c5e8e819@nixpkgs.nixlore.dev>
References: <152122@nixpkgs.nixlore.dev> <152122.patch.de06c5e8e819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152122#discussion_r775169649
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-xanmod.nix b/pkgs/os-specific/linux/kernel/linux-xanmod.nix
> @@ -51,16 +51,12 @@ buildLinux (args // rec {
> [...]
> -    ANDROID_BINDER_DEVICES = freeform "binder,hwbinder,vndbinder";
> -
>      # Futex WAIT_MULTIPLE implementation for Wine / Proton Fsync.
>      FUTEX = yes;
>      FUTEX_PI = yes;
> +
> +    # WineSync driver for fast kernel-backed Wine
> +    WINESYNC = yes;

Should probably be module not yes to match upstream xanmod config:

https://github.com/xanmod/linux/blob/14c2b9cbe975f6961ab81559ebbffd7b4350e268/CONFIGS/xanmod/clang/config#L2718
