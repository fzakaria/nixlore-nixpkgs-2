From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresqlBackup: add types
Date: Sun, 07 Feb 2021 03:08:31 +0000
Message-ID: <111427.c774582365@nixpkgs.nixlore.dev>
In-Reply-To: <111427@nixpkgs.nixlore.dev>
References: <111427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111427#issuecomment-774582365
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works, but leaves me with this in the kernel ringbuffer.

```
[2466424.823540] systemd[1]: postgresqlBackup-hass.timer: Timer unit lacks value setting. Refusing.
```

```
[root@dione:~]# systemctl cat postgresqlBackup-hass.timer 
# /nix/store/qdk18y8rpq6qwlg6cqw4bspdqnbh2qlz-unit-postgresqlBackup-hass.timer/postgresqlBackup-hass.timer
[Unit]

[Timer]
OnCalendar=
```

Meanwhile on systems with `startTime = [];` there will simply be no timer unit. The right solution would probably be along the lines of  `with types; (either (listOf str) str)`.
