From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sway: add enableRealtime option
Date: Wed, 04 Oct 2023 21:36:17 +0000
Message-ID: <259066.c1747676812@nixpkgs.nixlore.dev>
In-Reply-To: <259066@nixpkgs.nixlore.dev>
References: <259066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259066#issuecomment-1747676812
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test:

```
ps -cTa | grep sway
3691858 3691858 RR   41 tty7     00:00:02 sway
3691858 3691861 TS   39 tty7     00:00:00 sway:cs0
3691858 3691862 B    39 tty7     00:00:00 sway:disk$0
3691858 3691863 TS   39 tty7     00:00:00 sway:sh0
3691858 3691864 B    39 tty7     00:00:00 sway:shlo0
3691858 3691865 TS   39 tty7     00:00:00 sway:gdrv0
3691858 3691866 TS   39 tty7     00:00:00 sway:gl0
3691858 3691867 TS   39 tty7     00:00:00 sway:sh1
3691858 3691868 TS   39 tty7     00:00:00 sway:sh2
3691858 3691869 TS   39 tty7     00:00:00 sway:sh3
3691858 3691870 B    39 tty7     00:00:00 sway:disk$0
3691858 3691871 TS   39 tty7     00:00:00 sway:sh0
3691858 3691872 B    39 tty7     00:00:00 sway:shlo0
3691879 3691879 TS   39 tty7     00:00:00 swaybg
```

You can see that the main `sway` binary is running with `RR` class for scheduling, that is for `SCHED_RR` (see: https://unix.stackexchange.com/a/407615).
