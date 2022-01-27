From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tuxedo Control Center
Date: Thu, 27 Jan 2022 07:01:33 +0000
Message-ID: <135841.c1022905196@nixpkgs.nixlore.dev>
In-Reply-To: <135841@nixpkgs.nixlore.dev>
References: <135841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135841#issuecomment-1022905196
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you reboot after activating the module on NixOS? The module also loads a kernel module that is required for fan control etc.

I don't know what happened but after reboot the TCC displays a blank window. When started from terminal I get `TUXEDO Control Center is already running`. Killing the processes and trying again does not help.

journalctl says:
`Jan 27 07:55:31 tuxedo tccd[1445]: CpuWorker: Error validating/reapplying profile => Error: Could not read value from path: /sys/devices/system/cpu/cpu24/cpufreq/cpuinfo_min_freq => Error: ENOENT: no such file or directory, open '/sys/devices/system/cpu/cpu24/cpufreq/cpuinfo_min_freq => Error: ENOENT: no such file or directory, open '/sys/devices/system/cpu/cpu24/cpufreq/cpuinfo_min_freq'`

Edit: Tried with both linux 5.15 and 5.16
Edit2: I tried to nail down the problem and I found out that `cpufreq` is only available for cores 0-23 and not for 24-31 ... as I have 32 cores in total the tccd tries to read information for all of them... I must be hitting some limit that is set to 24 cores

Yes, confirmed with `cpufreq-info`
```
analyzing CPU 23:
  driver: acpi-cpufreq
  CPUs which run at the same hardware frequency: 23
  CPUs which need to have their frequency coordinated by software: 23
  maximum transition latency: 4294.55 ms.
  hardware limits: 2.20 GHz - 4.76 GHz
  available frequency steps: 3.50 GHz, 2.80 GHz, 2.20 GHz
  available cpufreq governors: performance, schedutil
  current policy: frequency should be within 2.20 GHz and 3.50 GHz.
                  The governor "schedutil" may decide which speed to use
                  within this range.
  current CPU frequency is 2.20 GHz.
analyzing CPU 24:
  no or unknown cpufreq driver is active on this CPU
  maximum transition latency: 4294.55 ms.
analyzing CPU 25:
  no or unknown cpufreq driver is active on this CPU
  maximum transition latency: 4294.55 ms.
```
