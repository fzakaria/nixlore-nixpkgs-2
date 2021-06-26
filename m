From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_xanmod: match features on homepage
Date: Sat, 26 Jun 2021 12:35:31 +0000
Message-ID: <128007.c868995023@nixpkgs.nixlore.dev>
In-Reply-To: <128007@nixpkgs.nixlore.dev>
References: <128007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128007#issuecomment-868995023
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Website also describes the kernel to be tickless and to be at 500 Hz, so I added both of those.

Successfully booted with `PREEMPT` enabled, `NO_HZ_FULL` enabled, and `HZ` set to 500.

```
nixpkgs on  preempt-xanmod ^ uname -a
Linux superfluous 5.12.13-xanmod1-cacule #1-NixOS SMP PREEMPT Tue Jan 1 00:00:00 UTC 1980 x86_64 GNU/Linux

nixpkgs on  preempt-xanmod ^ zcat /proc/config.gz | rg HZ_500
CONFIG_HZ_500=y

nixpkgs on  preempt-xanmod ^ zcat /proc/config.gz | rg NO_HZ_FULL
CONFIG_NO_HZ_FULL=y
```
