From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 251.8 -> 252.1
Date: Thu, 17 Nov 2022 05:03:04 +0000
Message-ID: <201558.rc1024756211@nixpkgs.nixlore.dev>
In-Reply-To: <201558.rc1024744695@nixpkgs.nixlore.dev>
References: <201558@nixpkgs.nixlore.dev> <201558.rc1024744695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201558#discussion_r1024756211
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -951,7 +951,7 @@ def wait_for_x(self) -> None:
>          def check_x(_: Any) -> bool:
>              cmd = (
>                  "journalctl -b SYSLOG_IDENTIFIER=systemd | "
> -                + 'grep "Reached target Current graphical"'
> +                + 'grep "Reached target graphical-session.target"'

huh, systemd should use the unit descriptions from v244-ish which is.... a while ago (2019)

That can be configured through e.g. `StatusUnitFormat=name` (default `description`) in system.conf but we don't seem to touch that, I wonder why nixos-unstable-small would use the unit name there.... This should most likely be dropped.
Sorry I didn't actually look at changes here and only checked the patches earlier.

EDIT: actually I can't read https://github.com/systemd/systemd/issues/5356 and it's been description all along, with tons of people asking for unit name instead. They didn't change the default and just added an option apparently?
