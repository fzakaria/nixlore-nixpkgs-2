From: "GeorgesAlkhouri" <GeorgesAlkhouri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clamav service doesn't create its state dir
Date: Wed, 28 Dec 2022 15:39:50 +0000
Message-ID: <187992.c1366741984@nixpkgs.nixlore.dev>
In-Reply-To: <187992@nixpkgs.nixlore.dev>
References: <187992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187992#issuecomment-1366741984
X-GitHub-Login: GeorgesAlkhouri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I first encountered the same error log as you did, with NixOS 22.11 this time. After editing my config with your lines of code I still get kind of the same error:
```
Dez 28 16:29:16 nixos systemd[1]: Started ClamAV daemon (clamd).
Dez 28 16:29:16 nixos clamd[39051]: LibClamAV Error: cli_loaddbdir: No supported database files found in /var/lib/clamav
Dez 28 16:29:16 nixos clamd[39051]: ERROR: Can't open file or directory
Dez 28 16:29:16 nixos systemd[1]: clamav-daemon.service: Main process exited, code=exited, status=1/FAILURE
Dez 28 16:29:16 nixos systemd[1]: clamav-daemon.service: Failed with result 'exit-code'.
```
Basically saying there is no clamav database. So just after manually firing the update service for clamav `systemctl start clamav-freshclam.service` I was able to start the clamav daemon.

Maybe we need a oneshot service to initially create the signature DB for clamav before starting the daemon?
