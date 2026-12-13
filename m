From: "lepinx" <lepinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/linux-kernel: resuming from suspend triggers shutdown/poweroff
Date: Sun, 13 Dec 2026 23:20:54 +0000
Message-ID: <577729.c7682473453@nixpkgs.nixlore.dev>
In-Reply-To: <577729@nixpkgs.nixlore.dev>
References: <577729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577729#issuecomment-7682473453
X-GitHub-Login: lepinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening the question rather than the symptom: on kernel 7.3.8 both drivers are still built and still match the same device, so which one wins is still decided by module load order.

On a NixOS-built 7.3.8:

```
CONFIG_ACPI_BUTTON=m
CONFIG_ACPI_TINY_POWER_BUTTON=m

$ modinfo -F alias tiny_power_button | grep PNP0C0C
acpi*:PNP0C0C:*
$ modinfo -F alias button | grep PNP0C0C
acpi*:PNP0C0C:*
$ cat /sys/bus/platform/devices/PNP0C0C:00/modalias
acpi:PNP0C0C:
$ readlink /sys/bus/platform/devices/PNP0C0C:00/driver
.../drivers/acpi-button
```

`drivers/acpi/Kconfig` has `config ACPI_TINY_POWER_BUTTON ... depends on !ACPI_BUTTON`, which excludes the `ACPI_BUTTON=y` case, but Kconfig's three-valued logic still allows `m` + `m` — and that is the configuration nixpkgs ships. So the declared exclusion does not prevent the co-loading that starts the race.

I cannot claim the spurious SIGRTMIN+4 still reproduces: I have not forced the tiny driver to win the binding on 7.3.8. What I can say is that the arbitration the fix relies on is not visible in the built kernel. Until one of the two stops being built, or the binding stops being load-order dependent, blacklisting `tiny_power_button` is the only thing keeping s2idle resume safe for affected machines.

Is `ACPI_BUTTON=m` + `ACPI_TINY_POWER_BUTTON=m` intended to be supported, with logind winning by luck, and should distributions opt out?
