From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] netdata: backport security patches contained in 1.37.0
Date: Sun, 14 May 2023 16:59:47 +0000
Message-ID: <230758.c1546946955@nixpkgs.nixlore.dev>
In-Reply-To: <230758@nixpkgs.nixlore.dev>
References: <230758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230758#issuecomment-1546946955
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not build because the patches does not apply cleanly:
```
netdata> patching file streaming/rrdpush.c
netdata> Hunk #1 succeeded at 660 (offset -106 lines).
netdata> Hunk #2 succeeded at 694 (offset -106 lines).
netdata> Hunk #3 succeeded at 702 (offset -106 lines).
netdata> Hunk #4 succeeded at 724 (offset -106 lines).
netdata> patching file streaming/stream.conf
netdata> Hunk #1 succeeded at 115 (offset 4 lines).
netdata> Hunk #2 succeeded at 189 (offset -3 lines).
netdata> applying patch /nix/store/04z4ipdgdfd854ysaqcwmh3053k02ir4-fix-alarm-notification-commands.patch
netdata> patching file daemon/main.c
netdata> Hunk #1 succeeded at 1013 (offset -11 lines).
netdata> patching file daemon/unit_test.c
netdata> patching file daemon/unit_test.h
netdata> Hunk #1 FAILED at 3.
netdata> 1 out of 2 hunks FAILED -- saving rejects to file daemon/unit_test.h.rej
netdata> patching file health/health.c
netdata> Hunk #1 succeeded at 1111 with fuzz 2 (offset 1094 lines).
netdata> Hunk #2 FAILED at 374.
netdata> Hunk #3 FAILED at 445.
netdata> Hunk #4 FAILED at 514.
netdata> 3 out of 4 hunks FAILED -- saving rejects to file health/health.c.rej
netdata> patching file health/notifications/alarm-notify.sh.in
netdata> patching file libnetdata/inlined.h
netdata> Hunk #1 succeeded at 182 (offset 1 line).
netdata> patching file spawn/spawn.c
netdata> patching file spawn/spawn.h
```
