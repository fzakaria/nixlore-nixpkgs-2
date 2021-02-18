From: "Kazimazi" <Kazimazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Thu, 18 Feb 2021 22:24:49 +0000
Message-ID: <110615.c781674629@nixpkgs.nixlore.dev>
In-Reply-To: <110615@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#issuecomment-781674629
X-GitHub-Login: Kazimazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my pipewire refuses to start, `/etc/pipewire/pipewire.conf` is missing
some `journalctl` info:
```
Feb 18 23:13:01 amdboi pipewire[1590]: failed to parse config: /nix/store/43884baaflihk674g4zddg1zhyxlam6a-pipewire.conf:2: Command "modules" does not exist
Feb 18 23:13:01 amdboi systemd[1582]: pipewire.service: Main process exited, code=exited, status=255/EXCEPTION
Feb 18 23:13:01 amdboi systemd[1582]: pipewire.service: Failed with result 'exit-code'.
Feb 18 23:13:01 amdboi systemd[1582]: pipewire.service: Scheduled restart job, restart counter is at 1.
Feb 18 23:13:01 amdboi systemd[1582]: Stopped Multimedia Service.
Feb 18 23:13:01 amdboi systemd[1582]: Started Multimedia Service.
Feb 18 23:13:01 amdboi pipewire[1807]: failed to parse config: /nix/store/43884baaflihk674g4zddg1zhyxlam6a-pipewire.conf:2: Command "modules" does not exist
...
Feb 18 23:13:02 amdboi systemd[1582]: pipewire.service: Scheduled restart job, restart counter is at 5.
Feb 18 23:13:02 amdboi systemd[1582]: Stopped Multimedia Service.
Feb 18 23:13:02 amdboi systemd[1582]: pipewire.service: Start request repeated too quickly.
Feb 18 23:13:02 amdboi systemd[1582]: pipewire.service: Failed with result 'exit-code'.
Feb 18 23:13:02 amdboi systemd[1582]: Failed to start Multimedia Service.
Feb 18 23:13:02 amdboi systemd[1582]: pipewire.socket: Failed with result 'service-start-limit-hit'.
Feb 18 23:13:06 amdboi pipewire[1888]: daemon 0x7ffcffca98f0: error loading config '/etc/pipewire/pipewire.conf': No such file or directory
Feb 18 23:13:06 amdboi pipewire[1888]: failed to load config: No such file or directory
```
