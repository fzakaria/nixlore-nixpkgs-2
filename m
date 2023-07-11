From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxKernel.kernels.linux_zen: 6.4.1-zen1 -> 6.4.2-zen1; linuxKernel.kernels.linux_lqx: 6.3.11-lqx2 -> 6.4.2-lqx1; linuxKernel.kernels.linux_{lqx,zen}: add custom extra config
Date: Tue, 11 Jul 2023 10:30:22 +0000
Message-ID: <242722.rc1259541118@nixpkgs.nixlore.dev>
In-Reply-To: <242722.rc1258992151@nixpkgs.nixlore.dev>
References: <242722@nixpkgs.nixlore.dev> <242722.rc1258992151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242722#discussion_r1259541118
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
> @@ -28,11 +28,68 @@ let
> [...]
> +      RCU_NOCB_CPU = yes;
> +      RCU_LAZY = yes;
> +
> +      # Futex WAIT_MULTIPLE implementation for Wine / Proton Fsync.
> +      FUTEX = yes;
> +      FUTEX_PI = yes;
> +
> +      # Preemptive Full Tickless Kernel at 500Hz

Done.
