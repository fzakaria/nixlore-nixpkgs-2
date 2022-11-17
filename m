From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 251.8 -> 252.1
Date: Thu, 17 Nov 2022 05:27:11 +0000
Message-ID: <201558.rc1024767031@nixpkgs.nixlore.dev>
In-Reply-To: <201558.rc1024744695@nixpkgs.nixlore.dev>
References: <201558@nixpkgs.nixlore.dev> <201558.rc1024744695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201558#discussion_r1024767031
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

It's this commit: https://github.com/systemd/systemd/commit/819c0dcbf510dab8044e77e98e7593b384ad908c
combined with our commit in nixpkgs that builds systemd in release mode ( https://github.com/NixOS/nixpkgs/pull/201177 )that you probably don't have yet nixos-unstable-small which makes it default to building developer mode

sneaky change not in NEWS, but I guess it only impacts developers (... and distros that forget to explicitly build release mode?), but I guess at least we know why...
