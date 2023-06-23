From: "nesteroff" <nesteroff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: disable NSCD when DNSSEC validation is disabled in timesyncd
Date: Fri, 23 Jun 2023 16:53:04 +0000
Message-ID: <239201.c1604548204@nixpkgs.nixlore.dev>
In-Reply-To: <239201@nixpkgs.nixlore.dev>
References: <239201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239201#issuecomment-1604548204
X-GitHub-Login: nesteroff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! I wonder if there's any way we can test this in a VM test, but time obviously is complicated : thinking

Yeah, unfortunately I'm not familiar with VM test but here is my manual test procedure, just in case:
- Stop timesyncd: sudo systemctl stop systemd-timesyncd
- Delete the clock file: sudo rm /var/lib/systemd/timesync/clock
- Set a wrong date and time: sudo date 01010101
- Start timesyncd: sudo systemctl start systemd-timesyncd
- DNS doesn't work and timesyncd is unable to get the correct date and time but with this patch it all works fine because timesyncd uses libnss_resolve.so.2 directly and it gets SYSTEMD_NSS_RESOLVE_VALIDATE=0.
- This is only applicable when DNSSEC is enabled.
