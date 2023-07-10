From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxKernel.kernels.linux_zen: 6.4.1-zen1 -> 6.4.2-zen1; linuxKernel.kernels.linux_lqx: 6.3.11-lqx2 -> 6.4.2-lqx1; linuxKernel.kernels.linux_{lqx,zen}: add custom extra config
Date: Mon, 10 Jul 2023 23:04:26 +0000
Message-ID: <242722.rc1258992151@nixpkgs.nixlore.dev>
In-Reply-To: <242722.patch.b2a4f6a73545@nixpkgs.nixlore.dev>
References: <242722@nixpkgs.nixlore.dev> <242722.patch.b2a4f6a73545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242722#discussion_r1258992151
X-GitHub-Login: Artturin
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

```suggestion
      # Preemptive Full Tickless Kernel at 1000Hz
```
