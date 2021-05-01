From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cagebreak: 1.6.0 -> 1.7.0
Date: Sat, 01 May 2021 18:40:32 +0000
Message-ID: <119963.c830676430@nixpkgs.nixlore.dev>
In-Reply-To: <119963@nixpkgs.nixlore.dev>
References: <119963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119963#issuecomment-830676430
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yesterday I had a brief look at this and got the following output for `nix-build -A nixosTests.cagebreak`:
```
machine # [    9.081583] xsession[933]: 00:00:00.002 [ERROR] [backend/x11/backend.c:433] X11 does not support DRI3 extension
machine # [    9.083267] xsession[933]: 00:00:00.004 [ERROR] [../cagebreak.c:313] Unable to create the wlroots backend
machine # [    9.196526] show_signal_msg: 77 callbacks suppressed
machine # [    9.196542] .cagebreak-wrap[933]: segfault at 8 ip 0000000000408574 sp 00007ffd441af370 error 4 in .cagebreak-wrapped[407000+d000]
machine # [    9.198950] Code: f4 ff ff 4c 8b 84 24 70 01 00 00 8d 45 01 48 89 c5 49 8b 3c c0 48 85 ff 75 e4 4c 89 c7 e8 84 f4 ff ff 48 8b bc 24 18 01 00 00 <48> 8b 47 08 4c 8d 6f d8 48 8d 68 d8 48 39 df 75 0e eb 36 66 0f 1f
machine # [    9.107703] systemd[1]: Created slice system-systemd\x2dcoredump.slice.
machine # [    9.111248] systemd[1]: Started Process Core Dump (PID 935/UID 0).
machine # [    9.192686] systemd-coredump[936]: Process 933 (.cagebreak-wrap) of user 1000 dumped core.
machine # [    9.202025] systemd[1]: systemd-coredump@0-935-0.service: Succeeded.
machine # [    9.213734] xsession[925]: /nix/store/di4ylzjkpqg9v3jzp6d2y43lscm3wj36-xsession: line 21:   933 Segmentation fault      (core dumped) /nix/store/sfhniimqs51gp2blcrqsya6rli08dpb4-cagebreak-1.7.0/bin/cagebreak
machine # [    9.227817] systemd[918]: Stopped target Current graphical user session.
machine # [    9.233687] lightdm[913]: pam_unix(lightdm-autologin:session): session closed for user alice
machine # [    9.239386] systemd-logind[559]: Session 1 logged out. Waiting for processes to exit.
machine # [    9.246370] systemd[1]: session-1.scope: Succeeded.
machine # [    9.247607] systemd-logind[559]: Removed session 1.
machine # [    9.800322] systemd-logind[559]: New session c1 of user lightdm.
```
The first message (`X11 does not support DRI3 extension`) comes from wlroots and got my attention. It seems like wlroots 0.13 started requiring DRI3 for the X11 backend and apparently that isn't supported for virtual GPU drivers (which kinda makes sense although `virtio` is pretty fast and supports 3D acceleration). I haven't analyzed this further though.

Starting Cagebreak directly is likely the best solution but I haven't looked much into Wayland tests so far (wanted to investigate manually logging in via a VT/tty for a Sway test but never got around to that).
**Edit:** I finally gave it a go: #121437.

Note: I'll rebase this PR to resolve the merge conflict (2da39dda3ead24769696e2a7589d40b4f43a4ff2).
