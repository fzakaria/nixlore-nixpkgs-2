From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers treat all timezones as UTC
Date: Fri, 01 Oct 2021 19:26:18 +0000
Message-ID: <105049.c932494624@nixpkgs.nixlore.dev>
In-Reply-To: <105049@nixpkgs.nixlore.dev>
References: <105049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105049#issuecomment-932494624
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't had time to test this but a cursory reading of the systemd code shows that it uses `tzset()`: 

https://github.com/systemd/systemd/blob/main/src/shared/calendarspec.c#L1411

tzset uses TZDIR. On a normal nixos system I get this:

```
$ export | rg TZ
declare -x TZDIR="/etc/zoneinfo
```

but pid 1 doesn't set TZDIR:

```
$ cat /proc/1/environ | tr '\00' '\n'
LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive
PATH=/run/current-system/systemd/lib/systemd:/nix/store/5kp6328y6wgws17anpl2wvc8w6yny0wc-nfs-utils-2.5.1/bin:/nix/store/nva6mlbsb1gv6q60xblk4dbspyg2l51j-e2fsprogs-1.45.6-bin/bin:/nix/store/gf088si5zlfryb0pmw5mx8x6ymf16lq2-btrfs-progs-5.9/bin:/nix/store/9kfd3p0s56bzqwzcapzm5wqdyqy17v72-dosfstools-4.1/bin
PWD=/
HOME=/root
SHLVL=0
```
