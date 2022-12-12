From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: botamusique: too strict systemd hardening
Date: Mon, 12 Dec 2022 14:34:32 +0000
Message-ID: <205702.c1346614727@nixpkgs.nixlore.dev>
In-Reply-To: <205702@nixpkgs.nixlore.dev>
References: <205702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205702#issuecomment-1346614727
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Easily reproduced and likely introduced in a ffmpeg update.

> kernel: audit: type=1326 audit(1670855512.408:62): auid=4294967295 uid=65183 gid=65183 ses=4294967295 subj=kernel pid=415184 comm="ffmpeg" exe="/nix/store/alc73dph2v9wsx6w60sadjy9r8iw886f-ffmpeg-4.4.2-bin/bin/ffmpeg" sig=31 arch=c000003e syscall=238 compat=0 ip=0x7f660d1cfd3d code=0x80000000

It's trying to use `set_mempolicy` (syscall=238) and we should just allow `@resources`.
