From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod: only apply fix for removed options on tt variant
Date: Thu, 11 Aug 2022 16:52:00 +0000
Message-ID: <186091.rc943704067@nixpkgs.nixlore.dev>
In-Reply-To: <186091.patch.f9047f4745ae@nixpkgs.nixlore.dev>
References: <186091@nixpkgs.nixlore.dev> <186091.patch.f9047f4745ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186091#discussion_r943704067
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
> @@ -42,13 +40,6 @@ let
>        NTFS3_LZX_XPRESS = yes;
>        NTFS3_FS_POSIX_ACL = yes;
>  
> -      # Preemptive Full Tickless Kernel at 500Hz
> -      SCHED_CORE = lib.mkForce (option no);
> -      PREEMPT_VOLUNTARY = lib.mkForce no;
> -      PREEMPT = lib.mkForce yes;

The kernel common config would produce the opposite result with `PREEMPT_*` disabled.
