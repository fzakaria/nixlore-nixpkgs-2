From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: rely on upstream for default governor
Date: Sat, 03 Jul 2021 19:00:43 +0000
Message-ID: <129084.c873454900@nixpkgs.nixlore.dev>
In-Reply-To: <129084@nixpkgs.nixlore.dev>
References: <129084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129084#issuecomment-873454900
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default it falls back the `performance` in 5.13

```
choice
        prompt "Default CPUFreq governor"
        default CPU_FREQ_DEFAULT_GOV_USERSPACE if ARM_SA1100_CPUFREQ || ARM_SA1110_CPUFREQ
        default CPU_FREQ_DEFAULT_GOV_SCHEDUTIL if ARM64 || ARM
        default CPU_FREQ_DEFAULT_GOV_SCHEDUTIL if X86_INTEL_PSTATE && SMP
        default CPU_FREQ_DEFAULT_GOV_PERFORMANCE
        help
          This option sets which CPUFreq governor shall be loaded at
          startup. If in doubt, use the default setting.
```

I'm pretty sure those equivalences haven't been updated in a long time. If I remember correctly, even in cpufreq with schedutil, HWP hints should now be used I believe?
