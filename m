From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/{syncoid,sanoid}: Improve ZFS permission delegation
Date: Mon, 26 Jul 2021 05:24:49 +0000
Message-ID: <131118.c886386905@nixpkgs.nixlore.dev>
In-Reply-To: <131118@nixpkgs.nixlore.dev>
References: <131118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131118#issuecomment-886386905
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @etu, here's a few remarks:
1. Maybe there should be a release entry suggesting old users of `syncoid` to **manually remove lingering permissions** to the `syncoid` user on pools (since the new `zfs unallow` will only run on datasets).
2. I guess `sanoid`'s `ExecStartPre=` (and `ExecStopPost=`) **should be prefixed by a `-`** (along the `+`) to run `sanoid` even if some datasets aren't accessible (eg. if using `sanoid` on pools which aren't always imported; `sanoid` will skip those and emit `cannot open $dataset` or `CRITICAL ERROR: zfs snapshot [...]` log messages but still return successfully; AFAICS there is no option to report via errno failure of snapshotting by `sanoid`).
3. **`~@sync` must be removed** from `syncoid`'s `SystemCallFilter=` befause `mbuffer` tries to `fsync()`. Previously I made the mistake to use`SystemCallErrorNumber=EPERM` and it was hiding the fact that `mbuffer` tries to `fsync()`, but now `ESYS` is raised and `mbuffer` dumps core instead of silently skipping the `fsync()`.
