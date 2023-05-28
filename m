From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_accountsservice:_22.08.8_=E2=86=92_23.13.9?=
Date: Sun, 28 May 2023 14:14:55 +0000
Message-ID: <234592.c1566154203@nixpkgs.nixlore.dev>
In-Reply-To: <234592@nixpkgs.nixlore.dev>
References: <234592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234592#issuecomment-1566154203
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually [this review](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/merge_requests/115#note_1749269) already mentions NixOS upside_down_face

They are right, although it will break for a different reason:

`/etc/systemd/system/display-manager.service` links to `/nix/store/8bh3fr14whqby8khgq3i62k7qnrz8fy2-unit-display-manager.service/display-manager.service`, rather than `lightdm.service` or `gdm.service` containing:

```
ExecStart=/nix/store/zp1363np5mzj13f729v1b78knwm2110g-unit-script-display-manager-start/bin/display-manager-start 
```

which runs

```
set -e
exec /nix/store/1pp5y9j5zqcidx1fqdlllkapg2ss7sxz-gdm-44.1/bin/gdm
```

Maybe we could switch to the symlink as they expect.
