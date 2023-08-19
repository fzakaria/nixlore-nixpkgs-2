From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2023-08-18
Date: Sat, 19 Aug 2023 10:56:20 +0000
Message-ID: <249861.rc1299171501@nixpkgs.nixlore.dev>
In-Reply-To: <249861.rc1297903625@nixpkgs.nixlore.dev>
References: <249861@nixpkgs.nixlore.dev> <249861.rc1297903625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249861#discussion_r1299171501
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
> @@ -29,9 +29,9 @@ let
>        # AMD P-state driver
>        X86_AMD_PSTATE = lib.mkOverride 60 yes;
>  
> -      # Google's BBRv2 TCP congestion Control
> -      TCP_CONG_BBR2 = yes;
> -      DEFAULT_BBR2 = yes;
> +      # Google's BBRv3 TCP congestion Control

`pkgs.linux_xanmod_latest.configfile` and https://github.com/xanmod/linux/blob/6.4/CONFIGS/xanmod/gcc/config_x86-64-v1 seem pretty different when diffing, @Atemu @fortuneteller2k wanna take a look at it?
