From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxKernel.kernels.linux_zen: 6.4.1-zen1 -> 6.4.2-zen1; linuxKernel.kernels.linux_lqx: 6.3.11-lqx2 -> 6.4.2-lqx1; linuxKernel.kernels.linux_{lqx,zen}: add custom extra config
Date: Tue, 11 Jul 2023 10:31:14 +0000
Message-ID: <242722.rc1259541993@nixpkgs.nixlore.dev>
In-Reply-To: <242722.rc1258993600@nixpkgs.nixlore.dev>
References: <242722@nixpkgs.nixlore.dev> <242722.rc1258993600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242722#discussion_r1259541993
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
> @@ -28,11 +28,68 @@ let
> [...]
> +      DEFAULT_BBR2 = yes;
> +
> +      # PDS Process Scheduler
> +      SCHED_ALT = yes;
> +      SCHED_PDS = yes;
> +
> +      # Swap storage is compressed with LZ4 using zswap
> +      ZSWAP_COMPRESSOR_DEFAULT_LZ4 = yes;

I am not 100% sure it is necessary, since there is a few other options that also has this `SOMETHING_DEFAULT`/`OPTION_DEFAULT`. Anyway, I think it doesn't hurt to set both at least.
