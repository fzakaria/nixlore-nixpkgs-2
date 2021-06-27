From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: match all features on homepage
Date: Sun, 27 Jun 2021 10:33:27 +0000
Message-ID: <128252.r693401491@nixpkgs.nixlore.dev>
In-Reply-To: <128252@nixpkgs.nixlore.dev>
References: <128252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128252#pullrequestreview-693401491
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Successfully booted.

```
~ ^ uname -a
Linux superfluous 5.12.13-xanmod1-cacule #1-NixOS SMP PREEMPT Tue Jan 1 00:00:00 UTC 1980 x86_64 GNU/Linux

~ ^ zcat /proc/config.gz | rg LRU_GEN
CONFIG_LRU_GEN=y
CONFIG_NR_LRU_GENS=7
CONFIG_LRU_GEN_ENABLED=y
# CONFIG_LRU_GEN_STATS is not set

~ ^ zcat /proc/config.gz | rg BBR2
CONFIG_TCP_CONG_BBR2=y
CONFIG_DEFAULT_BBR2=y

~ ^ zcat /proc/config.gz | rg NET_SCH_DEFAULT
CONFIG_NET_SCH_DEFAULT=y

~ ^ zcat /proc/config.gz | rg FQ_PIE
CONFIG_NET_SCH_FQ_PIE=m
CONFIG_DEFAULT_FQ_PIE=y

~ ^ zcat /proc/config.gz | rg CC_OPTIMIZE
# CONFIG_CC_OPTIMIZE_FOR_PERFORMANCE is not set
CONFIG_CC_OPTIMIZE_FOR_PERFORMANCE_O3=y
# CONFIG_CC_OPTIMIZE_FOR_SIZE is not set

~ ^ zcat /proc/config.gz | rg ASHMEM
CONFIG_ASHMEM=m

~ ^ zcat /proc/config.gz | rg ANDROID
CONFIG_ANDROID=y
CONFIG_ANDROID_BINDER_IPC=m
CONFIG_ANDROID_BINDERFS=m
CONFIG_ANDROID_BINDER_DEVICES="binder,hwbinder,vndbinder"
# CONFIG_ANDROID_BINDER_IPC_SELFTEST is not set
```

Reviewed-by: moni-dz <moni-dz@users.noreply.github.com>
