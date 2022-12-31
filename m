From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.builder: prefer shutting down over halting VM
Date: Sat, 31 Dec 2022 15:02:35 +0000
Message-ID: <208450.c1368237043@nixpkgs.nixlore.dev>
In-Reply-To: <208450@nixpkgs.nixlore.dev>
References: <208450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208450#issuecomment-1368237043
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I think there might be a simpler solution, which is to use the `system_powerdown` `qemu` command instead of `quit`.  It triggers a graceful shutdown, like this:

```
(qemu) system_powerdown
(qemu) [  OK  ] Removed slice Slice /system/modprobe.
[  OK  ] Removed slice Slice /user/1000.
[  OK  ] Stopped target Multi-User System.
…
[  OK  ] Reached target Late Shutdown Services.
[  OK  ] Finished System Power Off.
[  OK  ] Reached target System Power Off.
[  345.189964] reboot: Power down
```
