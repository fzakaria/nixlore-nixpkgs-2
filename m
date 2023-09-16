From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Krita fails to open, errors with Segmentation fault
Date: Sat, 16 Sep 2023 16:08:34 +0000
Message-ID: <255372.c1722261154@nixpkgs.nixlore.dev>
In-Reply-To: <255372@nixpkgs.nixlore.dev>
References: <255372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255372#issuecomment-1722261154
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is another thing I noticed aswell, after I run Krita in sudo and then I actually close the program, it also segmentation faults! And it occurs on both versions of nixpkgs and on both of my computers (the second one just having a brand new install with the same configurations).
```
Sep 16 11:06:43 ryzennova sudo[14308]: novaviper : TTY=pts/1 ; PWD=/home/novaviper ; USER=root ; COMMAND=/home/novaviper/.nix-profile/bin/krita
Sep 16 11:06:43 ryzennova sudo[14308]: pam_unix(sudo:session): session opened for user root(uid=0) by (uid=1000)
Sep 16 11:06:46 ryzennova kwin_x11[2290]: kwin_core: XCB error: 152 (BadDamage), sequence: 51018, resource id: 18893293, major code: 143 (DAMAGE), minor code: 3 (Subtract)
Sep 16 11:06:49 ryzennova kernel: .krita-wrapped[14310]: segfault at 7f1d652935a0 ip 00007f1d652d768b sp 00007ffda80ab3f0 error 4 in libKF5IconThemes.so.5.108.0[7f1d652c7000+29000] likely on CPU 9 (core 3, socket 0)
Sep 16 11:06:49 ryzennova kernel: Code: 8b 7d 18 be 28 00 00 00 e8 92 fa fe ff 4c 8b 65 10 41 8b 04 24 85 c0 74 5e 83 f8 ff 74 08 f0 41 83 2c 24 01 74 49 48 8b 7d 08 <8b> 07 85 c0 74 27 83 f8 ff 74 06 f0 83 2f 01 74 14 48 83 c4 08 48
Sep 16 11:06:49 ryzennova systemd[1]: Started Process Core Dump (PID 14407/UID 0).
░░ Subject: A start job for unit systemd-coredump@9-14407-0.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ A start job for unit systemd-coredump@9-14407-0.service has finished successfully.
░░
░░ The job identifier is 2302.
Sep 16 11:06:49 ryzennova systemd-coredump[14408]: Resource limits disable core dumping for process 14310 (.krita-wrapped).
Sep 16 11:06:49 ryzennova systemd-coredump[14408]: [🡕] Process 14310 (.krita-wrapped) of user 0 dumped core.
░░ Subject: Process 14310 (.krita-wrapped) dumped core
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ Documentation: man:core(5)
░░
░░ Process 14310 (.krita-wrapped) crashed and dumped core.
░░
░░ This usually indicates a programming error in the crashing program and
░░ should be reported to its vendor as a bug.
Sep 16 11:06:49 ryzennova systemd[1]: systemd-coredump@9-14407-0.service: Deactivated successfully.
░░ Subject: Unit succeeded
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ The unit systemd-coredump@9-14407-0.service has successfully entered the 'dead' state.
Sep 16 11:06:49 ryzennova sudo[14308]: pam_unix(sudo:session): session closed for user root
```
