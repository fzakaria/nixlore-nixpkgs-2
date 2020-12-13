From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system instability after updating systems
Date: Sun, 13 Dec 2020 14:15:57 +0000
Message-ID: <106791.c744014132@nixpkgs.nixlore.dev>
In-Reply-To: <106791@nixpkgs.nixlore.dev>
References: <106791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106791#issuecomment-744014132
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this as well (or at least, I think I'm seeing the same thing). This is on latest nixos-unstable-small.
```
Dec 13 15:09:46 hostname kernel: show_signal_msg: 1 callbacks suppressed
Dec 13 15:09:46 hostname kernel: systemd[1]: segfault at 7f4ade96ff70 ip 00007f4ade96ff70 sp 00007ffd8063df58 error 15 in libc-2.32.so[7f4ade96f000+2000]
Dec 13 15:09:46 hostname kernel: Code: 00 00 30 ff 96 de 4a 7f 00 00 30 84 1d b2 53 56 00 00 70 95 1d b2 53 56 00 00 50 ff 96 de 4a 7f 00 00 50 ff 96 de 4a 7f 00 00 <80> b5 22 b2 53 56 00 00 80 b5 22 b2 53 56 00 00 70 ff 96 de 4a 7f
Dec 13 15:09:46 hostname systemd-coredump[745]: Due to PID 1 having crashed coredump collection will now be turned off.
Dec 13 15:09:51 hostname systemd-coredump[745]: Cannot resolve systemd-coredump user. Proceeding to dump core as root: No such process
Dec 13 15:09:51 hostname systemd-coredump[745]: Process 743 (systemd) of user 0 dumped core.
Dec 13 15:09:51 hostname systemd[1]: Caught <SEGV>, dumped core as pid 743.
Dec 13 15:09:51 hostname systemd[1]: Freezing execution.
```
Reboot only works with `systemctl reboot --force --force` (and does not fix the problem).
