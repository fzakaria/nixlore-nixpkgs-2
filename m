From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_xanmod: match features on homepage
Date: Sat, 26 Jun 2021 15:38:56 +0000
Message-ID: <128007.rc659181630@nixpkgs.nixlore.dev>
In-Reply-To: <128007.patch.4788060b46c0@nixpkgs.nixlore.dev>
References: <128007@nixpkgs.nixlore.dev> <128007.patch.4788060b46c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128007#discussion_r659181630
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-xanmod.nix b/pkgs/os-specific/linux/kernel/linux-xanmod.nix
> @@ -15,6 +15,13 @@ buildLinux (args // rec {
>      sha256 = "sha256-eFIWlguU1hnkAgTbRxSMTStq0X7XW4IT1/9XlQSgdMQ=";
>    };
>  
> +  structuredExtraConfig = with lib.kernel; {
> +    PREEMPT = lib.mkForce yes;

Additional changes, so all the features mentioned on the homepage are applied (WIP untested):

```suggestion
  
    # Preemptive Full Tickless Kernel at 500Hz.
    PREEMPT = lib.mkForce yes;
    PREEMPT_VOLUNTARY = lib.mkForce no;
    NO_HZ_FULL = yes;
    HZ_500 = yes;

    # Google's Multigenerational LRU Framework.
    LRU_GEN = yes;

    # Google's BBRv2 TCP congestion Control.
    DEFAULT_BBR2 = yes;
    DEFAULT_TCP_CONG = freeform "bbr2";
    TCP_CONG_BBR2 = yes;

    # FQ-PIE Packet Scheduling.
    NET_SCH_DEFAULT = yes;
    DEFAULT_FQ_PIE = yes;
    DEFAULT_NET_SCH = freeform "fq_pie";

    # Graysky's additional CPU optimizations for GCC / Clang.
    CC_OPTIMIZE_FOR_PERFORMANCE_O3 = yes;

    # Android Ashmem and Binder IPC Driver as module for Anbox.
    ANDROID = yes;
    ANDROID_BINDERFS = module;
    ANDROID_BINDER_DEVICES = freeform "binder,hwbinder,vndbinder";
    ANDROID_BINDER_IPC = module;
    ASHMEM = module;
```
