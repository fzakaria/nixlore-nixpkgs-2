From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 251.8 -> 252.1
Date: Thu, 17 Nov 2022 04:35:02 +0000
Message-ID: <201558.rc1024744695@nixpkgs.nixlore.dev>
In-Reply-To: <201558@nixpkgs.nixlore.dev>
References: <201558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201558#discussion_r1024744695
X-GitHub-Login: ElvishJerricco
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

It's because of this change. For whatever reason, when I was testing on nixos-unstable-small, the console output of the VM was saying `graphical-session.target` instead of `Current graphical user session`. But on staging it's the other way around.
