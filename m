From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: remove duplicate android kernel options, and enable WineSync
Date: Sat, 25 Dec 2021 20:36:29 +0000
Message-ID: <152122.rc775168353@nixpkgs.nixlore.dev>
In-Reply-To: <152122.patch.de06c5e8e819@nixpkgs.nixlore.dev>
References: <152122@nixpkgs.nixlore.dev> <152122.patch.de06c5e8e819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152122#discussion_r775168353
X-GitHub-Login: mkg20001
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

is this needed in regular kernel aswell?
