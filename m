From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cage: 0.1.2.1 -> 0.1.3
Date: Fri, 16 Apr 2021 13:25:51 +0000
Message-ID: <119615.c821176713@nixpkgs.nixlore.dev>
In-Reply-To: <119615@nixpkgs.nixlore.dev>
References: <119615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119615#issuecomment-821176713
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On test:
```
machine: waiting for alice@machine to appear on screen
machine: performing optical character recognition
machine: sending monitor command: screendump /build/tmp5er4se9f
machine # [   14.433187] show_signal_msg: 93 callbacks suppressed
machine # [   14.433191] .cage-wrapped[753]: segfault at 20 ip 00007f0325aa78c7 sp 00007ffc7af59790 error 4 in libwlroots.so.8[7f0325aa1000+5a000]
machine # [   14.436361] Code: 4f a8 ff ff eb aa 0f 1f 44 00 00 c3 0f 1f 80 00 00 00 00 41 54 49 89 f4 55 31 ed 53 48 89 fb 48 8d 7f 18 48 8d 83 b8 00 00 00 <80> 7f 08 00 75 0d 48 83 3f 00 0f 85 91 00 00 00 48 89 fd 48 83 c7
machine # [   14.360139] systemd[1]: Created slice system-systemd\x2dcoredump.slice.
machine # [   14.366883] systemd[1]: Started Process Core Dump (PID 888/UID 0).
machine # [   14.654872] systemd-coredump[889]: Process 753 (.cage-wrapped) of user 1000 dumped core.
```
Oof! (Both xwayland and regular wayland work on my machine tho, so it might be a problem with the test... Can someone confirm that this is not just a crash on my machine?)
