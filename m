From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.1.3 -> 21.1.4
Date: Fri, 02 Jul 2021 17:11:37 +0000
Message-ID: <128873.c873142354@nixpkgs.nixlore.dev>
In-Reply-To: <128873@nixpkgs.nixlore.dev>
References: <128873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128873#issuecomment-873142354
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the whole sway test seems suspicious to me.  Even on master x86_64 you have a coredump though [the test](https://hydra.nixos.org/build/146827295) "succeeds"
```
machine: must succeed: su - alice -c 'swaymsg exit || true'
machine # [   83.392086] su[1214]: Successful su for alice by root
machine # [   83.398254] su[1214]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
machine # [   83.621565] show_signal_msg: 97 callbacks suppressed
machine # [   83.621568] sway[938]: segfault at 3f800008 ip 00007f2b572aaf10 sp 00007fffa057f378 error 4 in libwayland-server.so.0.1.0[7f2b572a4000+8000]
machine # [   83.625410] Code: 48 83 c3 08 49 39 dd 77 d1 b8 01 00 00 00 48 83 c4 08 5b 5d 41 5c 41 5d c3 90 48 89 3f 48 89 7f 08 c3 0f 1f 84 00 00 00 00 00 <48> 8b 47 08 48 89 3e 48 89 46 08 48 89 77 08 48 8b 46 08 48 89 30
machine # [   83.527180] systemd[1]: Created slice system-systemd\x2dcoredump.slice.
machine # [   83.532951] systemd[1]: Started Process Core Dump (PID 1219/UID 0).
machine # [   84.019080] systemd-coredump[1220]: Process 938 (sway) of user 1000 dumped core.
machine # 00:00:00.604 [common/ipc-client.c:87] Unable to receive IPC response
```
EDIT: I see that part is documented in the test code 🤕
